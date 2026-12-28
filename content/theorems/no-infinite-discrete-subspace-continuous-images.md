---
name: "Discrete subspaces of continuous images"
kind: general
concerns: {properties: [no-infinite-discrete-subspace]}
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.image
---
## Statement

A continuous image of a space with [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
has no infinite discrete subspace.

## Proof

Let $f\colon X\to Y$ be a continuous surjection. Given a discrete
subspace $D$ of $Y$, choose a point $x_d$ above each $d\in D$.
A neighbourhood of $d$ meeting $D$ only at $d$ pulls back to a
neighbourhood of $x_d$ meeting the chosen set only at $x_d$.
The chosen set is therefore discrete, hence finite. Its image $D$ is finite. $\blacksquare$
