---
name: Compact factors preserve powerful Lindelöfness
kind: transfer
operator: product
clauses:
  - [~arg1.powerfully-lindelof, ~arg2.compact, result.powerfully-lindelof]
exchange: true
lean_proof: >-
  fun h _ ↦ TopologyByExample.PowerfullyLindelof.prod_compact h
status: lean
lean: TopologyByExample.PowerfullyLindelof.prod_compact
---
## Statement

If $X$ is [powerfully Lindelöf](../properties/powerfully-lindelof.md) and $Y$ is [compact](../properties/compact.md),
then $X\times Y$ is powerfully Lindelöf.
The same holds with the factors exchanged.

## Proof

Projection to $X$ is continuous and closed with compact fibres,
by the tube lemma. Apply [preservation under proper preimages](powerfully-lindelof-proper-preimages.md). $\blacksquare$
