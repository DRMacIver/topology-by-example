---
name: The point $0$ and the set $K$ cannot be separated
status: lean
lean: TopologyByExample.KTopology.not_disjoint_nhdsSet_kSet_nhds_zero
order: 1
references:
  - {source: steen-seebach-2e, locator: "Example 64"}
---
## Statement

In the K-topology, every neighbourhood of $K$ meets every neighbourhood of $0$.

## Proof

Let $W$ be a neighbourhood of $K$ and $V$ a neighbourhood of $0$; shrinking them,
we may take both to be open.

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
