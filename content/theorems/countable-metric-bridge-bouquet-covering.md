---
name: Covering properties of countable metric bridge bouquets
kind: transfer
operator: countable-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.metacompact, result.metacompact]
  - [~result.metacompact, arg1.metacompact]
  - [~arg1.countably-metacompact, result.countably-metacompact]
  - [~result.countably-metacompact, arg1.countably-metacompact]
  - [~arg1.countably-paracompact, result.countably-paracompact]
  - [~result.countably-paracompact, arg1.countably-paracompact]
status: lean
lean: TopologyByExample.MetricBridge.final_covering_transfers
lean_proof: "TopologyByExample.MetricBridge.final_covering_transfers (A := ℕ) X"
---
## Statement

Let $X$ be a nonempty space. The [countable metric bridge bouquet](../operators/countable-metric-bridge-bouquet.md) over $X$ is [metacompact](../properties/metacompact.md), [countably metacompact](../properties/countably-metacompact.md) or [countably paracompact](../properties/countably-paracompact.md) if and only if $X$ has the same property.

## Proof

Let $Y$ be the model, the [countable metric bridge tree](../spaces/countable-metric-bridge-tree/index.md), let $P$ be its set of apexes and $p$ the apex that is replaced by the base. The space $Y$ is [metrizable](../spaces/countable-metric-bridge-tree/metrizable.md), and every subset of $P$ is closed. For $x\in X$ let $c_x$ be the map of $Y$ onto the copy with index $x$, so that $c_x(p)=x$ and $c_x(q)=q$ for $q\in P\setminus\{p\}$. A subset $S$ of the bouquet is open if and only if $S\cap X$ is open in $X$ and $c_x^{-1}(S)$ is open in $Y$ for all $x\in X$, and the same holds with "closed" in place of "open". In particular $X$ is a closed subspace.

The three properties pass to closed subspaces, so $X$ has them if the bouquet does. Conversely, let $X$ have one of them. Put $S=X\cup(P\setminus\{p\})$. This is a closed subspace of the bouquet, the topological sum of $X$ and a discrete space, so it has the same property. Since $Y$ is metrizable and $P$ is closed and discrete, there are open sets $D_q\ni q$ in $Y$, for $q\in P$, whose closures form a discrete family. Let $N$ be the union of $S$ and of all the sets $c_x(D_q)$ with $x\in X$ and $q\in P$. Define $r:N\to S$ by $r(c_x(y))=c_x(q)$ for $y\in D_q$. For an open $V\subseteq S$ the set $r^{-1}(V)$ meets $S$ in $V$, and its inverse image under $c_x$ is the union of the sets $D_q$ with $c_x(q)\in V$. So $N$ is open, and $r$ is a continuous retraction onto $S$.

Let $\mathcal U$ be an open cover of the bouquet, countable in the last two cases.

*Metacompact and countably metacompact.* There is a point-finite open cover $\mathcal V$ of $S$ whose members $V$ are contained in members $U_V$ of $\mathcal U$. The sets $U_V\cap r^{-1}(V)$ are open and cover $S$, and each point lies in only finitely many of them. The complement of $S$ is open. It is the topological sum of the sets $c_x(Y\setminus P)$, so it is metrizable, and the traces of the members of $\mathcal U$ on it have a point-finite open refinement. The two families together form a point-finite open refinement of $\mathcal U$.

*Countably paracompact.* Now let $\mathcal V$ be locally finite. Choose open sets $E_q\ni q$ in $Y$ with $\overline{E_q}\subseteq D_q$, and let $N'\subseteq N$ be formed from the sets $E_q$ in the way in which $N$ is formed from the sets $D_q$. The sets $G_V=U_V\cap N'\cap r^{-1}(V)$ are open and cover $S$. They form a locally finite family. At a point of $N$ this follows from the continuity of $r$. A point outside $N$ has the form $c_x(y)$, where $y$ lies outside $P$ and outside the union of the sets $\overline{E_q}$, which is closed. So it has a neighbourhood in the copy with index $x$ that misses $N'$.

For each $x$ the set $c_x^{-1}(\bigcup_VG_V)$ is an open neighbourhood of $P$ in $Y$. As $Y$ is normal, there is an open $H_x\supseteq P$ whose closure is contained in it. As $Y$ is paracompact, there is a locally finite open cover $\mathcal R_x$ of $Y$ that refines the cover by the sets $c_x^{-1}(U)$ with $U\in\mathcal U$. The sets $c_x(R\setminus\overline{H_x})$ with $x\in X$ and $R\in\mathcal R_x$ are open in the bouquet. They form a locally finite family, since the union of the sets $c_x(H_x)$ is an open set that contains $S$ and misses all of them. A point $c_x(y)$ outside $\bigcup_VG_V$ has $y\notin\overline{H_x}$, so it lies in one of these sets. Together with the sets $G_V$ they form a locally finite open refinement of $\mathcal U$. $\blacksquare$
