---
name: 'Tightness of the full group'
order: 18
status: lean
lean: TopologyByExample.PointwisePerm.Data.full_tightness
when: [full]
---
## Statement

The tightness of $\operatorname{Sym}(I)$ equals $|I|$.

## Proof

Partition $I$ into pairs and exchange both points of every pair.
This moves every input, so the [support formula](tightness.md)
gives equality. $\blacksquare$
