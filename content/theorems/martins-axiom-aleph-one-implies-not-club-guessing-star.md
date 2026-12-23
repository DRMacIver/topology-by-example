---
name: 'Martin’s axiom at $\aleph_1$ refutes $\clubsuit^*$'
kind: general
status: lean
lean: TopologyByExample.Forcing.not_clubGuessingStar_of_martinsAxiomKappa_aleph1
axiom_implication:
  hypothesis: martins-axiom-aleph-one
  conclusion: ~club-guessing-star
---
## Statement

[Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md) implies that the [club-guessing principle $\clubsuit^*$](../axioms/club-guessing-star.md) fails.

## Proof

For each nonzero limit ordinal $\alpha<\omega_1$ let $R_\alpha\subseteq\alpha$ be the range of a strictly increasing sequence $(\beta_n)_{n\in\mathbb N}$ cofinal in $\alpha$. We find an uncountable $A\subseteq\omega_1$ for which every $A\cap R_\alpha$ is finite. No finite set is cofinal in a nonzero limit ordinal, so the set of guessed ordinals in $\clubsuit^*$ is empty for this $A$. Hence no choice of the sets $R_\alpha$ satisfies $\clubsuit^*$.

Let $P$ be the set of pairs $(s,E)$, where $s$ is a finite subset of $\omega_1$ and $E$ is a finite set of nonzero countable limit ordinals. Let $(s',E')$ be stronger than $(s,E)$ if $s\subseteq s'$, $E\subseteq E'$ and $s'\setminus s$ is disjoint from $R_\alpha$ for every $\alpha\in E$.

*The countable chain condition.* Consider an uncountable family of conditions $(s_\xi,E_\xi)$. By the [$\Delta$-system lemma](finite-delta-system.md) we may assume that $s_\xi=s\cup t_\xi$ and $E_\xi=E\cup F_\xi$, where the $t_\xi$ are pairwise disjoint and disjoint from $s$, and the $F_\xi$ are pairwise disjoint and disjoint from $E$. Only countably many $t_\xi$ contain an ordinal below some element of $E$. We discard these, and then $t_\xi\cap R_\alpha=\varnothing$ for every $\xi$ and every $\alpha\in E$. Passing to an uncountable subfamily, we may index the conditions by $\omega_1$ so that every element of $t_\eta\cup F_\eta$ is larger than every element of $t_\xi\cup F_\xi$ whenever $\xi<\eta$. Then $t_\eta\cap R_\alpha=\varnothing$ for $\xi<\eta$ and $\alpha\in F_\xi$. Let $\delta$ be the supremum of $\bigcup_{n<\omega}t_n$, and choose $\eta\ge\omega$ such that every element of $F_\eta$ is larger than $\delta$. For $\alpha\in F_\eta$ the set $R_\alpha\cap(\delta+1)$ is finite, since $R_\alpha$ is the range of an increasing sequence cofinal in $\alpha>\delta$. The sets $t_n$ with $n<\omega$ are disjoint, so some $t_n$ is disjoint from $R_\alpha$ for all $\alpha\in F_\eta$. Then $(s_n\cup s_\eta,E_n\cup E_\eta)$ is stronger than both $(s_n,E_n)$ and $(s_\eta,E_\eta)$.

*The set $A$.* For $\beta<\omega_1$ the conditions $(s,E)$ such that $s$ has an element above $\beta$ are dense: to $(s,E)$ we may add to $s$ any ordinal larger than $\beta$ and all elements of $E$. For each nonzero countable limit ordinal $\alpha$ the conditions with $\alpha\in E$ are dense. Both kinds of sets contain all conditions stronger than their members. By Martin’s axiom there is a filter $G$ meeting all of these $\aleph_1$ open dense sets. Let $A$ be the union of the sets $s$ with $(s,E)\in G$. It is unbounded in $\omega_1$, so it is uncountable. Given $\alpha$, take $(s,E)\in G$ with $\alpha\in E$. If $(s',E')\in G$, then some condition $(s'',E'')$ in $G$ is stronger than both. So $s'\setminus s\subseteq s''\setminus s$ is disjoint from $R_\alpha$. Hence $A\cap R_\alpha\subseteq s$ is finite. $\blacksquare$
