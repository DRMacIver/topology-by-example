---
name: Countable subcovers for k-covers and ω-covers of chain extensions
kind: transfer
operator: chain-extension
clauses:
  - [~result.k-lindelof, arg1.k-lindelof]
  - [~arg1.k-lindelof, result.k-lindelof]
  - [~result.omega-choose-groupable, arg1.omega-choose-groupable]
  - [~arg1.omega-choose-groupable, result.omega-choose-groupable]
status: lean
lean: TopologyByExample.ChainExtension.omegaChooseGroupable_iff
lean_proof: >-
  ⟨TopologyByExample.ChainExtension.kLindelof_iff.mp,
  TopologyByExample.ChainExtension.kLindelof_iff.mpr,
  TopologyByExample.ChainExtension.omegaChooseGroupable_iff.mp,
  TopologyByExample.ChainExtension.omegaChooseGroupable_iff.mpr⟩
---
## Statement

The [chain extension](../operators/chain-extension.md) $C(X)$ of $X$ is
[$k$-Lindelöf](../properties/k-lindelof.md) if and only if $X$ is. Every
$\omega$-cover of $C(X)$ has a
[groupable $\omega$-subcover](../properties/omega-choose-groupable.md) if and only if the same holds for $X$.

## Proof

If $X$ is empty or is not separable, then $C(X)=X$ and there is nothing to
prove. Suppose that $X$ is nonempty and separable, and let $r$ be the collapse. An open set
containing $r(z)$ contains $z$. Hence for $K\subseteq C(X)$ and $U$ open in $C(X)$,
$$
r(K)\subseteq U\cap X\quad\text{implies}\quad K\subseteq U.
$$
With $K=C(X)$ this shows that $U\cap X\ne X$ if $U\ne C(X)$. Moreover $r(K)$ is
finite or compact if $K$ is.

*From $C(X)$ to $X$.* Let $\mathcal U$ be a $k$-cover or an $\omega$-cover of $X$. The sets
$r^{-1}(U)$ for $U\in\mathcal U$ form a cover of $C(X)$ of the same kind, because $K\subseteq r^{-1}(U)$ exactly
when $r(K)\subseteq U$. Take a subcover as provided by the hypothesis on $C(X)$ and
intersect its members with $X$. Since $r^{-1}(U)\cap X=U$, this gives a subfamily of
$\mathcal U$. A compact or finite subset of $X$ contained in $r^{-1}(U)$ is contained in
$U$. So the subfamily is a cover of the same kind.

*From $X$ to $C(X)$.* Let $\mathcal U$ be a $k$-cover or an $\omega$-cover of $C(X)$. The traces
$U\cap X$ form a cover of $X$ of the same kind. Take a subcover $\mathcal V$ as provided by the
hypothesis on $X$ and choose for each $V\in\mathcal V$ some $U_V\in\mathcal U$ with trace $V$. If
$K\subseteq C(X)$ is compact or finite, some $V\in\mathcal V$ contains $r(K)$, and
then $K\subseteq U_V$.

*Groupings.* Both correspondences are injective on the chosen subcover. They therefore
carry a partition into nonempty finite groups to another such partition. For finite $F\subseteq X$ use $F$
itself as a subset of $C(X)$, and for finite $F\subseteq C(X)$ use $r(F)$. All but finitely many
groups have a member containing the new set, and the corresponding member contains $F$. $\blacksquare$
