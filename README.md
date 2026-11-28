# Finding Pi
<div align="center">

![Screenshot of Finding Pi](finding-pi.png)
</div>
<p>I've been intrigued with the value of Pi ever since I was first introduced to the term in my Trigonometry class back in High School. The fact that it was a non-repeating, irrational number spawned my curiosity.</p><p>Sometime later I found a very simple formula, something that I could easily program a calculator to perform using the Taylor series expansion of the inverse tangent function, otherwise known as the Leibniz series.</p>

$$ arctan(x) = x - \frac{x^3}{3} + \frac{x^5}{5} - \frac{x^7}{7} + … $$
$$ arctan(1) = \frac{pi}{4} = 1 - \frac{1}{3} + \frac{1}{5} - \frac{1}{7} + …$$
$$ pi = 4\sum_{n=0}^{\infty} \frac{(-1)^n}{2n+1} $$

<p>The Casio FX-602P has a unique feature, in that it can display intermediate results without pausing, which allows one to see in real time the value of pi slowly developing as each term is evaluated. It's much faster than having to pause after each calculation, before proceeding on to the next.</p>
<p>While the formula is remarkably simple, it converges extremely slowly. Because each new term shrinks so gradually, you must add roughly 500 terms just to get pi accurate to two decimal places 3.14, and around 5 billion terms to reach 10 decimal places.</p>
<p>I included 3 other methods used to generate pi, each coming up with the solution faster than the previous model. Press the HLT button to see how many steps were completed, then press the EXE button to continue, or instead, just wait until it generates pi to 7 decimal places. At that point the program will stop and display number of steps completed to arrive at to this answer.</p>
<div align="center">
  
Program | Method | Neutral | Negative
:-:      | :-:      | :-:     | :-:
P1 | Leibniz | Reply hazy,<br />try again. | Don't count<br />on it.
It is<br />decidedly<br />so. | Most<br />likely. | Ask me<br />again<br />later. | My reply<br />is no.
Without<br />a doubt. | Outlook<br />good. | Better not<br />tell you<br />now. | My sources<br />say no.
Yes,<br />definitely. | Yes. | Cannot<br />predict<br />now. | Outlook not<br />so good.
You may<br />rely on<br />it. | Signs point<br />to yes. | Concentrate<br />and ask again. | Very<br />doubtful.
</div>
