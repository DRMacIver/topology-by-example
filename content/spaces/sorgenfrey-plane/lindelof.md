---
value: false
status: lean
lean: TopologyByExample.SorgenfreyLine.not_lindelofSpace_prod
---
## Proof

Let $L = \{(x, -x) : x \in \mathbb{R}\}$ be the antidiagonal.

*$L$ is closed.* Let $(a, b) \notin L$, so $a + b \ne 0$. If $a + b > 0$, every
point of $[a, a + 1) \times [b, b + 1)$ has coordinate sum $\ge a + b > 0$. If
$a + b < 0$, choose $\varepsilon > 0$ with $a + b + 2\varepsilon < 0$; every point
of $[a, a + \varepsilon) \times [b, b + \varepsilon)$ has coordinate sum
$< a + b + 2\varepsilon < 0$. Either way a neighbourhood of $(a, b)$ misses $L$.

*Each point of $L$ is isolated in $L$.* The open set
$Q_x = [x, x + 1) \times [-x, -x + 1)$ contains $(x, -x)$. If $(y, -y) \in Q_x$
then $y \ge x$ and $-y \ge -x$, so $y = x$: $Q_x \cap L = \{(x, -x)\}$.

Now $\{Q_x : x \in \mathbb{R}\} \cup \{\mathbb{S}^2 \setminus L\}$ is an open cover
of the plane. The point $(x, -x)$ lies in $Q_x$ and in no other member, so
every subcover contains all the $Q_x$, uncountably many. Hence the plane is not
Lindelöf. $\blacksquare$

The same argument applies to every antidiagonal $\{(x, y) : x + y = c\}$, and
can be phrased as a general fact: a Lindelöf space has no uncountable closed
discrete subset, and each antidiagonal is one.
