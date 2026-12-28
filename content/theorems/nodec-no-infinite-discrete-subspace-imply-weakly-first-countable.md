---
name: A weak base in nodec spaces with only finite discrete subspaces
kind: implication
hypotheses: [nodec, no-infinite-discrete-subspace]
conclusion: weakly-first-countable
status: lean
lean: TopologyByExample.NodecSpace.weak
---
## Statement

Every [nodec](../properties/nodec.md) space with
[no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is [weakly first countable](../properties/weakly-first-countable.md).

## Proof

The regular open sets are
[countably many](no-infinite-discrete-subspace-implies-countable-regular-opens.md)
and hence [finitely many](finite-regular-open-algebra.md).
Every open set $U$ lies in the regular open set
$\operatorname{int}\overline U$. The difference is contained
in the boundary of $U$, which is nowhere dense and hence
[discrete](nodec-iff-nowhere-dense-discrete.md), therefore finite.
The [finite family criterion](weakly-first-countable-finite-family.md)
applies. $\blacksquare$
