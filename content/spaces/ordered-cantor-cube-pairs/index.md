---
name: Ordered pair extension of the Cantor cube of weight $\mathfrak c$
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OrderedCantorPairs.Cube.Model
  module: TopologyByExample.Spaces.LargePairExtension
forms:
  subject: the ordered pair extension of the Cantor cube of weight $\mathfrak c$
---
## Definition

Let $K=\{0,1\}^{\mathbb R}$ be the [Cantor cube of weight
$\mathfrak c$](../cantor-cube-continuum/index.md).
Take its [ordered pair extension](../../theorems/ordered-pair-extension.md).
This keeps $K$ open and for each ordered pair of distinct $a,b\in K$ adds a point $p_{ab}$.
A basic neighbourhood of $p_{ab}$ consists of $p_{ab}$ together with
$U\setminus\{a,b\}$, where $U$ is an open set in $K$ containing $a$ and $b$.

## Description

Every continuous map to a Hausdorff space is [constant](strongly-connected.md).
Nevertheless, every point has a [Hausdorff neighbourhood](locally-hausdorff.md),
there is a [compact open basis](compact-open-basis.md), and every compact
connected subset has [at most one point](punctiform.md).

The extension of [ordinary Cantor space](../ordered-cantor-pairs/index.md)
has a [σ-locally finite network](../ordered-cantor-pairs/sigma-locally-finite-network.md).
Increasing the number of coordinates to $\mathfrak c$ preserves
[separability](separable.md) and [rules out such a network](sigma-locally-finite-network.md).
The new points form a [closed discrete set](results/discrete.md) of size
$2^{\mathfrak c}$.
