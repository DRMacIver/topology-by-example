---
name: Product of the Franklin–Rajagopalan space with its one-point compactification
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by nontrivial_of_literal (TopologyByExample.FranklinRajagopalan.not_normalSpace_prod_onePoint)"}
lean:
  type: "TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan"
  module: TopologyByExample.Spaces.FranklinRajagopalanPlank
forms:
  subject: the product of the Franklin–Rajagopalan space with its one-point compactification
---
## Definition

Let $X$ be the [Franklin–Rajagopalan space](../franklin-rajagopalan-space/index.md),
with the notation of its page, and let $X^*$ be its
[one-point compactification](../../operators/one-point-compactification.md), with new
point $\infty$. The space is the product $X \times X^*$ of $X$ with its one-point
compactification.

## Description

Both factors are [separable](separable.md), Hausdorff, sequentially compact and weakly
locally compact, and so is the product. It is [Hausdorff](t2.md) and
[zero-dimensional](zero-dimensional.md), so completely regular, since
[zero-dimensional spaces are completely regular](../../theorems/zero-dimensional-implies-completely-regular.md).
It is [sequentially compact](sequentially-compact.md), hence countably compact, and
[weakly locally compact](weakly-locally-compact.md).

It is [not normal](normal.md): the diagonal $\{(x, x) : x \in X\}$ and the line
$X \times \{\infty\}$ are disjoint closed sets that cannot be separated, because
[compact sets of $X$ have bounded indices](../franklin-rajagopalan-space/results/compact-sets-bounded-indices.md)
while increasing sequences of indices converge. So a product of a sequentially compact,
completely regular space with a compact Hausdorff space need not be normal.
Being countably compact, Hausdorff and not normal, it is neither compact, since
[compact Hausdorff spaces are normal](../../theorems/compact-t2-implies-normal.md),
nor Lindelöf, since
[regular Lindelöf spaces are normal](../../theorems/regular-lindelof-implies-normal.md).

It is [not first countable](first-countable.md), in ZFC, since
[the one-point compactification $X^*$ is not first countable](results/compactification-not-first-countable.md),
even though $X$ itself is first countable when $\mathfrak{t} = \aleph_1$.
