---
name: "Wedge of copies of the condensed Bernstein–Niemytzki corkscrew over the Jones chain of a cube product"
construction:
  operator: wedge-of-copies
  args: [hewitt-condensed-bernstein-niemytzki, cube-chain]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies TopologyByExample.HewittCondensedBernsteinNiemytzki.Space TopologyByExample.CubeChain"
  module: TopologyByExample.Spaces.WedgeOfCopiesFurtherSpaces
forms:
  subject: "the wedge of copies of the condensed Bernstein–Niemytzki corkscrew over the Jones chain of a cube product"
---
## Definition

Let $X$ be [Hewitt's condensed Bernstein–Niemytzki corkscrew](../hewitt-condensed-bernstein-niemytzki/index.md), and let $L$ be [the Jones chain of the product of a dense convex set with the continuum cube](../cube-chain/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. Here $x_0$ is an arbitrary point of $X$, which we fix. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [strongly connected](../hewitt-condensed-bernstein-niemytzki/strongly-connected.md), and so is [the wedge](../../theorems/wedge-of-copies-connected.md). The wedge is [path connected](../../theorems/wedge-of-copies-connected.md), since $X$ [is](../../theorems/connected-locally-path-connected-implies-path-connected.md). The wedge has no [dispersion point](../../theorems/wedge-of-copies-dispersion.md), since $X$ [has none](../../theorems/dispersion-point-implies-countable-dispersion-set.md). It does not even have a [countable dispersion set](../../theorems/wedge-of-copies-countable-dispersion-set.md), since $X$ [has none](../hewitt-condensed-bernstein-niemytzki/has-countable-dispersion-set.md).

The wedge is [Urysohn](../../theorems/wedge-of-copies-separation.md), [semiregular](../../theorems/wedge-of-copies-semiregular.md), [locally connected](../../theorems/wedge-of-copies-locally-connected.md) and [locally path connected](../../theorems/wedge-of-copies-locally-connected.md), since both $X$ and $L$ have these properties.

The wedge is not [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md), because $X$ [is not](../../theorems/sequentially-discrete-implies-totally-path-disconnected.md). It is not [separable](../../theorems/wedge-of-copies-density.md), because $X$ [is not](../../theorems/separable-implies-countable-chain-condition.md). It is not [first countable](../../theorems/wedge-of-copies-bases.md), because $L$ [is not](../cube-chain/first-countable.md). It is not even [countably tight](../../theorems/wedge-of-copies-tightness.md), because $L$ contains a [copy of $\beta\mathbb N$](../cube-chain/contains-beta-nat.md) and hence [is not](../../theorems/contains-beta-nat-implies-not-countable-tightness.md). The wedge does not satisfy the [countable chain condition](../../theorems/wedge-of-copies-density.md), because $X$ [does not satisfy it](../hewitt-condensed-bernstein-niemytzki/countable-chain-condition.md).

The wedge is not [countably compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is not](../../theorems/countably-compact-implies-countably-paracompact.md). It is not [σ-compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is not](../../theorems/sigma-compact-t2-implies-metacompact.md). It is not [Lindelöf](../../theorems/wedge-of-copies-coverings.md), because $X$ [is not](../../theorems/lindelof-countably-metacompact-implies-metacompact.md). It is not [metacompact](../../theorems/wedge-of-copies-coverings.md), because $X$ [is not](../hewitt-condensed-bernstein-niemytzki/metacompact.md). It is [meagre in itself](../../theorems/wedge-of-copies-category.md), because $X$ [is](../hewitt-condensed-bernstein-niemytzki/second-category.md).
