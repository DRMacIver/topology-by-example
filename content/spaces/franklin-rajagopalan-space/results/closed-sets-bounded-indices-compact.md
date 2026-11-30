---
name: Closed sets with bounded indices are compact
status: lean
lean: TopologyByExample.FranklinRajagopalan.isCompact_of_isClosed_of_forall_le
order: 7
---
## Statement

Let $A \subseteq X$ be closed, and let $\alpha$ be an index such that every index
in $A$ is at most $\alpha$. Then $A$ is compact.

## Proof

Let $S$ be the set of natural numbers in $A$ that are not in $C_\alpha$. We show
that $S$ is finite. Suppose not. By property 4 of the definition some
$C_\mu$ meets $S$ in an infinite set; choose $\mu$ least, and list $S \cap C_\mu$
without repetitions as $v_0, v_1, \dots$. Then $v_k \to \mu$: a basic
neighbourhood $B(\gamma, \mu, F)$ of $\mu$ misses only those $v_k$ that lie in
$C_\gamma$ or in $F$, and there are finitely many of these, since $S \cap C_\gamma$
is finite by the choice of $\mu$ (empty if $\gamma = -1$) and $F$ is finite. As
$A$ is closed, $\mu \in A$, so $\mu \le \alpha$, and the open set $D_\alpha$
contains $\mu$. So $v_k \in D_\alpha$, that is $v_k \in C_\alpha$, for all large
$k$, contradicting $S \cap C_\alpha = \emptyset$.

Every point of $A$ lies in $D_\alpha \cup S$: an index in $A$ is at most $\alpha$,
and a natural number in $A$ lies in $C_\alpha$ or in $S$. The set $D_\alpha$ is
compact, since [the basic sets are compact](basic-sets-compact-clopen.md), and $S$
is finite, so $D_\alpha \cup S$ is compact, and its closed subset $A$ is compact.
$\blacksquare$
