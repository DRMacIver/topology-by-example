---
value: false
status: lean
lean: TopologyByExample.SplitRationals.not_kLindelof
lean_proof: TopologyByExample.SplitRationals.not_kLindelof required_pos_ch
---
## Proof

Take the complements of the supports of all branches of cut zero.
These are proper open sets. A compact $K$ has bounded heights by the
open ray cover. No branch can detect $K$, since then its
[intersection with $K$](results/compact-sets.md) would be an infinite
closed discrete subspace of $K$. By the [choice of the branches](results/branch-system.md),
$K$ misses a whole branch of cut zero. Thus the complements form a
[$k$-cover](../../properties/k-lindelof.md).

For any countable selection of these complements, there is a
[branch meeting all the corresponding supports](results/branch-system.md).
This branch is compact, since a neighbourhood of any of its upper points
contains all but finitely many points of the branch, as in the proof of
[core-compactness](core-compact.md). It lies in none of the chosen
complements. $\blacksquare$
