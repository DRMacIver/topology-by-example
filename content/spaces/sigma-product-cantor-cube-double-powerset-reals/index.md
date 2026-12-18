---
name: '$\sigma$-product of the Cantor cube $2^{\mathcal P(\mathcal P(\mathbb R))}$'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube.SigmaProduct (Set (Set ℝ))"
  module: TopologyByExample.Spaces.FiniteBooleanPower
forms:
  subject: 'the $\sigma$-product of the Cantor cube $2^{\mathcal P(\mathcal P(\mathbb R))}$'
---
## Definition

Let $I=\mathcal P(\mathcal P(\mathbb R))$. Identify each finite subset of $I$ with its characteristic
function and give the resulting family the subspace topology from
$\{0,1\}^I$, where $\{0,1\}$ is discrete. A basic neighbourhood of $F$
specifies agreement with $F$ on a finite set of coordinates.
