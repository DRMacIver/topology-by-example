---
name: Nowhere dense refinement of the Michael line
construction:
  operator: nowhere-dense-refinement
  args: [michael-line]
lean:
  type: TopologyByExample.MichaelLine.Refined
  module: TopologyByExample.Spaces.AlphaMichael
forms:
  subject: the refined Michael line
---
## Definition

Take the [nowhere dense refinement](../../operators/nowhere-dense-refinement.md)
of the [Michael line](../michael-line/index.md). Each irrational point
is isolated, and a neighbourhood base at each rational $q$ consists of
the sets
$$
\{q\}\cup((q-\varepsilon,q+\varepsilon)\setminus\mathbb Q),
\qquad\varepsilon>0.
$$
Indeed, in the Michael line the irrational points are
[isolated and dense](../michael-line/dense-isolated-points.md).
The nowhere dense sets are therefore exactly the subsets of
$\mathbb Q$.

## Description

The isolated points [remain dense](../../theorems/nowhere-dense-refinement-dense-isolated-points.md).
Since the refinement is [nodec](../../theorems/nowhere-dense-refinement-nodec.md),
it is [submaximal](../../theorems/nodec-dense-isolated-points-imply-submaximal.md).
The Michael line is [σ-discrete](../michael-line/sigma-discrete.md)
and has a [σ-disjoint base](../michael-line/sigma-disjoint-base.md).
Hence the refinement is still
[σ-discrete](../../theorems/nowhere-dense-refinement-discrete-covers.md)
with a [σ-disjoint base](../../theorems/nowhere-dense-refinement-bases.md),
yet it is [not countably metacompact](countably-metacompact.md).
