---
name: 'Uncountable Lindelöf subspaces and Luzin sets'
order: 70
status: lean
lean: TopologyByExample.RigidTraces.exists_lindelof
---
## Statement

An uncountable [Lindelöf](../../../properties/lindelof.md) subspace
of $X$ exists exactly when a
[Luzin set](../../../axioms/exists-luzin-set.md) exists in Baire space.
More precisely, the uncountable Lindelöf subspaces are the inverse
images under $\pi$ of Luzin sets.

## Proof

The [subspace selection theorem](../../../theorems/nodec-subspace-selections.md)
applies since $X$ is nodec with countable π-weight. It says that
$A$ is Lindelöf exactly when it meets every nowhere dense set in a
countable set. By taking countable unions one can equally test all
meagre sets. These [agree with the ordinary meagre sets](meagre-sets.md),
so for uncountable $A$ this is the Luzin property of $\pi[A]$.

In particular the same subspaces are obtained by asking for
countable extent, hereditary separability, hereditary Lindelöfness
or the Rothberger property. $\blacksquare$
