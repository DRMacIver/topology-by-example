---
value: false
status: lean
lean: TopologyByExample.RealsCocountablePoint.not_weaklyLocallyCompactSpace
---
We show that $\infty$ has no compact neighbourhood. Let $K$ be a neighbourhood of $\infty$; it
contains an open set $U \cup \{\infty\}$ with $U$ Euclidean open and $E = \mathbb{R} \setminus U$
countable. For $x \in \mathbb{R}$ write $\operatorname{frac}(x) = x - \lfloor x \rfloor \in [0, 1)$
for its fractional part. The set $\{\operatorname{frac}(e) : e \in E\}$ is countable, so there is
$t \in (0, 1)$ outside it. Then $n + t \in U$ for every $n \in \mathbb{N}$, since
$\operatorname{frac}(n + t) = t$.

Let $D = \{n + t : n \in \mathbb{N}\}$. It is countable and Euclidean closed, as it has no
accumulation point in $\mathbb{R}$. So $D$ is closed in $X$: its complement has the Euclidean open
real part $\mathbb{R} \setminus D$, whose complement $D$ is countable. Suppose that $K$ is compact.
Then $D \subseteq U \subseteq K$ is a closed subset of a compact set, so it is compact in $X$, and
hence in the subspace $\mathbb{R}$, which carries the Euclidean topology. But $D$ is unbounded, so
it is not Euclidean compact. $\blacksquare$
