---
name: Countable networks in separable path connected cut-point spaces
kind: implication
hypotheses: [cut-point-space, path-connected, separable]
conclusion: countable-network
status: lean
lean: TopologyByExample.CutPointSpace.countableNetwork_of_path
---
## Statement

A [separable](../properties/separable.md) [path connected](../properties/path-connected.md)
[cut-point space](../properties/cut-point-space.md) has a
[countable network](../properties/countable-network.md).

## Proof

Use a countable dense set in the [path cover](cut-point-path-cover.md).
Take the images of a countable basis of $[0,1]$ along all these paths.
For $x$ in an open set $U$, choose a path and a parameter mapping to
$x$. A basic neighbourhood of the parameter inside the inverse image
of $U$ gives a network member containing $x$ inside $U$. $\blacksquare$
