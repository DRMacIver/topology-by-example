---
name: Hereditary decomposability
status: lean
lean: TopologyByExample.SineInsertionConstruction.hereditarilyDecomposableSpace
---
## Statement

Every nondegenerate subcontinuum of $M$ is the union of two proper subcontinua.

## Proof

*Monotonicity of bonding maps on subcontinua.* We show that for each $n \in \mathbb{N}$ and each subcontinuum $C \subseteq X_{n+1}$, every fibre $C \cap p_n^{-1}(x)$ ($x \in X_n$) is connected (with the empty set counted as connected). If $x \notin D_n$, then $p_n^{-1}(x)$ is a singleton, so $C \cap p_n^{-1}(x)$ has at most one point. If $x \in D_n$, then either $C$ misses $p_n^{-1}(x)$, or $C \subseteq p_n^{-1}(x)$, or $C$ meets both $p_n^{-1}(x)$ and $X_{n+1} \setminus p_n^{-1}(x)$. In the first two cases $C \cap p_n^{-1}(x)$ is $\emptyset$ or $C$, both connected. In the third case, projecting via $(y, u) \mapsto (y, u(x))$ into the single-point [radial sine resolution](../../../theorems/sine-resolution-atomicity.md) $R_x(X_n)$ and applying the [sine-fibre crossing theorem](../../../theorems/sine-resolution-atomicity.md) shows that $C$ contains the entire inserted interval $p_n^{-1}(x)$, since all coordinates $u(b)$ for $b \in D_n \setminus \{x\}$ are uniquely determined over $x$; hence $C \cap p_n^{-1}(x) = p_n^{-1}(x) \cong [-1, 1]$ is connected.

*Hereditary decomposability of each stage.* We argue by induction on $n$. The initial stage $X_0 = I$ is hereditarily decomposable, since every nondegenerate subcontinuum of $I$ is a closed interval $[u, v]$ with $u < v$ and splits into $[u, (u + v)/2]$ and $[(u + v)/2, v]$. Assume that $X_n$ is hereditarily decomposable, and let $C \subseteq X_{n+1}$ be a subcontinuum that cannot be covered by two proper compact connected subsets. By the first step, $p_n|_C : C \to p_n(C)$ is a continuous monotone surjection from a compact space onto a Hausdorff space, so by the theorem on [compact monotone images of indecomposable spaces](../../../theorems/compact-monotone-images-indecomposable.md), $p_n(C)$ cannot be covered by two proper compact connected subsets either. Since $X_n$ is hereditarily decomposable, $p_n(C)$ must be a singleton $\{x\}$, so $C \subseteq p_n^{-1}(x)$. Because $p_n^{-1}(x)$ is either a singleton or homeomorphic to $[-1, 1]$ (where every nondegenerate subcontinuum splits into two proper closed subintervals), $C$ itself must be a singleton. Thus every nondegenerate subcontinuum of $X_{n+1}$ is the union of two proper subcontinua.

*Inverse limit.* Since every stage $X_n$ is Hausdorff and hereditarily decomposable and every bonding map $p_n$ restricts to a monotone map on every subcontinuum, $M$ is hereditarily decomposable by the theorem on [hereditary decomposability in inverse limits](../../../theorems/hereditary-monotone-inverse-limits.md). $\blacksquare$
