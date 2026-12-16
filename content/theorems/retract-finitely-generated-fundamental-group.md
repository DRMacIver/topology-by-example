---
name: Finite generation of fundamental groups passes to retracts
kind: general
concerns:
  properties: [finitely-generated-fundamental-group]
status: lean
lean: TopologyByExample.fgFundamentalGroup_of_retract
---
## Statement

If $X$ is a retract of $Y$ and $Y$ has
[finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md),
then so does $X$.

## Proof

At each point of $X$ the homomorphism induced by the retraction is
surjective, since composing with the map induced by the inclusion gives
the identity. The images of a finite set of generators therefore
generate the fundamental group in $X$. $\blacksquare$
