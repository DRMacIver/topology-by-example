---
value: false
status: lean
lean: TopologyByExample.KTopology.not_regularSpace
---
## Proof

We show that the point $0$ and the set $K$ have no disjoint open
neighbourhoods, although $K$ is closed and $0 \notin K$.

$K$ is closed: its complement is $\mathbb{R} \setminus K$, of the form
$U \setminus B$ with $U = \mathbb{R}$ and $B = K$.

Let $V \ni 0$ and $W \supseteq K$ be open. Write $V = U \setminus B$ with $U$
Euclidean open and $B \subseteq K$; since $0 \in U$, there is
$\varepsilon > 0$ with $(-\varepsilon, \varepsilon) \subseteq U$, so
$(-\varepsilon, \varepsilon) \setminus K \subseteq V$. Choose $n$ with
$1/n < \varepsilon$. Write $W = U' \setminus B'$ likewise; since
$1/n \in W$, there is $\delta > 0$ with
$(1/n - \delta, 1/n + \delta) \subseteq U'$, so
$(1/n - \delta, 1/n + \delta) \setminus K \subseteq W$. The intersection
$(1/n - \delta, 1/n + \delta) \cap (-\varepsilon, \varepsilon)$ is a nonempty
open interval (it contains $1/n$), hence uncountable, while $K$ is countable.
A point of it outside $K$ lies in both $V$ and $W$, so
$V \cap W \neq \emptyset$. $\blacksquare$

So the K-topology is not metrizable, since
[metrizable spaces are regular](../../theorems/metrizable-implies-regular.md).
