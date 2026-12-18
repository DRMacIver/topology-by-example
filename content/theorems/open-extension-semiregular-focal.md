---
name: Semiregularity of an open extension and focal points
kind: transfer
operator: open-extension
clauses:
  - [~arg1.semiregular, arg1.has-focal-point, result.semiregular]
  - [~result.semiregular, ~arg1.has-focal-point]
status: lean
lean: TopologyByExample.OpenExtension.semiregularSpace_iff
lean_proof: >-
  ⟨fun h ↦ or_iff_not_imp_left.mpr fun hn ↦
  TopologyByExample.OpenExtension.semiregularSpace_iff.mpr ⟨h, hn⟩,
  fun h ↦ (TopologyByExample.OpenExtension.semiregularSpace_iff.mp h).2⟩
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$
is [semiregular](../properties/semiregular.md) if and only if $X$ is
semiregular and has no [focal point](../properties/has-focal-point.md).

## Proof

If the extension is semiregular, then
[so is its open subspace $X$](open-extension-semiregular-subspace.md).
If $x$ were a focal point of $X$, every open neighbourhood of $x$ in
the extension would contain $X$. Since the only neighbourhood of the
new point $p$ is the whole extension, $X$ would be dense. Thus no
regular open neighbourhood of $x$ could lie inside $X$.

Conversely, suppose $X$ is semiregular and has no focal point.
At $p$ the only neighbourhood is regular open.
Given $x\in X$ and an open neighbourhood $U$ of $x$ in the extension,
choose a proper open neighbourhood $W$ of $x$ in $X$. Choose a regular
open neighbourhood $R$ of $x$ in $X$ contained in $U\cap W$.

Since $R$ is proper and regular open, it is not dense in $X$. Hence
its closure in the extension omits some point of $X$, so $p$ cannot
lie in the interior of this closure. On the open subspace $X$ this
interior agrees with the interior of the closure in $X$, namely $R$.
Thus $R$ remains regular open in the extension. $\blacksquare$
