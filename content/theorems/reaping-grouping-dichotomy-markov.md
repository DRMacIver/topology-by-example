---
name: 'A Markov strategy from reaping, grouping and the $P$-ideal dichotomy'
kind: implication
hypotheses: [k1-space, k-rothberger]
conclusion: markov-menger
axioms: [reaping-grouping-dichotomy]
status: lean
lean: TopologyByExample.CoverGames.ReapingGroupingDichotomy.markov
lean_proof: "TopologyByExample.CoverGames.ReapingGroupingDichotomy.markov (Y := X) a1 h2"
---
## Statement

Assume [reaping, grouping and the $P$-ideal dichotomy](../axioms/reaping-grouping-dichotomy.md).
Every [compactly coherent](../properties/k1-space.md)
[$k$-Rothberger](../properties/k-rothberger.md) space $X$ is
[Markov Menger](../properties/markov-menger.md).

## Proof

*Escaping domination.* Let $F\subseteq\mathbb N^{\mathbb N}$ have
cardinality at most $\aleph_1$. For each $f\in F$ consider
the family $\mathcal A_f$ of sets missing $[n,f(n)]$ for arbitrarily
large $n$. For any $h$ we can alternate intervals $[n,h(n)]$ and
$[m,f(m)]$, starting each beyond both endpoints of its predecessor.
The union of the former belongs to $\mathcal A_f$ and witnesses the
interval requirement for grouping.

By grouping take an infinite $C$ almost contained in some member
of each $\mathcal A_f$. Put $g(n)=\min(C\cap[n,\infty))$.
For each $f\in F$ there are arbitrarily late intervals $[n,f(n)]$
missing $C$, so $f(n)<g(n)$ for arbitrarily large $n$.

*Eventual selections.* In the [proof that strong fan tightness gives
the Reznichenko property](miller-strong-fan-tightness-implies-reznichenko.md),
simultaneous approximation serves only to find a function $g$ exceeding
each member of a family of size at most $\aleph_1$ at some index.
The preceding argument supplies such a function. Hence the same
[construction with compact covers](miller-k-rothberger-eventual-compact-selections.md)
gives eventual finite selections on $X$ under just reaping and grouping.

By the [dichotomy](eventual-compact-dichotomy.md) the space is
$\sigma$-relatively compact. This supplies
[a winning Markov strategy](sigma-relatively-compact-implies-markov-menger.md)
in the Menger game. $\blacksquare$
