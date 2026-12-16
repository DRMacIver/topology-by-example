---
name: Finite-dimensional Erdős star
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: "⟨TopologyByExample.FiniteErdosStar.tip⟩"
lean:
  type: TopologyByExample.FiniteErdosStar.Space
  module: TopologyByExample.Spaces.Polish.Bundle17
forms:
  subject: the finite-dimensional Erdős star
---
## Definition

Let $E$ be the [complete Erdős dispersion space](../complete-erdos-dispersion-space/index.md),
with point at infinity $p$. Let $R$ be the
[two-coordinate section of the Rubin–Schori–Walsh space](../rsw-two-coordinate-section/index.md), and put
$Z=R\times\{0,1\}$ with the two-point factor discrete. Equip $E\times Z$
with the maximum product metric $d$, using the given metric on $E$ and
compatible complete metrics on the other factors.

The **finite-dimensional Erdős star** is obtained by identifying $\{p\}\times Z$ to a
single point $a$, the *tip*. Write $q$ for the identification map and
$t(x,z)=d_E(x,p)$. Use the metric
$$
D(q(u),q(v))=\min\{d(u,v),\ t(u)+t(v)\}.
$$
For each $z\in Z$ the branch $x\mapsto q(x,z)$ is an isometric copy
of $E$, since travelling via $p$ cannot shorten distances in $E$.

## Description

The star is [separable](separable.md) and
[completely metrizable](completely-metrizable.md). Its tip is a
[dispersion point](has-dispersion-point.md). The two copies of the
index space can be [interchanged](rigid.md).
Every continuous self-map [has a fixed point](fixed-point-property.md).
The star is [finite-dimensional](finite-dimensional.md) and has
[dimension greater than one](dim-at-most-one.md).
