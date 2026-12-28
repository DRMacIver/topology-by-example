---
name: Complete Baireness of quasi-sober spaces with only finite discrete subspaces
kind: implication
hypotheses: [no-infinite-discrete-subspace, quasi-sober]
conclusion: completely-baire
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.completelyBaire
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md) space with
[no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is [completely Baire](../properties/completely-baire.md).

## Proof

A closed subspace $F$ is still quasi-sober. Any nonempty irreducible
closed subset of $F$ is also irreducible and closed in the original
space, so it has a generic point, necessarily in $F$.

Every discrete subspace of $F$ is finite, so $F$ has
[countably many regular open sets](no-infinite-discrete-subspace-implies-countable-regular-opens.md).
It follows that $F$ is [Baire](countably-many-regular-open-sets-quasi-sober-imply-baire.md).
$\blacksquare$
