---
name: Closed subspaces of countably metacompact spaces are countably metacompact
kind: general
status: lean
lean: Topology.IsClosedEmbedding.countablyMetacompactSpace
concerns:
  properties: [countably-metacompact]
---
## Statement

Let $X,Y$ be topological spaces and let $e:X\to Y$ be a closed embedding,
that is, an embedding with closed image. If $Y$ is
[countably metacompact](../properties/countably-metacompact.md), then so is $X$.

## Proof

Let $\mathcal U$ be a countable open cover of $X$. For each $U\in\mathcal U$,
choose an open set $W_U\subseteq Y$ with $e^{-1}(W_U)=U$. Then
$$
\{Y\setminus e(X)\}\cup\{W_U:U\in\mathcal U\}
$$
is a countable open cover of $Y$. Let $\mathcal V$ be a point-finite open
refinement covering $Y$.

The nonempty sets $e^{-1}(V)$, for $V\in\mathcal V$, form an open cover
of $X$. A refinement member contained in $Y\setminus e(X)$ has empty
preimage; every remaining member is contained in some $W_U$, so its
preimage lies in $U$. Finally, a point $x\in X$ belongs to only finitely
many of these preimages, because $e(x)$ belongs to only finitely many
members of $\mathcal V$. Thus they form a point-finite open refinement
of $\mathcal U$. $\blacksquare$
