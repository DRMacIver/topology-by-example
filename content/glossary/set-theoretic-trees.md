---
name: Souslin and Aronszajn trees
aliases: [Souslin tree, Suslin tree, Aronszajn tree, chain, antichain, tree]
topics: [set-theory-and-cardinals, order-and-domain]
summary: Set-theoretic trees, chains, antichains, $\omega_1$-trees with no uncountable branch (Aronszajn trees), and those with neither uncountable chains nor uncountable antichains (Souslin trees).
---
## Trees, chains, and antichains

A (set-theoretic) **tree** is a partially ordered set $(T, <_T)$ such that for every $t \in T$, the set of strict predecessors $\{s \in T : s <_T t\}$ is well-ordered by $<_T$.

- The *height* of $t \in T$ is the order type of $\{s \in T : s <_T t\}$. For each ordinal $\alpha$, the $\alpha$-th *level* $T_\alpha$ is the set of elements of height $\alpha$, and the *height* of $T$ is the least ordinal $\alpha$ with $T_\alpha = \emptyset$.
- A **chain** in $(T, <_T)$ is a linearly ordered subset; a *branch* is a maximal chain.
- An **antichain** in $(T, <_T)$ is a subset of pairwise incomparable elements.

## Aronszajn and Souslin trees

An *$\omega_1$-tree* is a tree of height $\omega_1$ whose levels $T_\alpha$ ($\alpha < \omega_1$) are all countable.

- An **Aronszajn tree** is an $\omega_1$-tree with no uncountable chain (equivalently, no branch of length $\omega_1$). Aronszajn proved that Aronszajn trees exist in ZFC.
- A **Souslin tree** (or **Suslin tree**) is an $\omega_1$-tree with no uncountable chain and no uncountable antichain.

The existence of a Souslin tree is independent of ZFC: Souslin trees exist under [$\diamondsuit$](../axioms/diamond.md), while [Martin's axiom](../axioms/martins-axiom-aleph-one.md) ($\mathsf{MA}(\aleph_1)$) rules them out. A Souslin tree exists if and only if a [Suslin line](../spaces/suslin-line/index.md) exists (a dense linear order without endpoints whose order topology satisfies the [countable chain condition](../properties/countable-chain-condition.md) but is not [separable](../properties/separable.md); see also [binary Souslin tree](../axioms/binary-souslin-tree.md)).
