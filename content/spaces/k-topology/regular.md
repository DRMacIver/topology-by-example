---
value: false
status: lean
lean: TopologyByExample.KTopology.not_regularSpace
---
## Proof

We show that $K$ is closed and that the point $0 \notin K$ and the set $K$ have no
disjoint open neighbourhoods.

*$K$ is closed.* Its complement $\mathbb{R} \setminus K$ is of the form
$U \setminus B$ with $U = \mathbb{R}$ and $B = K$.

*No disjoint neighbourhoods.* Let $V \ni 0$ and $W \supseteq K$ be open.

Write $V = U \setminus B$ with $U$ Euclidean open and $B \subseteq K$. Since
$0 \in U$, there is $\varepsilon > 0$ with
$(-\varepsilon, \varepsilon) \subseteq U$, so
$(-\varepsilon, \varepsilon) \setminus K \subseteq V$. Choose $n$ with
$1/n < \varepsilon$.

Write $W = U' \setminus B'$ likewise. Since $1/n \in W$, there is $\delta > 0$
with $(1/n - \delta, 1/n + \delta) \subseteq U'$, so
$(1/n - \delta, 1/n + \delta) \setminus K \subseteq W$.

The intersection $(1/n - \delta, 1/n + \delta) \cap (-\varepsilon, \varepsilon)$
contains $1/n$, so it is a nonempty open interval, hence uncountable, while $K$
is countable. A point of the intersection outside $K$ lies in both $V$ and $W$,
so $V \cap W \neq \emptyset$. $\blacksquare$

Since [metrizable spaces are regular](../../theorems/metrizable-implies-regular.md),
the K-topology is not metrizable.
