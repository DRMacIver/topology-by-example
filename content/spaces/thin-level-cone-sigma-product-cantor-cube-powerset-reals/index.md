---
name: 'Thin level cone over the $\sigma$-product of the Cantor cube $2^{\mathcal{P}(\mathbb{R})}$'
construction:
  operator: thin-level-cone
  args: [sigma-product-cantor-cube-powerset-reals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by have : Nonempty (TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals) := (⟨⟨fun _ ↦ false, by change {i : Set ℝ | false = true}.Finite; simp⟩⟩); infer_instance"}
lean:
  type: "TopologyByExample.LevelCone TopologyByExample.ThinLevels TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals"
  module: TopologyByExample.Spaces.LevelConeSpaces
forms:
  subject: 'the thin level cone over the $\sigma$-product of the Cantor cube $2^{\mathcal{P}(\mathbb{R})}$'
---
## Definition

Let $X$ be [the $\sigma$-product of the Cantor cube $2^{\mathcal{P}(\mathbb{R})}$](../sigma-product-cantor-cube-powerset-reals/index.md). The space is the [thin level cone](../../operators/thin-level-cone.md) $\Lambda(X)$ over $X$. It consists of an apex and the product of $X$ with the countable space $S$ of all eventually constant sequences of natural numbers. The eventual value of a sequence is its level. A neighbourhood of a point of $S$ of even level needs to contain only nearby points of the same level, and one of a point of odd level nearby points of the same and the two adjacent levels. A neighbourhood of the apex contains all points above some level.

## Description

The space $\Lambda(X)$ is [strongly connected](../../theorems/thin-level-cone-strongly-connected.md) but neither [regular](../../theorems/thin-level-cone-not-regular.md) nor [locally connected](../../theorems/thin-level-cone-local-connectedness.md). Since $X$ is [totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md), the apex is a [dispersion point](../../theorems/thin-level-cone-dispersion.md).

The space $X$ is [Urysohn](../../theorems/t0-regular-implies-urysohn.md) and [semiregular](../../theorems/regular-implies-semiregular.md), and so is [the cone](../../theorems/thin-level-cone-separation.md). Moreover, $X$ is [Fréchet–Urysohn](../sigma-product-cantor-cube-powerset-reals/frechet-urysohn.md) but neither [first countable](../../theorems/first-countable-implies-countable-pi-character.md) nor [separable](../../theorems/separable-regular-implies-weight-at-most-c.md), and by the theorems on [bases](../../theorems/thin-level-cone-bases.md), [sequences](../../theorems/thin-level-cone-sequences.md) and [density](../../theorems/thin-level-cone-density.md) the cone has the same properties. For the Fréchet–Urysohn property this uses that $X$ has [countable strong fan tightness](../sigma-product-cantor-cube-powerset-reals/countable-strong-fan-tightness.md). The cone satisfies the [countable chain condition](../../theorems/thin-level-cone-density.md), like $X$.

Finally, $X$ is [σ-compact](../sigma-product-cantor-cube-powerset-reals/sigma-compact.md), and [the same is true of the cone](../../theorems/thin-level-cone-coverings.md). The cone is [meagre in itself](../../theorems/thin-level-cone-category.md).
