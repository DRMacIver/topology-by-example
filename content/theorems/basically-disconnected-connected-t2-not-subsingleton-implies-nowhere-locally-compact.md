---
name: Nontrivial basically disconnected connected Hausdorff spaces are nowhere locally compact
kind: implication
hypotheses:
  - basically-disconnected
  - connected
  - t2
  - ~subsingleton
conclusion: nowhere-locally-compact
status: lean
lean: TopologyByExample.not_basicallyDisconnected_preconnected_t2_not_nowhereLocallyCompact_nontrivial
lean_proof: Classical.byContradiction (fun hnlc ↦ @TopologyByExample.not_basicallyDisconnected_preconnected_t2_not_nowhereLocallyCompact_nontrivial _ _ inferInstance inferInstance inferInstance (not_subsingleton_iff_nontrivial.mp h4) hnlc)
---
## Statement

Every [basically disconnected](../properties/basically-disconnected.md), [connected](../properties/connected.md), [Hausdorff](../properties/t2.md) space with [at least two points](../properties/subsingleton.md) is [nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

Suppose for a contradiction that $X$ is a basically disconnected connected Hausdorff space with at least two points that is not nowhere locally compact. Then there exist a point $x \in X$ and a compact set $K \subseteq X$ with $x \in \operatorname{int}(K)$. Pick a point $y \in X$ with $y \ne x$, and set $U = \operatorname{int}(K) \setminus \{y\}$. Since $X$ is Hausdorff, $U$ is open in $X$, $x \in U$, and $U \subseteq K$.

As a compact Hausdorff space, $K$ is normal. By Urysohn's lemma on $K$, there exists a continuous function $f : K \to [0, 1]$ with $f(x) = 1$ and $f = 0$ on $K \setminus U$. Extending $f$ by $0$ on $X \setminus U$ yields a well-defined continuous function $g : X \to \mathbb{R}$ by the pasting lemma on the two closed sets $K$ and $X \setminus U$, whose union is $X$. Because $g(x) = 1$ and $g(y) = 0$, $g$ is nonconstant. Yet [basically disconnected connected spaces are strongly connected](basically-disconnected-connected-implies-strongly-connected.md), so every continuous real-valued function on $X$ is constant, a contradiction. $\blacksquare$
