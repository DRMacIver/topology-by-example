---
name: 'Products with Lindelöf $\Sigma$-spaces'
order: 8
status: lean
lean: TopologyByExample.Leptin.lindelof
---
## Statement

Let $X$ admit a
[presentation by a proper map](../../../theorems/proper-countable-network-presentations.md).
Then $X\times Y$ is Lindelöf. This includes compact spaces and
[Lindelöf $\Sigma$-spaces](../../../theorems/lindelof-sigma-proper-map.md)
as partners.

## Proof

Take a continuous surjection $g:F\to X$ and a proper map $p:F\to M$
with $M$ having a countable network. The space $M\times Y$ is
[Lindelöf](network-product.md). Apply the
[compact fibre argument](../../../theorems/proper-countable-network-presentations.md)
to the proper map $p\times\operatorname{id}_Y$. Thus $F\times Y$
is Lindelöf and so is its continuous image $X\times Y$.
For a compact space take its constant map to a singleton. $\blacksquare$
