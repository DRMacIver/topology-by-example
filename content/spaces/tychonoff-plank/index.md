---
name: "Tychonoff plank"
aliases: ['$[0, \omega_1] \times [0, \omega]$', '$(\omega_1 + 1) \times (\omega + 1)$']
cross_ids:
  steen-seebach: [86]
  pi-base: S000078
construction:
  operator: product
  args: [omega-one-plus-one, countable-successor-ordinal]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨(OnePoint.infty, ⟨0, Ordinal.omega0_pos.trans TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one⟩)⟩"}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by have : Nonempty (Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := ⟨⟨0, Ordinal.omega0_pos.trans TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one⟩⟩; infer_instance"}
lean:
  type: "OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})"
  module: TopologyByExample.Spaces.TychonoffPlank
references:
  - {source: engelking, locator: "Problem 3.12.20(a), p. 237", note: 'calls the deleted plank $T \setminus \{(\omega_1, \omega)\}$ the Tychonoff plank'}
forms:
  subject: the Tychonoff plank
---
## Definition

Let $[0, \omega_1]$ be the [closed ordinal space](../omega-one-plus-one/index.md): the ordinals up
to and including the first uncountable ordinal $\omega_1$, with the order topology. Let
$[0, \omega] = \mathbb{N} \cup \{\omega\}$ be the ordinals up to and including the first infinite
ordinal $\omega$, with the order topology: every natural number is isolated, and the neighbourhoods
of $\omega$ are the sets containing $\omega$ and all but finitely many natural numbers. This is the
[ordinal space $\omega + 1$](../countable-successor-ordinal/index.md), a convergent sequence
together with its limit. The **Tychonoff plank** is the product
$$T = [0, \omega_1] \times [0, \omega].$$
Taking $[0, \omega_1]$ to be the one-point compactification of $\omega_1$ or the ordinals at most
$\omega_1$ with the order topology gives [the same space](results/ordinal-product.md).

The point $(\omega_1, \omega)$ is the *corner* of $T$. The *right edge* is
$\{\omega_1\} \times \mathbb{N}$ and the *top edge* is $\omega_1 \times \{\omega\}$, where $\omega_1$
also stands for the set of countable ordinals. The subspace $T \setminus \{(\omega_1, \omega)\}$ is
the *deleted Tychonoff plank*, which has
[a page of its own](../deleted-tychonoff-plank/index.md).

## Description

The plank is a product of two compact Hausdorff spaces, so it is compact, by the theorem that
[a product of two nonempty spaces is compact iff both factors are](../../theorems/product-compact.md),
and Hausdorff, since
[a product of two nonempty spaces is Hausdorff iff both factors are](../../theorems/product-t2.md).
So it is normal, since
[compact Hausdorff spaces are normal](../../theorems/compact-t2-implies-normal.md). It is also
[zero-dimensional](../../theorems/product-zero-dimensional.md) and
[scattered](../../theorems/product-scattered.md), as both factors are.

Yet [the deleted plank is not normal](results/deleted-plank-not-normal.md): the right edge and the
top edge are disjoint closed subsets of it that have no disjoint neighbourhoods. So the plank is a
compact Hausdorff space with an open subspace that is not normal, and it is
[not completely normal](completely-normal.md). Normality does not pass to open subspaces, even of
compact Hausdorff spaces.

The space [$\omega_1 \times [0, \omega_1]$](../omega-one-times-successor/index.md) is built in the
same way from $[0, \omega_1]$ and the countable ordinals, and is not normal itself, although its
second factor is compact.
