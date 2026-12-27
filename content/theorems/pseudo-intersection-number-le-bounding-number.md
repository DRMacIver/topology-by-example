---
name: 'The pseudo-intersection number is at most the bounding number'
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.pseudoIntersectionNumber_le_boundingNumber
---
## Statement

The [pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md)
and the [bounding number](../axioms/bounding-number-aleph-one.md) satisfy
$\mathfrak p\le\mathfrak b$.

## Proof

The finite intersections of a countable family with the strong finite
intersection property form a countable directed family under reverse
inclusion. They have an infinite [pseudo-intersection](diagonal-pseudo-intersection.md).
Thus $\mathfrak p$ is uncountable.

Let $F\subseteq\mathbb N^{\mathbb N}$ have cardinality less than $\mathfrak p$.
For each $f\in F$ take the set of pairs $(n,k)$ of natural numbers with
$k\ge\max_{i\le n}f(i)$. Include also the sets of pairs with $n\ge j$, one
for each $j\in\mathbb N$. Every finite collection of these requirements
admits all sufficiently large $k$ at any sufficiently large $n$.

The family has size less than $\mathfrak p$. Since $\mathbb N^2$ is countably
infinite, there is an infinite pseudo-intersection $A$. For each $m$ choose
$(n_m,k_m)\in A$ with $n_m\ge m$. For fixed $f\in F$ only finitely many
pairs in $A$ fail its requirement. The chosen pairs eventually avoid all
of them since $n_m\ge m$. Hence $f(m)\le k_m$ eventually. The function
$m\mapsto k_m$ bounds $F$ under eventual domination. $\blacksquare$
