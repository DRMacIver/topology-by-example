---
name: 'Locally relatively compact Lindelöf spaces are strongly paracompact'
kind: implication
hypotheses: [lindelof, locally-relatively-compact]
conclusion: strongly-paracompact
status: lean
lean: TopologyByExample.SatJ.stronglyParacompact_of_lindelof_lrc
---
## Statement

Every locally relatively compact Lindelöf space is strongly paracompact: every open cover has a
star-finite open refinement. No separation axiom is assumed.

## Proof

*An exhaustion.* If $K$ is compact, cover it by finitely many open sets with compact closure. Their union
$G$ is open, contains $K$, and its closure lies in the union of the finitely many compact closures, so is
compact. Since the space is locally relatively compact and Lindelöf, countably many open sets
$W_0, W_1, \dots$ with compact closure cover it. Put $G_0 = \emptyset$ and, given $G_n$ with compact
closure, choose an open $G_{n+1}$ with compact closure containing the compact set
$\overline{G_n} \cup \overline{W_n}$. Then $\overline{G_n} \subseteq G_{n+1}$, the sets $G_n$ increase, and
they cover the space, since $W_n \subseteq G_{n+1}$.

*Shells.* Put $A_n = \overline{G_{n+1}} \setminus G_n$ and $O_n = G_{n+2} \setminus \overline{G_{n-1}}$,
with $G_{-1} = \emptyset$ read for $n = 0$. Each $A_n$ is closed in the compact set $\overline{G_{n+1}}$, so is
compact, and each $O_n$ is open. We have $A_n \subseteq O_n$: indeed $\overline{G_{n+1}} \subseteq G_{n+2}$,
and $\overline{G_{n-1}} \subseteq G_n$ misses $A_n$. The sets $A_n$ cover the space: for $x$ let $k$ be the
least index with $x \in G_k$; then $k \ge 1$, $x \in G_k \subseteq \overline{G_k}$ and $x \notin G_{k-1}$, so
$x \in A_{k-1}$. Finally, if $m \ge n + 3$ then $O_n \subseteq G_{n+2} \subseteq G_{m-1}$, which is disjoint
from $O_m$, so $O_n \cap O_m = \emptyset$.

*The refinement.* Let $\mathcal U$ be an open cover. For each $n$, the compact set $A_n$ is covered by the
open sets $U \cap O_n$ with $U \in \mathcal U$, so finitely many of them, $\mathcal V_n$, cover it. Let
$\mathcal V = \bigcup_n \mathcal V_n$. Its members are open and each lies in a member of $\mathcal U$; it
covers the space because the $A_n$ do. A member of $\mathcal V_n$ lies in $O_n$, and it can meet a member of
$\mathcal V_m$ only if $m \le n + 2$. Hence it meets members of only the finitely many finite families
$\mathcal V_0, \dots, \mathcal V_{n+2}$, and $\mathcal V$ is star finite. $\blacksquare$
