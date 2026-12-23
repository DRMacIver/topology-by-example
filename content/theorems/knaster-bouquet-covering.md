---
name: Covering properties of Knaster–Kuratowski bouquets
kind: transfer
operator: knaster-bouquet
clauses:
  - [~arg1.countably-metacompact, result.countably-metacompact]
  - [~result.countably-metacompact, arg1.countably-metacompact]
  - [~result.countably-paracompact, arg1.countably-paracompact]
  - [~result.metacompact, arg1.metacompact]
  - [~arg1.compact, result.paracompact]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.not_countablyMetacompactSpace_of_not
lean_proof: "⟨fun _ ↦ inferInstance, fun _ ↦ by_contra fun h ↦ TopologyByExample.KnasterDowkerBouquet.not_countablyMetacompactSpace_of_not h inferInstance, fun _ ↦ TopologyByExample.KnasterDowkerBouquet.isClosedEmbedding_base.countablyParacompactSpace, fun _ ↦ TopologyByExample.KnasterDowkerBouquet.isClosedEmbedding_base.metacompactSpace, fun _ ↦ TopologyByExample.CompactParacompactProfiles.knasterDowkerBouquet_paracompactSpace_of_compactSpace⟩"
---
## Statement

The [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md) $B_K(X)$ is [countably
metacompact](../properties/countably-metacompact.md) if and only if $X$ is. If $B_K(X)$ is
[countably paracompact](../properties/countably-paracompact.md) or
[metacompact](../properties/metacompact.md), so is $X$. If $X$ is
[compact](../properties/compact.md), then $B_K(X)$ is [paracompact](../properties/paracompact.md).

## Proof

The space $X$ is a closed subspace of $B=B_K(X)$, and countable metacompactness, countable
paracompactness and metacompactness pass to closed subspaces.

Let $K$ be the fan with apex $p$ and chosen foot $b$, and let $a$ be the apex of $B$. Let
$\kappa\colon B\to K$ be the continuous map sending $a$ to $p$, all of $X$ to $b$ and $(x,z)$ to
$z$, and let $\rho\colon B\setminus\{a\}\to X$ be the continuous map sending $x$ and $(x,z)$ to $x$.
The open set $Q=B\setminus(X\cup\{a\})$ is a topological sum of metrizable spaces, so it is
metrizable and hence paracompact.

*Countable metacompactness.* Let $\{U_n\}$ be a countable open cover of $B$, and suppose that $X$ is
countably metacompact. The cover $\{U_n\cap X\}$ of $X$ has a point-finite open refinement. Uniting
its members according to a chosen index $n$, we obtain open sets $V_n\subseteq U_n\cap X$ that cover
$X$ and still form a point-finite family. The sets $U_n\cap\rho^{-1}(V_n)$ are open in $B$, cover
$X$, and form a point-finite family, since $w$ lies only in those with $\rho(w)\in V_n$. Add one
$U_m$ containing $a$, and a point-finite open refinement in $Q$ of the sets $U_n\cap Q$. The result
is a point-finite open refinement of the given cover.

*Compact base.* Let $\mathcal U$ be an open cover of $B$, and suppose that $X$ is compact. Finitely
many sets $V_i$ cover $X$ for which some $r_i>0$ and some member of $\mathcal U$ satisfy
$$
W_i=\{w\ne a:\rho(w)\in V_i,\ d(\kappa(w),b)<r_i\}\subseteq U_i\in\mathcal U.
$$
Let $s>0$ be a lower bound of the $r_i$ with $s<d(p,b)$. The sets $W_i$ cover
$\{w:d(\kappa(w),b)<s\}$. Choose $t>0$ such that $A=\{w:d(\kappa(w),p)<t\}$ is contained in a member
of $\mathcal U$. Take a locally finite open refinement $\mathcal W$ in $Q$ of the sets $U\cap Q$
with $U\in\mathcal U$, and intersect its members with the open set
$$
\{w:d(\kappa(w),b)>s/3,\ d(\kappa(w),p)>t/3\}.
$$
Together with $A$ and the finitely many $W_i$ these cover $B$ and refine $\mathcal U$. The family is
locally finite at points of $Q$. A point of $X$ has the neighbourhood $\{w:d(\kappa(w),b)<s/3\}$ and
$a$ has the neighbourhood $\{w:d(\kappa(w),p)<t/3\}$, and these meet only the finitely many sets $A$
and $W_i$. $\blacksquare$
