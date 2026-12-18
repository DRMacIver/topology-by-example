---
name: '$\sigma$-product of the Cantor cube $2^{\mathbb R}$'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube.SigmaProduct ℝ"
  module: TopologyByExample.Spaces.FiniteBooleanPower
forms:
  subject: 'the $\sigma$-product of the Cantor cube $2^{\mathbb R}$'
---
## Definition

Let $I=\mathbb R$. Identify each finite subset of $I$ with its characteristic
function and give the resulting family the subspace topology from
$\{0,1\}^I$, where $\{0,1\}$ is discrete. A basic neighbourhood of $F$
specifies agreement with $F$ on a finite set of coordinates.
