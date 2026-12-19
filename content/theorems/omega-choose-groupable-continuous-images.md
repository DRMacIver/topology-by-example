---
name: Continuous images inherit the groupable ω-subcover property
kind: general
concerns:
  properties: [omega-choose-groupable]
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.image
---
## Statement

If $f:X\to Y$ is a continuous surjection and $X$ has the
[groupable ω-subcover property](../properties/omega-choose-groupable.md),
then so does $Y$.

## Proof

Take inverse images of the members of an open $\omega$-cover of $Y$.
The resulting family is open, covers each finite subset of $X$ in
one member and excludes $X$ by surjectivity. Group a subcover and
replace each inverse image by its unique original set. The blocks
remain disjoint and finite. For a finite set in $Y$, lift its points
to a finite set in $X$. The member covering the lift in each sufficiently
late block gives a member covering the original set. $\blacksquare$
