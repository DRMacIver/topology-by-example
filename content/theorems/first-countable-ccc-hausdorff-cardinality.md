---
name: First-countable ccc Hausdorff spaces have size at most the continuum
kind: implication
hypotheses: [t2, countable-chain-condition, first-countable]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.HarvestedImplications.cardinal_le_continuum_of_ccc_firstCountable
---
## Statement

Every [first-countable](../properties/first-countable.md)
[Hausdorff](../properties/t2.md) space satisfying the
[countable chain condition](../properties/countable-chain-condition.md) has
[cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Fix a countable open local base $\mathcal{B}_x$ at each point $x$ of $X$.
We construct a set $H$ of size at most $\mathfrak{c}$ and show that it exhausts $X$.

*The construction.* Starting with the empty set, form an increasing family
of sets $H_\alpha$ for $\alpha < \omega_1$, taking unions at limit stages.
At stage $\alpha$, let $\mathcal{B} = \bigcup_{x\in H_\alpha}\mathcal{B}_x$.
For every sequence of countable subfamilies $\mathcal{U}_n$ of $\mathcal{B}$
such that
$$
X \ne \bigcup_{n\in\mathbb{N}}\overline{\bigcup\mathcal{U}_n},
$$
adjoin a point outside this union to form $H_{\alpha+1}$.
If $|H_\alpha|\le\mathfrak{c}$, there are at most
$\mathfrak{c}^{\aleph_0}=\mathfrak{c}$ sequences to consider.
Thus each stage and their union $H$ have size at most $\mathfrak{c}$.

*Exhaustion.* Suppose $p\in X\setminus H$, and list $\mathcal{B}_p$ as
$(V_n)_{n\in\mathbb{N}}$, allowing repetitions. For each $n$ take a maximal
pairwise disjoint family $\mathcal{U}_n$ of basic neighbourhoods centred at
points of $H$ and disjoint from $V_n$. Such a family exists by Zorn's lemma
and is countable by the countable chain condition.

Given $x\in H$, choose $n$ so that some neighbourhood of $x$ misses $V_n$,
using Hausdorffness. Every neighbourhood of $x$ then contains a member of
$\mathcal{B}_x$ disjoint from $V_n$. By maximality this member meets
$\bigcup\mathcal{U}_n$, so $x\in\overline{\bigcup\mathcal{U}_n}$.
The union of these closures covers $H$ but misses $p$.
The countably many chosen centres all lie in some $H_\alpha$,
so the next stage added a point outside that union, a contradiction. $\blacksquare$
