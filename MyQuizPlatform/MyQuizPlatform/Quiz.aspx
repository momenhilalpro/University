<%@ Page Language="C#" AutoEventWireup="true" %>
<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head>
    <title>الاختبار</title>
    <style>
        body { font-family: sans-serif; background: #eef2f3; display: flex; justify-content: center; padding-top: 50px; }
        .quiz-box { background: #ffffff; padding: 30px; border-radius: 20px; box-shadow: 0 10px 25px rgba(0,0,0,0.1); max-width: 600px; margin: 50px auto; border: 1px solid #e0e0e0; }
        .option { display: block; margin-bottom: 12px; padding: 15px; border: 1px solid #d1d5db; border-radius: 12px; cursor: pointer; transition: all 0.3s ease; background: #f9fafb; color: #374151; font-weight: 500; text-align: right; }
        .option:hover { background: #ecfdf5; border-color: #10b981; transform: translateX(-5px); }
        .btn-next { background-color: #10b981; color: white; border: none; padding: 12px 25px; border-radius: 10px; font-size: 16px; cursor: pointer; width: 100%; margin-top: 20px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="quiz-box">
            <h2 id="questionText">جاري التحميل.....</h2>
            <div id="options"></div>
            <button type="button" class="btn-next" onclick="checkAnswer()">السؤال التالي</button>
        </div>
    </form>

<script>
    // 1. مصفوفة الأسئلة (دعم إضافة الصور باستخدام img)
    const allQuestionsData = {
        "Crisis": [
            { q: "ما هو ناتج 5 + 5؟", options: ["10", "15", "20"], correct: 0, img: "" },
            { q: "ما هو الجذر التربيعي للعدد 9؟", options: ["2", "3", "5"], correct: 1, img: "" }
        ],
        "Strategy": [
            { q: "ما هو الأمر المستخدم لتعريف متغير نصي؟", options: ["int", "string", "bool"], correct: 1, img: "images/code_sample.png" },
            { q: "كيف ننهي السطر البرمجي في C#؟", options: [":", ".", ";"], correct: 2, img: "" }
        ],
        "البنيه التحتيه لتكنولوجيا المعلومات": [
            { q: "ما هي المكونات الصلبة للحاسوب؟", options: ["Hardware", "Software", "Cloud"], correct: 0 },
            { q: "وحدة المعالجة المركزية هي؟", options: ["RAM", "CPU", "HDD"], correct: 1 }
        ],
        "تحليل وتصميم نظم المعلومات": [
            { q: "المرحلة الأولى في تصميم النظام هي؟", options: ["التنفيذ", "التحليل", "الصيانة"], correct: 1 }
        ],
        "المحاسبه الضريبيه": [
            { q: "ما هو الضريبة المضافة؟", options: ["VAT", "Tax", "Income"], correct: 0 }
        ],
        "ريادة الاعمال": [
           { q: "ما هو الضريبة المضافة؟", options: ["VAT", "Tax", "Income"], correct: 0 }
        ]
    };

    const urlParams = new URLSearchParams(window.location.search);
    let subject = decodeURIComponent(urlParams.get('sub') || "Crisis").trim();

    // متغيرات لتخزين الإجابات وحساب النتيجة
    let userAnswers = [];
    let currentIdx = 0;
    let score = 0;
    let timeLeft = 1000;

    function getRandomQuestions(sub) {
        var fullList = allQuestionsData[sub] || [];
        var shuffled = fullList.sort(function () { return 0.5 - Math.random() });
        return shuffled.slice(0, 10);
    }

    const questions = getRandomQuestions(subject);

    // دالة حساب التقدير
    function calculateGrade(score, total) {
        let percent = (score / total) * 100;
        if (percent >= 10) return "ممتاز";
        if (percent >= 5) return "جيد جداً";
        if (percent >= 2) return "جيد";
        if (percent >= 1) return "مقبول";
        return "راسب";
    }

    function startTimer() {
        const timerElement = document.createElement("div");
        timerElement.id = "timer";
        timerElement.style = "text-align:center; color:red; font-weight:bold; margin-bottom:10px;";
        document.querySelector(".quiz-box").prepend(timerElement);

        let countdown = setInterval(function () {
            let minutes = Math.floor(timeLeft / 60);
            let seconds = timeLeft % 60;
            timerElement.innerText = "الوقت المتبقي: " + minutes + ":" + (seconds < 10 ? '0' : '') + seconds;

            if (timeLeft <= 0) {
                clearInterval(countdown);
                alert("انتهى الوقت!");
                finishQuiz();
            }
            timeLeft--;
        }, 1000);
    }

    function showQuestion() {
        if (questions.length === 0) {
            document.getElementById("questionText").innerText = "لا توجد أسئلة لهذه المادة.";
            return;
        }
        let q = questions[currentIdx];
        document.getElementById("questionText").innerText = "سؤال (" + (currentIdx + 1) + " من " + questions.length + "): " + q.q;

        let optDiv = document.getElementById("options");
        optDiv.innerHTML = "";

        // عرض الصورة إذا كانت موجودة
        if (q.img && q.img !== "images/") {
            optDiv.innerHTML += "<img src='" + q.img + "' style='max-width:100%; height:auto; display:block; margin:10px auto; border-radius:10px;'>";
        }

        q.options.forEach(function (opt, i) {
            optDiv.innerHTML += "<label class='option'><input type='radio' name='answer' value='" + i + "'> " + opt + "</label>";
        });
    }

    function checkAnswer() {
        let selected = document.querySelector('input[name="answer"]:checked');
        if (!selected) { alert("من فضلك اختر إجابة"); return; }

        let selectedIdx = parseInt(selected.value);
        let currentQ = questions[currentIdx];

        // تخزين تفاصيل الإجابة للمراجعة
        userAnswers.push({
            question: currentQ.q,
            userAns: currentQ.options[selectedIdx],
            correctAns: currentQ.options[currentQ.correct],
            isCorrect: selectedIdx === currentQ.correct
        });

        if (selectedIdx === currentQ.correct) score++;

        currentIdx++;
        if (currentIdx < questions.length) {
            showQuestion();
        } else {
            finishQuiz();
        }
    }

    function finishQuiz() {
        let grade = calculateGrade(score, questions.length);

        // إنشاء جدول مراجعة الإجابات للطالب
        var reviewHtml = "<h2>انتهى الاختبار!</h2>";
        reviewHtml += "<h3>الدرجة: " + score + " من " + questions.length + " | التقدير: " + grade + "</h3>";
        reviewHtml += "<div style='text-align:right; max-height:300px; overflow-y:auto; border:1px solid #eee; padding:10px; margin:10px 0;'>";

        userAnswers.forEach(function (item) {
            let color = item.isCorrect ? "green" : "red";
            reviewHtml += "<p><b>السؤال:</b> " + item.question + "<br>";
            reviewHtml += "<span style='color:" + color + "'>إجابتك: " + item.userAns + "</span><br>";
            if (!item.isCorrect) reviewHtml += "<span style='color:green'>الصح: " + item.correctAns + "</span>";
            reviewHtml += "</p><hr style='border:0; border-top:1px dashed #ccc;'>";
        });

        reviewHtml += "</div><p>جاري حفظ النتيجة والتقدير...</p>";

        document.querySelector(".quiz-box").innerHTML = reviewHtml;

        // إرسال الدرجة والتقدير لصفحة الحفظ
        setTimeout(function () {
            window.location.href = "SaveScore.aspx?score=" + score + "&sub=" + encodeURIComponent(subject) + "&grade=" + encodeURIComponent(grade);
        }, 5000); // 5 ثواني ليتمكن الطالب من رؤية مراجعته
    }

    startTimer();
    showQuestion();
</script>
</body>
</html>
 