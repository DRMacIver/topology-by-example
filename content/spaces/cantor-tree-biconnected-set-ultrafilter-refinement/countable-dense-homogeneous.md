---
value: false
status: lean
lean: TopologyByExample.LiphamRefined.UltrafilterRefinement.not_countableDenseHomogeneousSpace
---
## Proof

The set $S \cup \{p\}$ is closed with empty interior in $M$, so there is a
countable dense subset $E$ of $M$ disjoint from it. The set $E$ is dense in $R$,
since every basic neighbourhood of $p$ in $R$ contains $V \setminus S$ for some
neighbourhood $V$ of $p$ in $M$. Hence $E$ and $E \cup \{p\}$ are countable
dense subsets of $R$.

Suppose a homeomorphism $h$ of $R$ maps $E$ onto $E \cup \{p\}$, and let
$x \in E$ with $h(x) = p$. The closed neighbourhoods of $x$ form a base at $x$,
because $x \ne p$ has the same neighbourhoods as in the metric space $M$, and
sets closed in $M$ are closed in $R$. The same then holds at $p = h(x)$, but
[$R$ is not regular at $p$](regular.md). $\blacksquare$
