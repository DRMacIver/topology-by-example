---
name: A nonconstant real function suffices for complete regularity in a connected strongly locally homogeneous space
kind: implication
hypotheses: [strongly-locally-homogeneous, connected, ~strongly-connected]
conclusion: completely-regular
status: lean
lean: TopologyByExample.StrongLocalRegularity.completelyRegular_of_connected
---
## Statement

A [connected](../properties/connected.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space admitting a nonconstant continuous real function, that is, failing
[strong connectedness](../properties/strongly-connected.md), is
[completely regular](../properties/completely-regular.md).

## Proof

The space has [open orbits](slh-implies-open-orbits.md) and is therefore
[homogeneous](open-orbits-connected-implies-homogeneous.md).
No nonempty open set $U$ can have every continuous real function constant
on it. Indeed, precomposing with homeomorphisms would make every continuous
real function constant on each translate of $U$. These translates cover
the space, so every such function would be locally constant, hence constant.

Given $x$ in an open set $V$, choose an open neighbourhood $U\subseteq V$
of $x$ on which the homeomorphisms fixing every point outside $U$ act
transitively. Choose a continuous real function $f$ and $y\in U$ with
$f(x)\ne f(y)$. Taking such a homeomorphism $h$ with $h(x)=y$, the
[difference $f-f\circ h$](slh-functionally-hausdorff-implies-completely-regular.md)
is nonzero at $x$ and vanishes outside $V$. Rescaling by a continuous
map to $[0,1]$ separates $x$ from the complement of $V$. $\blacksquare$
