---
name: Closed subspaces of paracompact spaces are paracompact
kind: general
status: lean
lean: Topology.IsClosedEmbedding.paracompactSpace
concerns:
  properties: [paracompact]
---
## Statement

Let $e : X \to Y$ be a homeomorphism of $X$ onto a closed subset of $Y$. If $Y$ is
[paracompact](../properties/paracompact.md), then so is $X$.

## Proof

Identify $X$ with the closed subspace $C = e(X)$ of $Y$. Let $\mathcal{U}$ be an open cover of $C$; each
member is $U' \cap C$ for an open set $U'$ of $Y$, and we choose one such $U'$ for each member. The sets
$U'$ together with the open set $Y \setminus C$ cover $Y$, so they have a locally finite open
refinement $\mathcal{V}$ covering $Y$. The traces $V \cap C$, $V \in \mathcal{V}$, are open in $C$ and
cover $C$. Each $V$ meeting $C$ is not contained in $Y \setminus C$, so it lies in some $U'$, and
$V \cap C \subseteq U' \cap C$. A point of $C$ has a neighbourhood in $Y$ meeting only finitely many
members of $\mathcal{V}$, and its trace on $C$ meets only finitely many of the traces. So the traces
of the members of $\mathcal{V}$ that meet $C$ form a locally finite open refinement of $\mathcal{U}$
covering $C$. $\blacksquare$
