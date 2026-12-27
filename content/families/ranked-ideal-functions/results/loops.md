---
name: 'Detecting loops coordinate by coordinate'
order: 15
status: lean
lean: TopologyByExample.SparseCube.Model.projection_injective
---
## Statement

At the identity the projections in difference coordinates induce
an injection
$$
 \pi_1(C_p(X,G),0)\longrightarrow\prod_{x\in X}\pi_1(G,0).
$$

## Proof

A loop uses at most countably many coordinates, by taking the
union of the supports at a countable dense set of times. If every
coordinate loop is null, choose based contractions of these loops.
Accelerate contraction number $n$ by using the parameter
$\min(1,(n+1)t)$ at homotopy time $t$.
At each positive time only finitely many coordinates remain active,
so the homotopy takes values in the function group. Continuity
and the based condition hold coordinatewise. Thus the kernel is trivial. $\blacksquare$
