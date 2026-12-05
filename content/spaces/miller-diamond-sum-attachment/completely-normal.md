---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerDiamondSum.completelyNormalSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerDiamondSum.completelyNormalSpace required_pos_diamond
---
## Proof

Because $Y$ is perfectly normal (hence completely normal), locally compact, and Hausdorff, its one-point compactification $K = Y \cup \{\infty\}$ is completely normal by [the one-point compactification of a completely normal, Hausdorff, weakly locally compact space is completely normal](../../theorems/one-point-compactification-completely-normal.md). The disjoint sum $D = K \sqcup Y$ of two completely normal spaces is completely normal.

Now let $A, B \subseteq X = M^{\circ} \sqcup D$ be separated in $X$. Because $D$ is embedded in $X$, the traces $A \cap D$ and $B \cap D$ are separated in $D$, so there exist disjoint open sets $U_0, V_0 \subseteq D$ with $A \cap D \subseteq U_0$ and $B \cap D \subseteq V_0$. For each $x \in A \cap D$, choose an open neighbourhood $U_x \subseteq U_0$, $\varepsilon_x > 0$, and $s_x \in (0, 1]$ with $C(U_x, \varepsilon_x, s_x) \cap \overline{B} = \emptyset$, and set $O_A = \bigcup_{x \in A \cap D} C(U_x, \varepsilon_x / 2, s_x / 2)$. Define $O_B$ symmetrically from $B \cap D$ inside $V_0$. Because $U_0 \cap V_0 = \emptyset$ and the annuli are pairwise disjoint, $O_A \cap O_B = \emptyset$.

For any $z \in B \cap M^{\circ}$, only finitely many annuli meet a small ball around $z$, and on every collar $C(U_x, \varepsilon_x, s_x)$ we have either $d(z, p_0) \ge \varepsilon_x$ or $z$ outside the scaled ball of radius $s_x r_{\langle n, k \rangle}$, so $z$ stays at positive distance from $O_A$; hence $B \cap \overline{O_A} = \emptyset$, and symmetrically $A \cap \overline{O_B} = \emptyset$. Separating the traces $A \cap M^{\circ}$ and $B \cap M^{\circ}$ by disjoint open sets $P, Q$ in the metrizable (hence completely normal) space $M^{\circ}$, the sets
$$
G_A = O_A \cup (P \setminus \overline{O_B}), \qquad G_B = O_B \cup (Q \setminus \overline{O_A})
$$
are disjoint open neighbourhoods of $A$ and $B$ in $X$. $\blacksquare$
