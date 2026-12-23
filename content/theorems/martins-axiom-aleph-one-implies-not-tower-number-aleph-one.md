---
name: 'Martin’s axiom at $\aleph_1$ implies $\mathfrak t>\aleph_1$'
kind: general
status: lean
lean: TopologyByExample.towerNumber_ne_aleph_one_of_maAlephOne
axiom_implication:
  hypothesis: martins-axiom-aleph-one
  conclusion: ~tower-number-aleph-one
---
## Statement

[Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md) implies that [the tower number is larger than $\aleph_1$](../axioms/tower-number-aleph-one.md).

## Proof

The tower number is [uncountable](tower-number-uncountable.md), so it suffices to rule out a tower $(T_\alpha)_{\alpha<\omega_1}$. Let $P$ be the set of pairs $(s,E)$ of finite sets $s\subseteq\mathbb N$ and $E\subseteq\omega_1$. Let $(s',E')$ be stronger than $(s,E)$ if $s\subseteq s'$, $E\subseteq E'$ and $s'\setminus s\subseteq T_\alpha$ for every $\alpha\in E$. This relation is transitive.

Conditions with the same first coordinate $s$ are compatible, since $(s,E\cup E')$ is stronger than both $(s,E)$ and $(s,E')$. There are countably many finite subsets of $\mathbb N$, so $P$ satisfies the countable chain condition.

For $\alpha<\omega_1$ the conditions $(s,E)$ with $\alpha\in E$ are dense. For $n\in\mathbb N$ the conditions $(s,E)$ such that $s$ has a member larger than $n$ are dense, because any finitely many of the sets $T_\alpha$ have infinite intersection. Each of these sets of conditions contains every condition stronger than one of its members, so it is open dense. By Martin’s axiom some filter $G\subseteq P$ meets these $\aleph_1$ open dense sets. Let $S$ be the union of the sets $s$ over $(s,E)\in G$. It is infinite. Given $\alpha$, take $(s,E)\in G$ with $\alpha\in E$. Any $k\in S\setminus s$ belongs to $s'$ for some $(s',E')\in G$ stronger than $(s,E)$, so $k\in T_\alpha$. Thus $S\setminus T_\alpha\subseteq s$ is finite. Hence $S$ is an infinite pseudo-intersection of the tower, a contradiction. $\blacksquare$
