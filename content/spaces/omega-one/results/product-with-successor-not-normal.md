---
name: '$\omega_1 \times (\omega_1 + 1)$ is not normal'
status: lean
lean: TopologyByExample.OmegaOne.not_normalSpace_prod_withTop
order: 8
---
## Statement

Let $\omega_1 + 1 = \omega_1 \cup \{\omega_1\}$ be $\omega_1$ with a greatest element
$\omega_1$ added, with its order topology. Then the product $\omega_1 \times (\omega_1 + 1)$
is not [normal](../../../properties/normal.md).

## Proof

The order $<$ on $\omega_1$ is a well order, $\omega_1$ has
[no greatest element](no-greatest-element.md), and
[every countable subset of $\omega_1$ is bounded above](countable-sets-bounded.md). So the
theorem that
[the product of a well order in which countable sets are bounded with its one-point extension is not normal](../../../theorems/well-order-plank-not-normal.md)
applies. $\blacksquare$

The order on $\omega_1 + 1$ is complete: every subset has a least upper bound, the
least element of the set of its upper bounds (which contains $\omega_1$), and a
greatest lower bound, the least element of the set when it is nonempty, and $\omega_1$
otherwise. So $\omega_1 + 1$ is compact, since
[completely linearly orderable spaces are compact](../../../theorems/complete-linearly-orderable-implies-compact.md).
The space $\omega_1$ is normal, being [linearly orderable](../linearly-orderable.md), since
[linearly orderable spaces are completely normal](../../../theorems/linearly-orderable-implies-completely-normal.md)
and [completely normal spaces are normal](../../../theorems/completely-normal-implies-normal.md).
Thus a product of a normal space with a compact Hausdorff space need not be normal. The
product is the space [$\omega_1 \times [0, \omega_1]$](../../omega-one-times-successor/index.md).

This product differs from the [Tychonoff plank](../../tychonoff-plank/index.md)
$(\omega_1 + 1) \times (\omega + 1)$. The same argument shows that $\omega + 1$ is compact, so
the Tychonoff plank is compact, by [Tychonoff's theorem](../../../theorems/tychonoff.md), and hence
normal, since
[compact Hausdorff spaces are normal](../../../theorems/compact-t2-implies-normal.md).
