---
name: 'Weak Lindelöf degree bounds the size of a σ-locally finite $\pi$-base'
kind: general
concerns:
  properties: [sigma-locally-finite-pi-base, weakly-lindelof, countable-pi-weight]
status: lean
lean: TopologyByExample.Cardinals.piWeight_le_weakLindelofDegree
---
## Statement

If $X$ has a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md),
then its $\pi$-weight is at most its weak Lindelöf degree.
Here the weak Lindelöf degree is the least infinite cardinal $\kappa$
such that every open cover has a subfamily of size at most $\kappa$
with dense union.

## Proof

Fix one locally finite family in the decomposition of the $\pi$-base.
Cover $X$ by open sets each meeting only finitely many members of
the family. At most $\kappa$ of these open sets have dense union,
so every member meets one of the selected open sets. There are at
most $\kappa$ members. The countable union of the families also has
size at most $\kappa$. $\blacksquare$
