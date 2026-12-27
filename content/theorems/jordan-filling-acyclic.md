---
name: 'Rational acyclicity and simple connectivity in the plane'
kind: general
concerns: {properties: [rationally-acyclic, simply-connected]}
status: lean
lean: TopologyByExample.rationallyAcyclicSpace_iff_simplyConnectedSpace_plane
---
## Statement

A plane set is [rationally acyclic](../properties/rationally-acyclic.md)
if and only if it is [simply connected](../properties/simply-connected.md).

## Proof

A rationally acyclic space is nonempty and path connected. The vanishing of
$H_1$ over $\mathbb Q$ forces [Jordan filling](jordan-filling-homology.md),
which [kills all fundamental groups](jordan-filling-homotopy.md).

Conversely simple connectivity rules out a
[circle retract](jordan-filling-retract.md), since its infinite cyclic
fundamental group would inject into the trivial group.
All Jordan curves are therefore filled. As in the
[homology argument](jordan-filling-homology.md), every positive
singular cycle bounds. Nonemptiness and path connectedness give the assertion in
degree zero. The same argument works with integral coefficients. $\blacksquare$
