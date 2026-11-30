---
value: true
status: lean
lean: instance
---
We show that the radial metric $d$ is complete. Let $(x_n)$ be a Cauchy sequence for $d$. Since
$\|x - y\| \le d(x, y)$, it is a Cauchy sequence in the Euclidean plane, so it converges there to
some point $a$.

If $a = 0$, then $d(x_n, 0) = \|x_n\| \to 0$, so $x_n \to 0$ for $d$.

If $a \ne 0$, choose $N$ such that $\|x_n\| > \|a\|/2$ and $d(x_m, x_n) < \|a\|/2$ for all
$m, n \ge N$. If $x_N$ and $x_n$ were not radially aligned for some $n \ge N$, their distance
would be $\|x_N\| + \|x_n\| > \|a\|$; so every $x_n$ with $n \ge N$ lies on the line $\ell$
through $0$ and $x_N \ne 0$. The line $\ell$ is closed in the Euclidean plane, so $a \in \ell$, and
then $d(x_n, a) = \|x_n - a\| \to 0$ for $n \ge N$. $\blacksquare$
