---
name: Erdős star over the discrete double power set of the reals
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: "⟨TopologyByExample.DiscreteErdosStar.tip (Set (Set ℝ))⟩"
lean:
  type: TopologyByExample.DoublePowerSetErdosStar
  module: TopologyByExample.Spaces.DiscreteErdosStars
forms:
  subject: the Erdős star over the discrete double power set of the reals
---
## Definition

Let $E$ be the [complete Erdős dispersion space](../complete-erdos-dispersion-space/index.md),
with point at infinity $p$. Let $L$ be the [discrete space on the double power set of the reals](../discrete-supercontinuum/index.md), with a compatible complete metric, and put
$Z=L\times\{0,1\}$ with the two-point factor discrete. Equip $E\times Z$ with the maximum
product metric $d$ and identify $\{p\}\times Z$ to a single point $a$, the *tip*. Writing
$q$ for the identification map and $t(x,z)=d_E(x,p)$, the star carries the metric
$$
D(q(u),q(v))=\min\{d(u,v),\ t(u)+t(v)\}.
$$
The construction is that of the [Erdős star](../erdos-star/index.md), with a discrete label space
in place of the Rubin–Schori–Walsh space.
