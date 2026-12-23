---
name: "Wedge of copies of the comb of a countable connected space over the countable chain of the large gated continuum"
construction:
  operator: wedge-of-copies
  args: [roy-steps-comb, chain-large-gated]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies TopologyByExample.RoyComb TopologyByExample.GatedBig.ChainSpace"
  module: TopologyByExample.Spaces.WedgeOfCopiesFurtherSpaces
forms:
  subject: "the wedge of copies of the comb of a countable connected space over the countable chain of the large gated continuum"
---
## Definition

Let $X$ be [the comb of copies of a countable connected space](../roy-steps-comb/index.md), and let $L$ be [the countable chain of the large gated continuum](../chain-large-gated/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. Here $x_0$ is an arbitrary point of $X$, which we fix. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [strongly connected](../../theorems/connected-countable-implies-strongly-connected.md), and so is [the wedge](../../theorems/wedge-of-copies-connected.md). The wedge is not [path connected](../../theorems/wedge-of-copies-connected.md), since $X$ [is not](../../theorems/totally-path-disconnected-path-connected-implies-subsingleton.md). The wedge has no [dispersion point](../../theorems/wedge-of-copies-dispersion.md), since $X$ [has none](../../theorems/dispersion-point-implies-biconnected.md).

The wedge is [Urysohn](../../theorems/wedge-of-copies-separation.md), [semiregular](../../theorems/wedge-of-copies-semiregular.md), [locally connected](../../theorems/wedge-of-copies-locally-connected.md) and [totally path disconnected](../../theorems/wedge-of-copies-paths.md), since both $X$ and $L$ have these properties. It is not [locally path connected](../../theorems/wedge-of-copies-locally-connected.md), because $X$ [is not](../../theorems/totally-path-disconnected-locally-path-connected-implies-discrete.md).

The wedge is not [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md), because $X$ [is not](../../theorems/sequential-sequentially-discrete-implies-discrete.md). It is not [separable](../../theorems/wedge-of-copies-density.md), because $L$ [is not](../../theorems/separable-t2-implies-cardinality-at-most-2-to-c.md). It is not [first countable](../../theorems/wedge-of-copies-bases.md), because $X$ [is not](../../theorems/first-countable-implies-frechet-urysohn.md). It is not even [countably tight](../../theorems/wedge-of-copies-tightness.md), because $L$ contains a [copy of $\beta\mathbb N$](../chain-large-gated/contains-beta-nat.md) and hence [is not](../../theorems/contains-beta-nat-implies-not-countable-tightness.md). It satisfies the [countable chain condition](../../theorems/wedge-of-copies-density.md), because $X$ is [separable](../../theorems/countable-implies-separable.md) and $L$ [satisfies the condition](../chain-large-gated/countable-chain-condition.md).

The wedge is not [countably compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is not](../../theorems/lindelof-countably-compact-implies-compact.md). It is [σ-compact](../../theorems/wedge-of-copies-compactness.md), since both $X$ and $L$ have this property. It is [meagre in itself](../../theorems/wedge-of-copies-category.md), because $X$ [is](../../theorems/countable-t1-second-category-implies-isolated-point.md). It has [more than $2^{\mathfrak c}$ points](../../theorems/wedge-of-copies-cardinality.md), because [$L$ has](../chain-large-gated/cardinality-at-most-2-to-c.md).
