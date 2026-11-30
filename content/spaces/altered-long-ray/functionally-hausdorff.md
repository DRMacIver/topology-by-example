---
value: true
status: lean
lean: TopologyByExample.AlteredLongRay.functionallyHausdorffSpace
---
Let $L^* = L \cup \{\infty\}$ be the [closed long ray](../closed-long-ray/index.md), and let
$i : X \to L^*$ be the identity of the underlying sets. It is continuous. On the open subspace $L$
of $X$ it is the inclusion of $L$ in $L^*$. At $\infty$: a neighbourhood of $\infty$ in $L^*$ contains
$\{\infty\} \cup (L \setminus K)$ for a compact $K \subseteq L$; a compact subset of a linear order
is bounded above, say by $(\beta, t)$, and then $U_{\beta + 1}$ is mapped into $\{\infty\} \cup (L \setminus K)$, since its points
of $L$ have first coordinate above $\beta$.

The space $L^*$ is [compact](../../theorems/one-point-compactification-compact.md) and
[Hausdorff](../../theorems/one-point-compactification-t2.md), hence
[normal](../../theorems/compact-t2-implies-normal.md). Being Hausdorff it is
[T₁](../../theorems/t2-implies-t1.md) and so [R₀](../../theorems/t1-implies-r0.md); hence it is
[completely regular](../../theorems/normal-r0-implies-completely-regular.md) and so
[functionally Hausdorff](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md).
If $x \ne y$ in $X$, then $i(x) \ne i(y)$, and a continuous $f : L^* \to \mathbb{R}$ with
$f(i(x)) \ne f(i(y))$ gives the continuous function $f \circ i$ on $X$ separating $x$ and $y$.
$\blacksquare$
