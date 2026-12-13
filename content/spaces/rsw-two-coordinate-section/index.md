---
name: Two-coordinate section of the Rubin–Schori–Walsh space
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
  - condition: nontrivial
    status: lean
    lean: instance
    lean_proof: TopologyByExample.FiniteRSW.cut_nontrivial
lean:
  type: TopologyByExample.FiniteRSW.Cut 2
  module: TopologyByExample.Spaces.FiniteRSWProfile
forms:
  subject: the two-coordinate section of the Rubin–Schori–Walsh space
---
## Definition

In the [Rubin–Schori–Walsh space](../rsw-space/index.md) write a point as
$(x,c,s)$, with $x$ in the Hilbert cube $H=[0,1]^{\mathbb N}$, $c$ a
Cantor code and $s$ in the convergent sequence $S$. For $N\geq 1$ let
$$
R_N=\{(x,c,s):s=0,\ x_i=0\text{ for all }i\geq N\}
$$
with the subspace topology. Indices start at zero. The **two-coordinate
section** is $R_2$.

At level $s=0$ the code $c$ selects one point $x$ as follows. Fix the
countable basis $(W_k)$ of the ambient product used in the construction.
For each $i$ and $b\in\{0,1\}$ form
$$
O_{i,b}(c)=\{u\in H:\exists k,\ c(i,k,b)=1,\ (u,c,0)\in W_k\}.
$$
A code is admissible when for each $i$ the two sets are disjoint and
$O_{i,b}(c)$ misses the face $u_i=1-b$. Take $x$ to be the
lexicographically least point outside all these sets. Membership in
$R_N$ requires that this selected point vanish from coordinate $N$ on.

## Description

The section is [completely metrizable](completely-metrizable.md),
[separable](separable.md) and [totally separated](totally-separated.md).
Its covering dimension is [finite](finite-dimensional.md) but
[greater than one](dim-at-most-one.md).
