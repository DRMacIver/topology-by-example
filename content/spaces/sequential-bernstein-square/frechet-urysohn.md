---
value: false
status: lean
lean: TopologyByExample.SequentialBernstein.not_frechet
---
Choose a sequence $y_n\to y$ in $B$ with $y_n\ne y$ for every $n$,
possible since $B$ is connected, metrizable and nontrivial.
Choose distinct $d_n\in D$ and for each $n$ choose $x_{nm}$ outside
$D$ converging to $d_n$ as $m\to\infty$, all at distance less than
$1/(n+1)$ from $d_n$. This is possible since the discrete set $D$
has empty interior.

Let $p$ denote the collapsed point in $B/D$.
The $n$th row of the set
$\{r(x_{nm},y_n):n,m\in\mathbb N\}$ converges to $(p,y_n)$.
These limits in turn converge to $(p,y)$ along the common line.
Thus $(p,y)$ is in the closure.

If a sequence in the displayed set converged to $(p,y)$, it could
use each row only finitely many times by convergence of the second
coordinates. Its chosen first coordinates before collapse form a
closed set missing $D$. Indeed, each row contributes a finite set
and the balls about $d_n$ of radii $1/(n+1)$ are locally finite.
Every point has a ball meeting at most one centre, and the ball of
half that radius can meet only finitely many of the given balls.
The image of the closed set under $q$ is closed since its preimage
is the same closed set. This contradicts convergence of the first
coordinates to $p$. $\blacksquare$
