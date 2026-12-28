---
name: "Closed surjections from $\\Delta$-spaces"
kind: general
concerns: {properties: [delta-set-space]}
status: lean
lean: TopologyByExample.DeltaSetSpace.of_closed_surjection
---
## Statement

If $f:X\to Y$ is a closed surjection and $X$ is a [$\Delta$-space](../properties/delta-set-space.md),
then $Y$ is a $\Delta$-space.

## Proof

Pull back an increasing countable cover of $Y$. Take a
[closed refinement](delta-set-space-closed-cover-criterion.md)
on $X$ and send each member forward by $f$. Its image is closed,
lies in the corresponding member of the original cover, and
the images cover $Y$ by surjectivity. $\blacksquare$
