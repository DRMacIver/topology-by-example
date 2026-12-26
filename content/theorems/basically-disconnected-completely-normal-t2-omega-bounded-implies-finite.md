---
name: Basically disconnected completely normal Hausdorff ω-bounded spaces are finite
kind: implication
hypotheses:
  - basically-disconnected
  - completely-normal
  - t2
  - omega-bounded
conclusion: finite
status: lean
lean: TopologyByExample.finite_of_basicallyDisconnected_completelyNormal_t2_omegaBounded
---
## Statement

Every [basically disconnected](../properties/basically-disconnected.md), [completely normal](../properties/completely-normal.md), [Hausdorff](../properties/t2.md), [ω-bounded](../properties/omega-bounded.md) space is [finite](../properties/finite.md).

## Proof

Suppose for a contradiction that $X$ is an infinite space satisfying the hypotheses. Because [basically disconnected spaces are zero-set F-spaces](basically-disconnected-implies-zero-set-f-space.md) and [zero-set F-spaces are F-spaces](zero-set-f-space-implies-f-space.md), $X$ is an [F-space](../properties/f-space.md).

Choose a countably infinite subset $S \subseteq X$ and put $K = \overline{S}$. By ω-boundedness, $K$ is compact; as a subspace of $X$, $K$ is also Hausdorff and infinite (since $S \subseteq K$).

We show that $K$ is an F-space. Let $f, g : K \to \mathbb{R}$ be continuous functions whose cozero sets are disjoint. Define $h : K \to \mathbb{R}$ by $h(x) = |f(x)| - |g(x)|$. Because $X$ is completely normal, it is normal, so the Tietze extension theorem extends $h$ to a continuous function $H : X \to \mathbb{R}$. Putting $H^+(x) = \max(H(x), 0)$ and $H^-(x) = \max(-H(x), 0)$ gives continuous functions on $X$ with disjoint cozero sets, so their cozero sets have disjoint closures in $X$ since $X$ is an F-space. Intersecting those closures with $K$ shows that the cozero sets of $f$ and $g$ have disjoint closures in $K$.

Thus $K$ is an infinite compact Hausdorff F-space. Because [every infinite compact Hausdorff F-space contains a copy of $\beta\mathbb{N}$](f-space-compact-t2-infinite-implies-contains-beta-nat.md), $K$ [contains a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md). Yet $K$ is a subspace of the completely normal space $X$, hence is itself completely normal, contradicting that [no space containing a copy of $\beta\mathbb{N}$ is completely normal](contains-beta-nat-implies-not-completely-normal.md). $\blacksquare$
