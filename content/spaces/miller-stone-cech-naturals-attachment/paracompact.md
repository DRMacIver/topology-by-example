---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals.paracompactSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals.paracompactSpace required_pos_ch
---
## Proof

Let $\mathcal{U}$ be an open cover of $X = M^{\circ} \sqcup D$. Because $D = \beta\mathbb{N}$ is [compact](../stone-cech-naturals/compact.md), finitely many members $U_1, \dots, U_m \in \mathcal{U}$ cover $D$; set $W = \bigcup_{i = 1}^m U_i$. Each $x \in D$ has an open neighbourhood $V_x \subseteq D$, a radius $\varepsilon_x > 0$, and a scale $s_x \in (0, 1]$ such that $C(V_x, \varepsilon_x, s_x) \subseteq W$. By compactness of $D$, finitely many sets $V_{x_1}, \dots, V_{x_k}$ cover $D$. Put $\varepsilon = \min_{1 \le j \le k} \varepsilon_{x_j} > 0$ and $s = \min_{1 \le j \le k} s_{x_j} \in (0, 1]$.

Set $G_1 = C(D, \varepsilon / 2, s / 2)$ and $G_2 = C(D, \varepsilon, s)$. Then $G_1$ and $G_2$ are open neighbourhoods of $D$ with $G_2 \subseteq W$. Moreover, $\overline{G_1} \subseteq G_2$: for any $z \in M^{\circ} \cap \overline{G_1}$, only finitely many annuli meet a sufficiently small ball $B_M(z, \delta)$, so $z$ lies in the closure of $B_M(p_0, \varepsilon / 2) \cap B_M(c_{\langle n, k \rangle}, (s / 2) r_{\langle n, k \rangle})$ for some $\langle n, k \rangle$, whence $d(z, p_0) < \varepsilon$ and $z \in B_M(c_{\langle n, k \rangle}, s r_{\langle n, k \rangle})$.

The subspace $M^{\circ}$ is metrizable and hence [paracompact](../../theorems/metrizable-implies-paracompact.md). Apply paracompactness of $M^{\circ}$ to the open cover $\{G_2 \cap M^{\circ}\} \cup \{U \cap (M^{\circ} \setminus \overline{G_1}) : U \in \mathcal{U}\}$ to obtain a locally finite open refinement $\mathcal{R}$ in $M^{\circ}$, and let $\mathcal{R}' = \{R \in \mathcal{R} : R \subseteq M^{\circ} \setminus \overline{G_1}\}$. Because $M^{\circ}$ is open in $X$, each member of $\mathcal{R}'$ is open in $X$, and $\mathcal{V} = \{U_1, \dots, U_m\} \cup \mathcal{R}'$ is an open refinement of $\mathcal{U}$ covering $X$ (points in $\overline{G_1} \subseteq G_2$ lie in $W = \bigcup_{i=1}^m U_i$, and points in $M^{\circ} \setminus \overline{G_1}$ are covered by $\mathcal{R}'$). Finally, $\mathcal{V}$ is locally finite: the open neighbourhood $G_1$ of $D$ misses every member of $\mathcal{R}'$, and every point of $M^{\circ}$ has an open neighbourhood in $M^{\circ}$ meeting only finitely many members of $\mathcal{R}$. Thus $X$ is paracompact. $\blacksquare$
