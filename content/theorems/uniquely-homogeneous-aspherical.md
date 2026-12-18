---
name: Asphericity descends from the uniquely homogeneous extension
kind: general
concerns:
  properties: [uniquely-homogeneous, aspherical]
status: lean
lean: TopologyByExample.RigidStarTree.aspherical
---
## Statement

If the [uniquely homogeneous extension](uniquely-homogeneous-extension.md)
of a nonempty $T_1$ space $X$ is [aspherical](../properties/aspherical.md),
then so is $X$.

## Proof

For $n\ge2$ represent elements of $\pi_n(X,x)$ by maps of the
$n$-cube sending its boundary to $x$. Include two such maps in the
extension. Asphericity supplies a homotopy between them relative to
the boundary. Its domain is an $(n+1)$-cube, hence connected and
first-countable. Composition with the return map is continuous and
gives a homotopy in $X$ between the original maps relative to the
boundary. $\blacksquare$
