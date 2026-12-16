---
name: First-countable $T_1$ $k$-Menger spaces are hemicompact
kind: implication
hypotheses: [t1, first-countable, k-menger]
conclusion: hemicompact
status: lean
lean: TopologyByExample.CoverGames.hemi_of_first_kMenger
cross_ids:
  pi-base: [T000374]
---
## Statement

Every [first-countable](../properties/first-countable.md)
[$T_1$](../properties/t1.md) [$k$-Menger](../properties/k-menger.md) space is
[hemicompact](../properties/hemicompact.md).

## Proof

Suppose $x$ has no compact neighbourhood. Take a decreasing neighbourhood
base $(U_n)$ there. The complements of singletons in $U_n$ form an open
$k$-cover, since every compact set misses a point of $U_n$. Make finite
selections from these covers whose union is a $k$-cover, and let $D_n$
consist of the points omitted by the individual sets selected at stage $n$.

Now $\{x\}\cup\bigcup_n D_n$ is compact. Any open set containing $x$
contains all but finitely many of the finite sets $D_n$. Yet no selected
member contains this compact set, a contradiction.

Thus each point has a compact neighbourhood. The space is Lindelöf,
since finite unions from any open cover with no finite subcover form a
$k$-cover and we can repeat it at every stage to obtain a countable
subcover. Choose countably many compact neighbourhoods whose interiors
cover the space. Their finite unions are cofinal among compact sets. $\blacksquare$
