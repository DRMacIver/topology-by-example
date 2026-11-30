---
value: false
status: lean
lean: TopologyByExample.Mysior.not_completelyRegularSpace
---
Let $K = \{(x, 0) : x \le 0\}$. It is closed: a point $(z, 0)$ with $z > 0$ has
the neighbourhood $W_z$, whose only point on the base line is $(z, 0)$; the
point $\infty$ has the neighbourhood $T_0$; and every other point is isolated.
Also $\infty \notin K$.

Suppose that $f : X \to [0, 1]$ is continuous with $f(\infty) = 0$ and $f = 1$ on
$K$. Regard $f$ as a real function. It maps the infinitely many points $(x, 0)$,
$-1 < x < 0$, into the closed set $\{1\}$, so
[$f(\infty) \in \{1\}$](results/mysior-lemma.md), a contradiction. So
$\infty$ and $K$ cannot be separated by a continuous function, and the space is
not completely regular. $\blacksquare$
