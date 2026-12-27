---
name: 'Independent neighbourhoods and countable extent exclude a closed carrier'
order: 14
when: [labelled, catches]
status: lean
lean: TopologyByExample.OrdinalPatches.System.not_carrier
---
## Statement

Suppose some table of labels gives independent neighbourhoods
and every uncountable subset meets a patch infinitely often.
There is no closed carrier for this system.

## Proof

The [diagonal test](diagonal.md) gives a $G_\delta$-diagonal.
A carrier would therefore be [countable](small-carrier.md)
with [countable complement](large-carrier.md), contrary to
$|\Omega|=\aleph_1$. $\blacksquare$
