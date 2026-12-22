---
name: Covering properties of sharp countable metric bridge bouquets
kind: transfer
operator: sharp-countable-metric-bridge-bouquet
clauses:
  - [~arg1.metacompact, result.metacompact]
  - [~result.metacompact, arg1.metacompact]
  - [~arg1.countably-metacompact, result.countably-metacompact]
  - [~result.countably-metacompact, arg1.countably-metacompact]
  - [~arg1.countably-paracompact, result.countably-paracompact]
  - [~result.countably-paracompact, arg1.countably-paracompact]
status: lean
lean: TopologyByExample.MetricBridge.plain_metacompactSpace_iff
lean_proof: "⟨(TopologyByExample.MetricBridge.plain_metacompactSpace_iff (A := ℕ) false X).mpr, (TopologyByExample.MetricBridge.plain_metacompactSpace_iff (A := ℕ) false X).mp, (TopologyByExample.MetricBridge.plain_countablyMetacompactSpace_iff (A := ℕ) false X).mpr, (TopologyByExample.MetricBridge.plain_countablyMetacompactSpace_iff (A := ℕ) false X).mp, (TopologyByExample.MetricBridge.plain_countablyParacompactSpace_iff (A := ℕ) false X).mpr, (TopologyByExample.MetricBridge.plain_countablyParacompactSpace_iff (A := ℕ) false X).mp⟩"
---
## Statement

The [sharp countable metric bridge bouquet](../operators/sharp-countable-metric-bridge-bouquet.md) over a space $X$ is
[metacompact](../properties/metacompact.md),
[countably metacompact](../properties/countably-metacompact.md) or
[countably paracompact](../properties/countably-paracompact.md) if and only if $X$ has the same property.

## Proof

The model is metrizable, and its apexes form a closed discrete set $P$. We use only that the model is paracompact,
Hausdorff and first countable. There are open sets $E_p\ni p$, for $p\in P$, whose closures form a discrete family. Write $(x,y)$ for the point $y$ of the copy with
index $x$. For $V\subseteq X$ and a set $U\ni p_0$ in the model that contains no other apex, let the *collar*
$C(U,V)$ consist of the points $(x,y)$ with $x\in V$ and $y\in U$. In particular it contains the points
$(x,p_0)=x$ of $V$.

*If the base has one of the three covering properties, so does the bouquet.* Let $\mathcal U$ be an open cover of the
bouquet, countable in the last two cases. Let $(N_n)$ be a countable decreasing base of open neighbourhoods of $p_0$ in the
model, with $N_0\subseteq E_{p_0}$. For $G\in\mathcal U$ and $n\in\mathbb N$ let $V_{G,n}$ be the union of all open
$V\subseteq X$ with $C(N_n,V)\subseteq G$. Then $V_{G,n}$ is open and $C(N_n,V_{G,n})\subseteq G$. By the
description of the neighbourhoods of the points of $X$, the sets $V_{G,n}$ cover $X$, and there are countably many of
them if $\mathcal U$ is countable. So they have an open refinement $\mathcal W$ covering $X$ that is point-finite, and
locally finite if $X$ is countably paracompact. For $W\in\mathcal W$ choose $G$ and $n$ with $W\subseteq V_{G,n}$, put
$O_W=N_n$, and choose an open $O'_W\ni p_0$ with $\overline{O'_W}\subseteq O_W$. The refinement of $\mathcal U$ consists of
three families.

1. The collars $C(O_W,W)$ for $W\in\mathcal W$.
2. For each apex $q\neq p_0$, an open neighbourhood $H_q$ of $q$ contained in a member of $\mathcal U$ and in the set of
   points whose model coordinate lies in $E_q$. Choose also an open $H'_q\ni q$ with $\overline{H'_q}\subseteq H_q$.
   The family $(H_q)$ is locally finite, since the projection onto the model is continuous and the sets $E_q$ form a
   discrete family. So the closure of $H'=\bigcup_qH'_q$ is contained in $\bigcup_qH_q$.
3. For $x\in X$ let $K_x$ be the union of the sets $\overline{O'_W}$ with $x\in W$ and of the set of all $y$ with
   $(x,y)\in\overline{H'}$. The first union is finite, so $K_x$ is closed in the model, and it contains $P$. The model is
   paracompact, so the traces of the members of $\mathcal U$ on the copy with index $x$ have a locally finite open
   refinement. Remove $K_x$ from its members. The results are open in the bouquet.

These sets are open, and each lies in a member of $\mathcal U$. They cover the bouquet, because a point $(x,y)$ with
$y\in K_x$ belongs to a member of the first or the second family.

The third family is locally finite. Near a point of one of the copies outside $P$ this holds by construction. A point
$x\in X$ belongs to some $W\in\mathcal W$, and the neighbourhood $C(O'_W,W)$ of $x$ misses the third family. The
neighbourhood $H'_q$ of $q$ also misses it.

Consider the first family. A point $(x,y)$ belongs to $C(O_W,W)$ only if $x\in W$, and no apex $q\neq p_0$ belongs to a
collar. So the family is point-finite. If $\mathcal W$ is locally finite, let $V$ be an open neighbourhood of $x$ meeting
only finitely many members of $\mathcal W$. Then the neighbourhood $C(E_{p_0},V)$ of $x$ meets only finitely many collars
$C(O_W,W)$. The same is true of the copy with index $x$ without its apexes. A neighbourhood of $q$ all of whose points
have their model coordinate in $E_q$ meets none, since $O_W\subseteq E_{p_0}$. So the first family is locally finite.

*If the bouquet has one of the three covering properties, so does the base.* The space $X$ is a closed subspace of the
bouquet, and the three properties pass to closed subspaces. $\blacksquare$
