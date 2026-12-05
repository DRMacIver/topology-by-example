---
value: true
status: lean
lean: TopologyByExample.CompactParacompactProfiles.millerTwoLimit_paracompactSpace
lean_proof: TopologyByExample.CompactParacompactProfiles.millerTwoLimit_paracompactSpace required_pos_ch
---
## Proof

Let $\mathcal{U}$ be an open cover of $X = M^{\circ} \sqcup D$. We first isolate $D$ inside a collar whose closure lies in a finite union from $\mathcal{U}$, then refine $\mathcal{U}$ on the metrizable complement $M^{\circ}$.

*Shrinking a full collar.* We claim that for any $\varepsilon > 0$ and $0 < s \le 1$, the closure $\overline{C(D, \varepsilon / 2, s / 2)}$ in $X$ is contained in $C(D, \varepsilon, s)$. Every point of $D$ lies in $C(D, \varepsilon, s)$. Take $z \in M^{\circ} \cap \overline{C(D, \varepsilon / 2, s / 2)}$ and put $\delta = d(z, p_0) > 0$. Because the outer radii $\frac{d_0}{2j + 3}$ of the annuli $A_j$ tend to $0$, there exists $N \in \mathbb{N}$ such that $\frac{d_0}{2j + 3} < \delta / 2$ for all $j \ge N$. By the triangle inequality, every point $w \in B_M(z, \delta / 2) \cap M^{\circ}$ satisfies $d(w, p_0) > \delta / 2$ and therefore avoids $A_j$ for all $j \ge N$. Since $B_M(c_{\langle n, k \rangle}, \tfrac{s}{2} r_{\langle n, k \rangle}) \subseteq A_{\langle n, k \rangle}$, the open neighbourhood $B_M(z, \delta / 2) \cap M^{\circ}$ of $z$ meets $C(D, \varepsilon / 2, s / 2)$ inside the finite union over $j = \langle n, k \rangle < N$ of the sets $B_M(p_0, \varepsilon / 2) \cap B_M(c_j, \tfrac{s}{2} r_j)$. Hence $z$ belongs to the closure in $M$ of one of these sets, which gives $d(z, p_0) \le \varepsilon / 2 < \varepsilon$ and $d(z, c_j) \le \tfrac{s}{2} r_j < s r_j$. Thus $z \in C(D, \varepsilon, s)$.

*Covering $D$.* Because $D$ is [compact](../two-limit-sequence/index.md) and embedded in $X$, there is a finite subfamily $\mathcal{F} \subseteq \mathcal{U}$ whose union $W = \bigcup \mathcal{F}$ contains $D$. For each $x \in D$, openness of $W$ gives an open neighbourhood $V_x \subseteq D$ of $x$ together with $\varepsilon_x > 0$ and $0 < s_x \le 1$ such that $C(V_x, \varepsilon_x, s_x) \subseteq W$. By compactness of $D$, finitely many sets $V_{x_1}, \dots, V_{x_m}$ cover $D$. Put $\varepsilon = \min_i \varepsilon_{x_i} > 0$ and $s = \min_i s_{x_i} \in (0, 1]$. For every $n \in \mathbb{N}$, $d_n$ lies in some $V_{x_i}$, so $G_2 = C(D, \varepsilon, s) \subseteq W$. Set $G_1 = C(D, \varepsilon / 2, s / 2)$; by the claim above, $D \subseteq G_1 \subseteq \overline{G_1} \subseteq G_2 \subseteq W$.

*Refining on $M^{\circ}$.* The open sets $O_1 = M^{\circ} \setminus \overline{G_1}$ and $O_2 = M^{\circ} \cap G_2$ satisfy $O_1 \cup O_2 = M^{\circ}$, so
$$\mathcal{C} = \{O_2\} \cup \{U \cap O_1 : U \in \mathcal{U}\}$$
is an open cover of $M^{\circ}$. Because $M^{\circ}$ is metrizable and [metrizable spaces are paracompact](../../theorems/metrizable-implies-paracompact.md), $\mathcal{C}$ admits a locally finite open refinement $\mathcal{R}$ covering $M^{\circ}$. Let $\mathcal{R}' = \{R \in \mathcal{R} : R \subseteq O_1 \text{ and } \exists U \in \mathcal{U},\; R \subseteq U\}$. Every $R \in \mathcal{R}'$ is open in $M^{\circ}$, hence open in $X$.

*Combining the two parts.* Set
$$\mathcal{V} = \{U \cap G_2 : U \in \mathcal{F}\} \cup \mathcal{R}'.$$
Every member of $\mathcal{V}$ is open in $X$ and contained in a member of $\mathcal{U}$. If $x \in G_2$, then $x \in W = \bigcup \mathcal{F}$, so $x \in U \cap G_2$ for some $U \in \mathcal{F}$. If $x \notin G_2$, then $x \in M^{\circ} \setminus O_2$; any $R \in \mathcal{R}$ containing $x$ cannot lie in $O_2$ and must therefore lie in $U \cap O_1$ for some $U \in \mathcal{U}$, so $R \in \mathcal{R}'$. Thus $\mathcal{V}$ covers $X$. Finally, $\mathcal{V}$ is locally finite: $\{U \cap G_2 : U \in \mathcal{F}\}$ is finite, every $x \in D$ has the open neighbourhood $G_1$ disjoint from every $R \in \mathcal{R}'$ (as $R \subseteq M^{\circ} \setminus \overline{G_1}$), and every $z \in M^{\circ}$ has an open neighbourhood in $M^{\circ}$ (hence in $X$) meeting only finitely many members of $\mathcal{R}$. Therefore $X$ is paracompact. $\blacksquare$
