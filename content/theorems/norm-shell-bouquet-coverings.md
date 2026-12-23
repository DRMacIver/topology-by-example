---
name: Covering properties and sequences in norm-shell bouquets
kind: transfer
operator: norm-shell-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.metacompact, result.metacompact]
  - [~result.metacompact, arg1.metacompact]
  - [~arg1.countably-metacompact, result.countably-metacompact]
  - [~result.countably-metacompact, arg1.countably-metacompact]
  - [~result.countably-paracompact, arg1.countably-paracompact]
  - [~arg1.sequentially-discrete, result.sequentially-discrete]
  - [~result.sequentially-discrete, arg1.sequentially-discrete]
  - [result.contains-beta-nat]
status: lean
lean: TopologyByExample.ShellBouquet.meagre_coverings
lean_proof: "TopologyByExample.ShellBouquet.meagre_coverings X"
---
## Statement

Let $X$ be a nonempty space. The [norm-shell bouquet](../operators/norm-shell-bouquet.md) over $X$ is [metacompact](../properties/metacompact.md), [countably metacompact](../properties/countably-metacompact.md) or [sequentially discrete](../properties/sequentially-discrete.md) if and only if $X$ has the same property. If it is [countably paracompact](../properties/countably-paracompact.md), then so is $X$. The bouquet [contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

The model $Y$ of the bouquet is the [norm-shell dispersion extension of the sequence-split Erdős space](../spaces/erdos-split-dispersion-meagre/index.md). It is [Hausdorff](../spaces/erdos-split-dispersion-meagre/t2.md), [regular](../spaces/erdos-split-dispersion-meagre/regular.md) and [Lindelöf](../spaces/erdos-split-dispersion-meagre/lindelof.md), so it is paracompact. It is [connected](../spaces/erdos-split-dispersion-meagre/has-dispersion-point.md) and has more than one point, and every subset of $P$ is closed. It is also [sequentially discrete](../spaces/erdos-split-dispersion-meagre/sequentially-discrete.md) and contains a [copy of $\beta\mathbb N$](../spaces/erdos-split-dispersion-meagre/contains-beta-nat.md). For $x\in X$ let $c_x$ be the map of $Y$ onto the copy with index $x$, and let $\pi$ be the projection of the bouquet onto $Y$. Both are continuous, and $\pi\circ c_x$ is the identity. So each $c_x$ is an embedding, and the bouquet contains a copy of $\beta\mathbb N$.

The space $X$ is a closed subspace of the bouquet, and the three covering properties pass to closed subspaces. Sequential discreteness passes to subspaces. It remains to prove the three converses.

*Metacompact spaces.* Let $X$ be metacompact, and let $\mathcal U$ be an open cover of the bouquet. For open sets $U\ni p$ in $Y$ with $U\cap P=\{p\}$ and $V\subseteq X$ let $C(U,V)$ be the set of all $c_x(y)$ with $x\in V$ and $y\in U$. Since $Y$ is paracompact and Hausdorff and every subset of $P$ is closed, there are open sets $E_q\ni q$ in $Y$, for $q\in P$, whose closures form a discrete family. For each $x\in X$ there are such sets $U_x\subseteq E_p$ and $V_x\ni x$ for which $C(U_x,V_x)$ is contained in a member of $\mathcal U$. Let $\mathcal W$ be a point-finite open cover of $X$ that refines the cover by the sets $V_x$. For $W\in\mathcal W$ choose $x$ with $W\subseteq V_x$ and put $O_W=U_x$. The [construction for the sharp countable metric bridge bouquet](sharp-countable-metric-bridge-bouquet-covering.md) now extends the sets $C(O_W,W)$ to a point-finite open refinement of $\mathcal U$. From this point on it uses only that the model is paracompact and Hausdorff and that all subsets of $P$ are closed.

*Countably metacompact spaces.* Let $X$ be countably metacompact, and let $\mathcal U$ be a countable open cover of the bouquet. Point-finite refinements can be indexed by $\mathcal U$ itself: unite the members that are assigned to the same $U\in\mathcal U$. So there are open sets $V_U\subseteq U\cap X$ that form a point-finite cover of $X$. Since $Y$ is paracompact, for each $x\in X$ there are open sets $W_{x,U}\subseteq c_x^{-1}(U)$ that form a point-finite cover of $Y$. The space $Y$ is paracompact and Hausdorff, and every subset of $P$ is closed, so there are pairwise disjoint open sets $E_q\ni q$ for $q\in P$. The following sets are open, and each lies in a member of $\mathcal U$.

- For $U\in\mathcal U$ take $C(E_p,V_U)\cap U$. These sets cover $X$.
- For $q\in P\setminus\{p\}$ choose $U_q\in\mathcal U$ with $q\in U_q$, and take $\pi^{-1}(E_q)\cap U_q$.
- For $U\in\mathcal U$ take the union over all $x\in X$ of the sets $\{x\}\times(W_{x,U}\setminus P)$. These sets cover the rest.

A point $c_x(y)$ lies in $C(E_p,V_U)$ only if $x\in V_U$, it lies in $\pi^{-1}(E_q)$ for at most one $q$, and for $y\notin P$ it lies in the last set for $U$ only if $y\in W_{x,U}$. A point $q\in P\setminus\{p\}$ lies in at most one of the sets. So the cover is point-finite.

*Sequentially discrete spaces.* Let $X$ be sequentially discrete, and let $z_n\to z$ in the bouquet. Then $\pi(z_n)\to\pi(z)$ in $Y$, so $\pi(z_n)=\pi(z)$ for all large $n$. If $z\in P\setminus\{p\}$, then $z$ is the only point with its image, and $z_n=z$ for these $n$. If $z=c_x(y)$ with $y\notin P$, then for large $n$ the point $z_n$ lies in the open part of the copy with index $x$, and again $z_n=z$. If $z\in X$, then $z_n\in X$ for all large $n$, and $z_n=z$ for large $n$ because $X$ is sequentially discrete. $\blacksquare$
