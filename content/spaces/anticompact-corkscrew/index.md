---
name: Anticompact regular corkscrew
construction: base
lean:
  type: TopologyByExample.AnticompactCorkscrew.Space
  module: TopologyByExample.Spaces.AnticompactCorkscrew
---
## Definition

Let $I_1 = \omega_1$ and let $I_2$ be an index set of cardinality $(\#I_1)^+$. Form the deleted $P$-plank
$$
P = ((I_1 \cup \{\infty_1\}) \times (I_2 \cup \{\infty_2\})) \setminus \{(\infty_1, \infty_2)\},
$$
where points of $I_1 \times I_2$ are isolated, neighbourhoods of $(\infty_1, \beta)$ have countable complement in $I_1$, and neighbourhoods of $(\alpha, \infty_2)$ have complement of cardinality at most $\#I_1$ in $I_2$.

Take two mirrored copies of the hypercube graph on finite subsets of $I_1$, joined at $\emptyset$. Along each edge $(F, F \cup \{\alpha\})$ place a copy of $P$, attaching its top edge at the even-cardinality endpoint and its right edge at the odd-cardinality endpoint. Adjoin two endpoints $a^+$ and $a^-$ whose basic open neighbourhoods are the tails of vertices and edges on the corresponding side with $|F \setminus C| \ge n$, for countable $C \subseteq I_1$ and $n \ge 1$.

## Properties

The space is $T_1$ and regular (hence Hausdorff), anticompact (hence sequentially discrete), and not functionally Hausdorff (hence neither completely regular nor zero-dimensional), because every continuous real-valued function takes the same value at $a^+$ and $a^-$.
