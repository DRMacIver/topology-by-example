---
value: false
status: lean
lean: TopologyByExample.Mysior.not_completelyRegularSpace
references:
  - {source: mysior-1981, locator: "p. 652, fourth paragraph", note: "source of this proof"}
---
Let $K = \{(x, 0) : x \le 0\}$. It is closed: a point $(z, 0)$ with $z > 0$ has
the neighbourhood $W_z$, whose only point on the base line is $(z, 0)$; the
point $\infty$ has the neighbourhood $T_0$; and every other point is isolated.
Also $\infty \notin K$.

We show that no continuous function $f : X \to [0, 1]$ has $f(\infty) = 0$ and
$f = 1$ on $K$; since $\infty \notin K$, the space is then not completely regular.
Suppose that $f$ is such a function, and regard it as a real function. It maps the
infinitely many points $(x, 0)$ with $-1 < x < 0$ into the closed set $\{1\}$. By
the result that
[values on the base line propagate to $\infty$](results/mysior-lemma.md),
$f(\infty) = 1$, a contradiction. $\blacksquare$
