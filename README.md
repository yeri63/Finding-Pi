# Finding Pi
<div align="center">

![Screenshot of Finding Pi](piece-of-pi.png)
</div>
<p>I've been intrigued with the value of Pi ever since I was first introduced to the term in my Trigonometry class back in High School. The fact that it was a non-repeating, irrational number spawned my curiosity.</p><p>Sometime later I found a very simple formula, something that could easily be programed in a calculator to generate using the Taylor series expansion of the inverse tangent function, otherwise known as the Leibniz series.</p>

$$ arctan(x) = x - \frac{x^3}{3} + \frac{x^5}{5} - \frac{x^7}{7} + … $$
$$ arctan(1) = \frac{pi}{4} = 1 - \frac{1}{3} + \frac{1}{5} - \frac{1}{7} + …$$
$$ pi = 4\sum_{n=0}^{\infty} \frac{(-1)^n}{2n+1} $$

<p>The Casio FX-602P has a unique feature, something very useful in this endevor. It can display intermediate results without pausing, to see in real time the value of pi slowly developing as terms are accumulated. Much faster than having to pause after each calculation before proceeding onto the next value.</p>
<p>While the formula is remarkably simple, it converges extremely slowly. Because each new term shrinks so gradually, you must add roughly 500 terms just to get pi accurate to two decimal places 3.14, and around 5 billion terms to reach 10 decimal places.</p>
<p>I included 3 other methods used to generate pi, each coming up with the solution faster than the previous one. Press the HLT button to see how many steps were completed, then press the EXE button to continue, or instead, just wait until it finishes evaluating pi to 7 decimal places. At that point the program stops to display number of steps required to reach this result.</p>
<div align="center">
  
Program | Method | Approach | Speed
:-:      | :-:      | :-:     | :-:
P1 | Leibniz Series | Infinite Series | Extremely Slow
P2 | Nilakantha Series| Infinite Series | Slow
P3 | Stern-Brocot Tree | Mediant Fractions | Moderate
P4 | Archimedes Method | Doubling Polygon Sides | Fast
</div>
