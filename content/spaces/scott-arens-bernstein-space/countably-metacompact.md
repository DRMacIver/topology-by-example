---
value: true
status: lean
lean: TopologyByExample.ScottArensBernsteinSpace.countablyMetacompactSpace
---
## Proof

Because [Scott’s modified Arens square](../scott-arens-square/index.md) is
[countable](../scott-arens-square/countable.md) and T₁ (being
[Urysohn](../scott-arens-square/urysohn.md)), it is metacompact (by the theorem that
[countable T₁ spaces are metacompact](../../theorems/countable-t1-implies-metacompact.md)), and
hence countably metacompact (since
[metacompact spaces are countably metacompact](../../theorems/metacompact-implies-countably-metacompact.md)).

Let $\mathcal{U}$ be a countable open cover of $B(X)$. Then $\{v^{-1}(U) : U \in \mathcal{U}\}$ is
a countable open cover of $X$, so it has a point-finite open refinement $\mathcal{W}$ in $X$. For
each $W \in \mathcal{W}$, choose $U_W \in \mathcal{U}$ with $W \subseteq v^{-1}(U_W)$. Using
condition (4) of openness for $U_W$, choose for each $x \in W$ an open neighbourhood
$N_{W,x} \subseteq W$ of $x$ whose internal edges all lie in $U_W$; using condition (3), choose for
each $a \in W$ and $b \in X \setminus \{a\}$ a radius $\varepsilon_W(a, b) > 0$ such that
$e(a, b; s) \in U_W$ whenever $d(s, p_0) < \varepsilon_W(a, b)$ and $e(b, a; s) \in U_W$ whenever
$d(s, p_1) < \varepsilon_W(a, b)$. Define $G_W \subseteq B(X)$ to consist of all vertices $v(x)$
($x \in W$) and all edge points $e(a, b; s)$ such that either $a, b \in N_{W,x}$ for some
$x \in W$, or $a \in W$ and $d(s, p_0) < \varepsilon_W(a, b)$, or $b \in W$ and
$d(s, p_1) < \varepsilon_W(b, a)$. Each $G_W$ is open in $B(X)$ with $G_W \subseteq U_W$,
$v^{-1}(G_W) = W$, and every $e(a, b; s) \in G_W$ has $a \in W$ or $b \in W$.

For each edge $\alpha = (a, b) \in E(X)$, the subspace $A^\circ$ is metrizable, hence paracompact
and therefore metacompact. The open cover $\{e(\alpha; \cdot)^{-1}(U) : U \in \mathcal{U}\}$ of
$A^\circ$ thus admits a point-finite open refinement $\mathcal{V}_\alpha$ in $A^\circ$. Set
$$
\mathcal{V} = \{G_W : W \in \mathcal{W}\} \cup \bigcup_{\alpha \in E(X)} \{e(\alpha; V) : V \in \mathcal{V}_\alpha\}.
$$
Every member of $\mathcal{V}$ is open in $B(X)$ and contained in some member of $\mathcal{U}$, and
$\mathcal{V}$ covers $B(X)$ (vertices via $\{G_W\}$, edge points via $\mathcal{V}_\alpha$). To
check point-finiteness: a vertex $v(x)$ belongs to no set $e(\alpha; V)$ and belongs to $G_W$ only
when $x \in W$, which holds for finitely many $W \in \mathcal{W}$; an edge point $e(a, b; s)$
belongs to $G_W$ only when $a \in W$ or $b \in W$ (finitely many $W \in \mathcal{W}$), and belongs
to $e(\alpha; V)$ only for $\alpha = (a, b)$ with $s \in V$ (finitely many
$V \in \mathcal{V}_{(a,b)}$). Thus $\mathcal{V}$ is a point-finite open refinement of
$\mathcal{U}$, so $B(X)$ is countably metacompact. $\blacksquare$
