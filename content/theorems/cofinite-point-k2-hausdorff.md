---
name: The cofinite-point extension of a T₁ anticompact space is $k_2$-Hausdorff
kind: transfer
operator: cofinite-point
clauses:
  - [~arg1.t1, ~arg1.anticompact, result.k2-hausdorff]
status: lean
lean: TopologyByExample.SatX3.kTwoHausdorff_cofinitePoint
lean_proof: "fun h1 h2 ↦ @TopologyByExample.SatX3.kTwoHausdorff_cofinitePoint X _ h1 h2"
---
## Statement

If $X$ is [T₁](../properties/t1.md) and [anticompact](../properties/anticompact.md), then its
[cofinite-point extension](../operators/cofinite-point.md) $E(X)$ is
[$k_2$-Hausdorff](../properties/k2-hausdorff.md).

## Proof

Write $E(X) = X \cup \{p\}$. The space $E(X)$ is T₁, so each singleton is closed.

*Preimages of original points are open.* Let $K$ be a compact Hausdorff space, $f : K \to E(X)$
continuous and $a \in X$, and let $z \in f^{-1}(a)$. The set $f^{-1}(\{p\})$ is closed, so its complement
$Z$ is an open neighbourhood of $z$. As $K$ is locally compact, $z$ has a compact neighbourhood
$C \subseteq Z$. The image $f(C)$ is a compact subset of $X$, because the original space is an open
subspace, hence it is finite. The set $D = C \cap f^{-1}(f(C) \setminus \{a\})$ is a closed subset of
$K$ (a compact set meeting a finite union of closed fibres) that omits $z$. Therefore $C \setminus D$ is
a neighbourhood of $z$, and it is contained in $f^{-1}(a)$, since $f(C)$ is finite and every point of
$C \setminus D$ is mapped to $a$. So $f^{-1}(a)$ is open.

*Coincidence sets are closed.* Let $f, g : K \to E(X)$ be continuous, and let $z \in K$ with
$f(z) \ne g(z)$. At least one of $f(z), g(z)$ lies in $X$; by symmetry say $f(z) = a \in X$. Then
$f^{-1}(a)$ is open, and $g^{-1}(E(X) \setminus \{a\})$ is open because $\{a\}$ is closed. The
intersection is an open neighbourhood of $z$ on which $f = a \neq g$. So the set where $f \ne g$ is
open, and the coincidence set is closed. $\blacksquare$
