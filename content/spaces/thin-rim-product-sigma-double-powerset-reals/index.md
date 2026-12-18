---
name: 'Thin rim product over $\sigma(2^{\mathcal{P}(\mathcal{P}(\mathbb{R}))}) \oplus 1$'
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "⟨TopologyByExample.PortProduct.glue _ _ (Classical.arbitrary _, Classical.arbitrary _)⟩"}
lean:
  type: "TopologyByExample.ThinProductSigma.RimSigma (Set (Set ℝ))"
  module: TopologyByExample.Theorems.ThinProductSigma
forms:
  subject: 'the thin rim product over $\sigma(2^{\mathcal{P}(\mathcal{P}(\mathbb{R}))}) \oplus 1$'
---
## Definition

Take the thin rim tree $C$ with its countable closed discrete set $P$ of apex ports, and form the
quotient of $C \times X$ obtained by collapsing each fibre $\{p\} \times X$ ($p \in P$) to a
single point, where $X = \sigma(2^{\mathcal{P}(\mathcal{P}(\mathbb{R}))}) \oplus 1$ is the $\sigma$-product of the Cantor cube
$2^{\mathcal{P}(\mathcal{P}(\mathbb{R}))}$ with an isolated point adjoined.
