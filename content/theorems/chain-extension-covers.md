---
name: Covering properties of chain extensions
kind: transfer
operator: chain-extension
clauses:
  - [~result.compact, arg1.compact]
  - [~arg1.compact, result.compact]
  - [~result.sigma-compact, arg1.sigma-compact]
  - [~arg1.sigma-compact, result.sigma-compact]
  - [~result.lindelof, arg1.lindelof]
  - [~arg1.lindelof, result.lindelof]
  - [~result.metacompact, arg1.metacompact]
  - [~arg1.metacompact, result.metacompact]
  - [~result.countably-metacompact, arg1.countably-metacompact]
  - [~arg1.countably-metacompact, result.countably-metacompact]
  - [~result.pseudocompact, arg1.pseudocompact]
  - [~arg1.pseudocompact, result.pseudocompact]
status: lean
lean: TopologyByExample.ChainExtension.countablyMetacompact_iff
lean_proof: >-
  ⟨TopologyByExample.ChainExtension.compact_iff.mp,
  TopologyByExample.ChainExtension.compact_iff.mpr,
  TopologyByExample.ChainExtension.sigmaCompact_iff.mp,
  TopologyByExample.ChainExtension.sigmaCompact_iff.mpr,
  TopologyByExample.ChainExtension.lindelof_iff.mp,
  TopologyByExample.ChainExtension.lindelof_iff.mpr,
  TopologyByExample.ChainExtension.metacompact_iff.mp,
  TopologyByExample.ChainExtension.metacompact_iff.mpr,
  TopologyByExample.ChainExtension.countablyMetacompact_iff.mp,
  TopologyByExample.ChainExtension.countablyMetacompact_iff.mpr,
  TopologyByExample.ChainExtension.pseudocompact_iff.mp,
  TopologyByExample.ChainExtension.pseudocompact_iff.mpr⟩
---
## Statement

The [chain extension](../operators/chain-extension.md) $C(X)$ of $X$ is
[compact](../properties/compact.md),
[$\sigma$-compact](../properties/sigma-compact.md),
[Lindelöf](../properties/lindelof.md),
[metacompact](../properties/metacompact.md),
[countably metacompact](../properties/countably-metacompact.md) or
[pseudocompact](../properties/pseudocompact.md) if and only if $X$ has
the same property.

## Proof

If $X$ is empty or is not separable, then $C(X)=X$ and there is nothing to
prove. Suppose that $X$ is nonempty and separable. The first five properties
pass to the closed subspace $X$. For the converses let $r$ be the collapse.
An open set containing $r(z)$ contains $z$. Consequently, for
$K\subseteq X$, a family of open sets covering $K$ also covers $r^{-1}(K)$.
Taking $K$ compact shows that $r^{-1}(K)$ is compact. This gives the claims for
compactness and $\sigma$-compactness, and $K=X$ gives the Lindelöf property.

*Metacompactness.* Let $\mathcal U$ be an open cover of $C(X)$, countable in the case of
countable metacompactness. The traces $U\cap X$ form an open cover of
$X$, which has a point-finite open refinement $\mathcal V$. The sets
$r^{-1}(V)$ for $V\in\mathcal V$ form an open cover of $C(X)$. If
$V\subseteq U\cap X$ then $r^{-1}(V)\subseteq U$, so this cover
refines $\mathcal U$. It is point finite, since $z\in r^{-1}(V)$
exactly when $r(z)\in V$.

*Pseudocompactness.* A continuous function $f\colon C(X)\to\mathbb R$ satisfies $f(z)=f(r(z))$,
since every neighbourhood of $f(r(z))$ contains $f(z)$. It therefore has the
same range as its restriction to $X$. Every continuous
$g\colon X\to\mathbb R$ is the restriction of $g\circ r$. Hence all such $f$ are
bounded if and only if all such $g$ are. $\blacksquare$
