---
value: true
status: lean
lean: TopologyByExample.KhalimskyBaireTree.instStronglyParacompactSpace
---
Let $\mathcal{U}$ be an open cover of $T_B$. Set $S = \{s \in \mathbb{T} : N_s \subseteq U \text{ for some } U \in \mathcal{U}\}$, and let $C$ be the set of prefix-minimal elements of $S$. Every $s \in S$ has a prefix in $C$ (take the shortest prefix of $s$ in $S$), and the elements of $C$ are pairwise prefix-incomparable. Let $E$ be the set of edges of $G$ lying in no $\mathrm{cone}(s)$ with $s \in C$, and set
$$\mathcal{V} = \{N_s : s \in C\} \cup \{M(e) : e \in E\}.$$

Every member of $\mathcal{V}$ is open and refines $\mathcal{U}$ (each $N_s$ with $s \in C \subseteq S$ lies in some $U \in \mathcal{U}$, and each $M(e)$ lies in any $U \in \mathcal{U}$ containing $e$).

*$\mathcal{V}$ covers $T_B$.* Any branch $x \in B$ lies in some $U \in \mathcal{U}$, hence in $N_{x \restriction n} \subseteq U$ for some $n$; choosing a prefix $s \in C$ of $x \restriction n$ gives $x \in N_{x \restriction n} \subseteq N_s$. Any edge $e$ either belongs to $\mathrm{cone}(s) \subseteq N_s$ for some $s \in C$, or belongs to $E$ and hence to $M(e)$. Any vertex $v$ either belongs to $\mathrm{cone}(s) \subseteq N_s$ for some $s \in C$, or lies outside all cones of $C$; in the latter case, if $v = t$ then the stem edge $t$–$c_{t, 0}$ belongs to $E$ and $v$ lies in its minimal neighbourhood, while if $v = c_{t, k}$ then the step edge $c_{t, k}$–$c_{t, k + 1}$ belongs to $E$ and $v$ lies in its minimal neighbourhood.

*$\mathcal{V}$ is star-finite.* If $s, s' \in C$ are distinct, they are prefix-incomparable, so $N_s \cap N_{s'} = \emptyset$. If $e \in E$ and $s \in C$ satisfy $M(e) \cap N_s \ne \emptyset$, then neither $e$ nor its parent-side endpoint lies in $\mathrm{cone}(s)$ (as both have the same $\mathbb{T}$-index, which does not extend $s$), so its child-side endpoint lies in $\mathrm{cone}(s)$; this occurs only when $e$ is the child edge joining $c_{t, k}$ to $t^\frown k$ and $s = t^\frown k$. Thus each $N_s$ ($s \in C$) meets only itself among the $N_{s'}$ and at most one $M(e)$ (for $s \ne \emptyset$, the unique parent edge of $s$; none for $s = \emptyset$). Likewise, each $M(e)$ ($e \in E$) meets at most one $N_s$ (when $e$ is the child edge into $s \in C$) and only those $M(e')$ where $e' = e$ or $e'$ shares an endpoint with $e$, of which there are finitely many since every vertex of $G$ has degree at most $3$. $\blacksquare$
