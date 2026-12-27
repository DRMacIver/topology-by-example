---
name: 'Weight and the weak Lindelöf degree for a σ-locally countable base'
kind: general
concerns:
  properties: [sigma-locally-countable-base, weakly-lindelof, second-countable]
status: lean
lean: TopologyByExample.Cardinals.weight_le_weakLindelofDegree_of_sigmaLocallyCountableBase
---
## Statement

In a space with a
[σ-locally countable base](../properties/sigma-locally-countable-base.md)
the weight is at most the weak Lindelöf degree, taking both cardinals
to be at least $\aleph_0$.

## Proof

Write $\kappa$ for the least infinite cardinal such that every
open cover has a subfamily of size at most $\kappa$ with dense union.
Fix one locally countable family of the base. Cover the space by
open neighbourhoods each meeting at most countably many members of
this family. Choose at most $\kappa$ of these neighbourhoods with
dense union. Every nonempty member of the family meets one of them,
so the family has size at most $\kappa\cdot\aleph_0=\kappa$.
Taking the union over countably many families gives the bound. $\blacksquare$
