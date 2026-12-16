---
name: '$\omega_1 \times [0, \omega_1]$'
aliases: ['$\omega_1 \times (\omega_1 + 1)$', '$[0, \omega_1) \times [0, \omega_1]$']
cross_ids:
  pi-base: S000218
construction:
  operator: product
  args: [omega-one, omega-one-plus-one]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne"
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
forms:
  subject: '$\omega_1 \times [0, \omega_1]$'
---
## Definition

The space is the product $\omega_1 \times [0, \omega_1]$ of the
[first uncountable ordinal](../omega-one/index.md) $\omega_1$, the countable ordinals with the order
topology, and the [closed ordinal space](../omega-one-plus-one/index.md) $[0, \omega_1]$, its
one-point compactification. Since
[$[0, \omega_1]$ is the set of ordinals at most $\omega_1$ with its order topology](../omega-one-plus-one/results/ordinal-space.md),
the space is $\omega_1 \times (\omega_1 + 1)$: a point is a pair $(s, t)$ of ordinals with
$s < \omega_1$ and $t \le \omega_1$, and each factor carries its order topology.

The *diagonal* is $\{(s, s) : s < \omega_1\}$, and the *top edge* is $\omega_1 \times \{\omega_1\}$.

## Description

The first factor is normal, since it is [linearly orderable](../omega-one/linearly-orderable.md) and
[linearly orderable spaces are completely normal](../../theorems/linearly-orderable-implies-completely-normal.md)
and [completely normal spaces are normal](../../theorems/completely-normal-implies-normal.md),
and the second factor is compact and Hausdorff. Their product is [not normal](normal.md): the
diagonal and the top edge are disjoint closed sets without disjoint neighbourhoods. So the product
of a normal space with a compact Hausdorff space need not be normal.

Being not normal, the space is not paracompact, since
[paracompact Hausdorff spaces are normal](../../theorems/paracompact-t2-implies-normal.md), and,
being [regular](../../theorems/product-regular.md), not Lindelöf, since
[regular Lindelöf spaces are normal](../../theorems/regular-lindelof-implies-normal.md). It is
nevertheless [sequentially compact](../../theorems/product-sequentially-compact.md), as both factors
are, and hence countably compact, since
[sequentially compact spaces are countably compact](../../theorems/sequentially-compact-implies-countably-compact.md).

The [Tychonoff plank](../tychonoff-plank/index.md) $[0, \omega_1] \times [0, \omega]$ is built in
the same way, with the convergent sequence $[0, \omega]$ in place of $\omega_1$. It is normal, but
an open subspace of it is not.
