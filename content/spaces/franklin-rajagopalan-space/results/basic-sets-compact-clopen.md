---
name: The basic sets are compact, open and closed
status: lean
lean: TopologyByExample.FranklinRajagopalan.isCompact_and_isClopen_basic
order: 2
---
## Statement

Every basic set $B(\gamma, \alpha, F)$ is compact, open and closed.

## Proof

Each basic set is open (see the definition). We first show that every
$D_\alpha = \{\beta : \beta \le \alpha\} \cup C_\alpha$ is compact, by induction
on $\alpha$. Suppose that $D_\gamma$ is compact for every $\gamma < \alpha$, and
let $\mathcal{U}$ be an open cover of $D_\alpha$. Some $U_0 \in \mathcal{U}$
contains $\alpha$, and with it some $B(\gamma, \alpha, F)$. Let
$$L = \big(D_\gamma \setminus (\mathbb{N} \setminus C_\alpha)\big) \cup (F \cap C_\alpha),$$
where $D_{-1} = \emptyset$. The first part is compact, as a closed subset of the
compact set $D_\gamma$ (every set of natural numbers is open), and the second is
finite, so $L$ is compact. Moreover $L \subseteq D_\alpha$, since the indices of
$D_\gamma$ are at most $\gamma < \alpha$. Every point of $D_\alpha$ lies in
$B(\gamma, \alpha, F) \cup L$: an index $\beta \le \alpha$ lies in
$B(\gamma, \alpha, F)$ if $\beta > \gamma$, and in $D_\gamma$, hence in $L$,
otherwise; a natural number $n \in C_\alpha$ lies in $L$ if $n \in C_\gamma$ or
$n \in F$, and in $B(\gamma, \alpha, F)$ otherwise. Finitely many members of
$\mathcal{U}$ cover the compact set $L$, and together with $U_0$ they cover
$D_\alpha$. So $D_\alpha$ is compact.

Now $B(-1, \alpha, F) = D_\alpha \setminus F$, and for an index $\gamma < \alpha$,
$B(\gamma, \alpha, F) = D_\alpha \setminus (D_\gamma \cup F)$. In both cases the
removed set is open, so $B(\gamma, \alpha, F)$ is a closed subset of the compact
set $D_\alpha$, hence compact. The space is [Hausdorff](../t2.md), so the compact
set $B(\gamma, \alpha, F)$ is closed. $\blacksquare$
