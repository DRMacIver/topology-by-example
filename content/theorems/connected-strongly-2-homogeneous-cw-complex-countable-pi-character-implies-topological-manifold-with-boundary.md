---
name: Connected strongly 2-homogeneous CW-complexes with countable π-character are topological manifolds with boundary
kind: implication
hypotheses:
  - connected
  - strongly-2-homogeneous
  - cw-complex
  - countable-pi-character
conclusion: topological-manifold-with-boundary
status: lean
lean: TopologyByExample.manifold_of_connected_stronglyTwoHomogeneous_cw_countablePiCharacter
lean_proof: "(Classical.em (Nonempty X)).elim (fun h ↦ letI : ConnectedSpace X := ⟨h⟩; TopologyByExample.manifold_of_connected_stronglyTwoHomogeneous_cw_countablePiCharacter) (fun h ↦ letI : IsEmpty X := not_nonempty_iff.mp h; ⟨⟨⟨0, fun x ↦ isEmptyElim x⟩⟩, inferInstance, inferInstance⟩)"
---
## Statement

Every [connected](../properties/connected.md), [strongly $2$-homogeneous](../properties/strongly-2-homogeneous.md) [CW-complex](../properties/cw-complex.md) with [countable π-character](../properties/countable-pi-character.md) is a [topological manifold (possibly with boundary)](../properties/topological-manifold-with-boundary.md).

## Proof

If $X$ is empty, it is vacuously a $0$-manifold with boundary. Assume therefore that $X$ is nonempty, and fix $p_0 \in X$. Let $d_0$ be the dimension of the unique open cell containing $p_0$, so $p_0$ lies in the $d_0$-skeleton $X^{(d_0)}$.

We first show that some nonempty open subset $U \subseteq X$ is contained in a finite skeleton $X^{(N)}$. Suppose not, and let $\{U_k : k \in \mathbb{N}\}$ be a countable local π-base of nonempty open sets at $p_0$ (repeating sets if finite; it is nonempty because $X$ is open and contains $p_0$). For each $k$, choose a point $y_k \in U_k \setminus X^{(\max(d_0, k))}$, and put $F = \{y_k : k \in \mathbb{N}\}$. Then $p_0 \notin F$. For every closed $m$-cell $\overline{e^m_j}$, since $\overline{e^m_j} \subseteq X^{(m)}$, every $y_k \in F \cap \overline{e^m_j}$ satisfies $k < m$, so $F \cap \overline{e^m_j}$ is finite and hence closed (as CW-complexes are Hausdorff). By the weak topology, $F$ is closed in $X$. Thus $X \setminus F$ is an open neighbourhood of $p_0$ containing no $U_k$, contradicting the definition of a local π-base.

Let $M \le N$ be maximal such that $U$ meets some open $M$-cell $e^M_i$, and put $W = U \cap e^M_i$. Then $W$ is nonempty and open in $X$: to verify openness by the weak topology, consider the preimage of $W$ under the characteristic map of any closed $m$-cell $\overline{e^m_j}$. For $m = M$ and $j = i$, this preimage is the intersection of the open preimage of $U$ with the open unit ball in $\mathbb{R}^M$, hence open in the closed ball. For any other cell $(m, j)$, the closed cell $\overline{e^m_j}$ misses $W$ (if $m > M$, its open cell misses $U$ by maximality of $M$ and its closure still lies in the closed set $X\setminus U$; if $m \le M$, the image of its attaching sphere lies in lower-dimensional cells disjoint from $e^M_i$, and distinct open cells are disjoint), so the preimage is empty and hence open.

Since $e^M_i$ is homeomorphic to the open unit ball in $\mathbb{R}^M$, any point $p \in W$ has an open neighbourhood homeomorphic to an open subset of $\mathbb{R}^M$. By strong $2$-homogeneity (for any $x \ne p$, take an autohomeomorphism mapping $(p, x)$ to $(x, p)$), every point of $X$ has an open neighbourhood homeomorphic to $\mathbb{R}^M$, and hence also admits a chart to the closed half-space model in dimension $M$.

In particular, $X$ is locally compact. Every connected locally compact CW-complex is
[completely metrizable](cw-connected-locally-compact-implies-completely-metrizable.md)
and [separable](cw-complex-connected-locally-compact-implies-separable.md),
hence second countable, and every CW-complex is [Hausdorff](cw-complex-implies-t2.md). Thus $X$ is a topological manifold with boundary. $\blacksquare$
