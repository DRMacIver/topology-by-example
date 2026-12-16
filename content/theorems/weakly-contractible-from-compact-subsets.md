---
name: 'Weak contractibility from contractions on compact sets'
kind: general
concerns: {properties: [weakly-contractible, contractible]}
status: lean
lean: TopologyByExample.LocalHomotopy.weakContractible_of_compact_subsets
---
## Statement

If every compact subset of $X$ lies in a
[contractible](../properties/contractible.md) subspace, then $X$ is
[weakly contractible](../properties/weakly-contractible.md).

## Proof

Taking the empty compact set shows that $X$ contains a contractible
subspace and thus has a point. For any continuous map $f:S^n\to X$,
the compact image lies in a contractible subspace. Contracting there
gives a nullhomotopy of $f$ in $X$. $\blacksquare$
