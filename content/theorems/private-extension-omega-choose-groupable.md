---
name: Groupable ω-subcovers in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: omega-choose-groupable
status: lean
lean: TopologyByExample.PrivateExtension.omegaChooseGroupable_iff
---
## Statement

The [private extension](../operators/private-extension.md) $P(X)$ has [groupable ω-subcovers](../properties/omega-choose-groupable.md) if and only if $X$ does.

## Proof

The property [passes to continuous images](omega-choose-groupable-continuous-images.md), and the projection $\pi:P(X)\to X$ is continuous and onto.

Suppose $X$ has the property, and let $\mathcal U$ be an open ω-cover of $P(X)$. The sets $U\cap X$ with
$U\in\mathcal U$ form an ω-cover of $X$, because $X\subseteq U$ would give $U=P(X)$. Choose an ω-subcover $\mathcal V$ of it
that splits into disjoint finite nonempty blocks $\mathcal B_n$ such that every finite subset of $X$ lies in a member of
$\mathcal B_n$ for all large $n$. Assign to each $V\in\mathcal V$ a member $\rho(V)$ of $\mathcal U$ with $\rho(V)\cap X=V$.
The map $\rho$ is injective, so the images of the blocks are disjoint, finite and nonempty. Let $F\subseteq P(X)$ be
finite. For all large $n$ some $V\in\mathcal B_n$ contains $\pi(F)$, and then
$F\subseteq\pi^{-1}(\rho(V)\cap X)\subseteq\rho(V)$. The union of the image blocks is the required subcover.
$\blacksquare$
