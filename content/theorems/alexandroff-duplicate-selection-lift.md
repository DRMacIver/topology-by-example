---
name: Selection principles pass from a space to its Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [result.menger, ~arg1.menger]
  - [result.rothberger, ~arg1.rothberger]
  - [result.omega-menger, ~arg1.omega-menger]
  - [result.omega-rothberger, ~arg1.omega-rothberger]
  - [result.omega-choose-groupable, ~arg1.omega-choose-groupable]
  - [~result.omega-choose-groupable, arg1.omega-choose-groupable]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.wins_omega_lift
lean_proof: >-
  ⟨TopologyByExample.AlexandroffDuplicate.wins_point_lift,
  TopologyByExample.AlexandroffDuplicate.wins_point_lift,
  TopologyByExample.AlexandroffDuplicate.wins_omega_lift,
  TopologyByExample.AlexandroffDuplicate.wins_omega_lift,
  TopologyByExample.AlexandroffDuplicate.omegaChooseGroupable_lift,
  TopologyByExample.AlexandroffDuplicate.omegaChooseGroupable_reflect⟩
---
## Statement

If $X$ is [Menger](../properties/menger.md), [Rothberger](../properties/rothberger.md),
[ω-Menger](../properties/omega-menger.md) or [ω-Rothberger](../properties/omega-rothberger.md), then so is its
[Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$. The duplicate has
[groupable ω-subcovers](../properties/omega-choose-groupable.md) if and only if $X$ has them.

## Proof

Let $p\colon D(X)\to X$ be the projection and write $o(x)$ for the isolated point over $x$. If an open set
$V\subseteq D(X)$ contains the inner points over a finite set $G\subseteq X$, then there are an open set $W\supseteq G$
and a finite set $F\subseteq X$ with $p^{-1}(W)\setminus o[F]\subseteq V$. This follows from the case of a single point by
taking finite unions. In this situation we say that $V$ *captures* $W$ *up to* $F$, and similarly for countable sets $F$.

*Covers of points.* Let $(\mathcal U_n)$ be a sequence of open covers of $D(X)$. The open sets captured up to a finite
set by some member of $\mathcal U_{2l}$ form an open cover $\mathcal W_l$ of $X$. Select from the covers $\mathcal W_l$
finitely many sets, or one set, so that the selected sets cover $X$. For each selected $W\in\mathcal W_l$ take a member of
$\mathcal U_{2l}$ capturing $W$ up to a finite set. These members cover all points of $D(X)$ except for countably many
isolated points. One member of each $\mathcal U_{2l+1}$ suffices to cover these.

*Closing off.* For ω-covers suppose that a countable set $Q(E)\subseteq X$ has been assigned to each finite
$E\subseteq X$. Let $Z_0=\varnothing$, and let $Z_{n+1}$ be the union of $Z_n$ and all $Q(E)$ with $E\subseteq Z_n$. Then
$Z=\bigcup_nZ_n$ is countable, and $Q(E)\subseteq Z$ for every finite $E\subseteq Z$. We use this as follows. Let
$S\subseteq D(X)$ be finite, and put $E=p[S]\cap Z$. If an open set $V$ contains $p^{-1}(E)$ and
$p^{-1}(p[S])\setminus o[Q(E)]$, then $S\subseteq V$. Indeed, a point of $S$ over $Z$ belongs to $p^{-1}(E)$, and a point
of $S$ over $X\setminus Z$ is not in $o[Q(E)]$.

*Covers of finite sets.* Let $E\subseteq X$ be finite and let $(\mathcal V_l)$ be a sequence of ω-covers of $D(X)$. We
select finitely many members, or one member, of each $\mathcal V_l$ and find a countable set $Q$ such that for every finite
$S\subseteq X$ some selected $V$ contains $p^{-1}(E)$ and $p^{-1}(S)\setminus o[Q]$. If some
$V\in\mathcal V_l$ contains $p^{-1}(E)$ and all of $D(X)$ except for finitely many points $o(x)$, select it, select
arbitrary members of the other covers, and let $Q$ consist of these $x$. Otherwise let $\mathcal W_l$ consist of the open sets captured up to a finite set by some
$V\in\mathcal V_l$ with $p^{-1}(E)\subseteq V$. By assumption $X\notin\mathcal W_l$. If $G\subseteq X$ is finite, then
some $V\in\mathcal V_l$ contains $p^{-1}(G\cup E)$, so $G$ is contained in a member of $\mathcal W_l$. Hence
$\mathcal W_l$ is an ω-cover of $X$. The selection principle for $X$ gives sets $W$ such that each finite subset of $X$ is
contained in one of them. Take members of the $\mathcal V_l$ capturing them, and let $Q$ be the union of the finite
exceptional sets.

Now let $(\mathcal U_n)$ be a sequence of ω-covers of $D(X)$, and split it into infinitely many subsequences. For each
finite $E\subseteq X$ apply the previous paragraph to each subsequence, and let $Q(E)$ be the union of the countable sets
obtained. Take $Z$ as above and enumerate the finite subsets of $Z$ as $E_0,E_1,\dots$, possibly with repetitions. From the
$m$th subsequence make the selection belonging to $E_m$. By the closing-off argument every finite subset of $D(X)$ is
contained in a selected set.

*Groupable subcovers.* Suppose that $X$ has groupable ω-subcovers, and let $\mathcal U$ be an ω-cover of $D(X)$. For each
finite $E\subseteq X$ we find a countable set $Q$ and pairwise disjoint finite sets
$\mathcal C_0,\mathcal C_1,\ldots\subseteq\mathcal U$ such that for each finite $S\subseteq X$ all but finitely many
$\mathcal C_k$ have a member containing $p^{-1}(E)$ and $p^{-1}(S)\setminus o[Q]$.

Let $\mathcal B$ be the set of all $V\in\mathcal U$ that contain $p^{-1}(E)$ and all of $D(X)$ except for countably many
points $o(x)$. If $\mathcal B$ is infinite, let the $\mathcal C_k$ consist of one member of $\mathcal B$ each, all
different. If $\mathcal B$ is finite, then $\mathcal U\setminus\mathcal B$ is still an ω-cover, since for each
$V\in\mathcal B$ a finite set may be enlarged by a point outside $V$. As before, the sets captured up to a finite set by
some $V\in\mathcal U\setminus\mathcal B$ with $p^{-1}(E)\subseteq V$ form an ω-cover of $X$. It has a groupable
ω-subcover, which is countable. For each member $W$ of this subcover choose a $V$ capturing it, and let $Q$ be the union
of the finite exceptional sets. For each chosen $V$ let $T_V$ be the union of all $W$ for which $V$ was chosen. Then $V$ captures $T_V$
up to $Q$, so $T_V\ne X$. The sets $T_V$ therefore form an ω-cover of $X$, which has a groupable ω-subcover. Choose for
each member $T$ of the latter one $V$ with $T_V=T$. Different sets $T$ give different $V$, so the blocks of the
subcover give the required $\mathcal C_k$.

Write $\mathcal C_k(E)$ and $Q(E)$ for these sets, take $Z$ as above, and enumerate the finite subsets of $Z$ as
$E_0,E_1,\dots$. Define $\mathcal D_0,\mathcal D_1,\dots$ recursively. For each $i\le n$ choose $k\ge n$ such that
$\mathcal C_k(E_i)$ is nonempty and disjoint from the finite set $\mathcal D_0\cup\dots\cup\mathcal D_{n-1}$. Let
$\mathcal D_n$ be the union of these $n+1$ sets. The $\mathcal D_n$ are finite, nonempty and pairwise disjoint. Let
$S\subseteq D(X)$ be finite, and let $p[S]\cap Z=E_m$. For all sufficiently large $n\ge m$ the set $\mathcal D_n$ has a
member containing $p^{-1}(E_m)$ and $p^{-1}(p[S])\setminus o[Q(E_m)]$, and hence containing $S$. So
$\bigcup_n\mathcal D_n$ is a groupable ω-cover.

*From the duplicate to the space.* The projection is a continuous surjection. If $\mathcal U$ is an ω-cover of $X$, then
the sets $p^{-1}(U)$ form an ω-cover of $D(X)$. The blocks of a groupable subcover of it give blocks of a groupable
subcover of $\mathcal U$. $\blacksquare$
