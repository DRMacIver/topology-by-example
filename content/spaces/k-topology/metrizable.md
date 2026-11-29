---
value: false
status: lean
lean: TopologyByExample.KTopology.not_metrizableSpace
---
## Proof

We show that the K-topology is not regular: the point $0$ and the closed set
$K$ have no disjoint open neighbourhoods. Metrizable spaces are regular (if
$F$ is closed and $x \notin F$, some ball $B(x, 2r)$ misses $F$; then $B(x, r)$
and $\bigcup_{y \in F} B(y, r)$ are disjoint open sets containing $x$ and
$F$), so the K-topology is not metrizable.

$K$ is closed: its complement is $\mathbb{R} \setminus K$, of the form
$U \setminus B$ with $U = \mathbb{R}$, $B = K$. And $0 \notin K$.

Let $V \ni 0$ and $W \supseteq K$ be open. Write $V = U \setminus B$; since
$0 \in U$, there is $\varepsilon > 0$ with $(-\varepsilon, \varepsilon) \setminus K
\subseteq V$. Choose $n$ with $1/n < \varepsilon$. Since $1/n \in W = U' \setminus B'$,
there is $\delta > 0$ with $(1/n - \delta, 1/n + \delta) \subseteq U'$, so
$(1/n - \delta, 1/n + \delta) \setminus K \subseteq W$. The interval
$(1/n - \delta, 1/n + \delta) \cap (-\varepsilon, \varepsilon)$ is a nonempty open
interval, hence uncountable, while $K$ is countable; a point of it outside $K$
lies in both $V$ and $W$. So $V \cap W \neq \emptyset$. $\blacksquare$

The Lean proof shows non-regularity in the same way and takes "metrizable
spaces are regular" from Mathlib's instances.
