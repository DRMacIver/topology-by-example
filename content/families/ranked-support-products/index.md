---
name: Products of ranked support spaces
aliases: [The ranked support ideal and its powers]
parameters: 'a nonempty countable set $J$ and a choice $k:J\to\{0,1\}$'
conditions:
  - {id: single, statement: '$J$ is a singleton', lean: 'Subsingleton J'}
  - {id: infinite, statement: '$J$ is infinite', lean: 'Infinite J'}
  - {id: ideal, statement: '$k$ is constantly one', lean: '∀ j, k j = true'}
  - {id: original, statement: '$k$ is constantly zero', lean: '∀ j, k j = false'}
  - {id: both, statement: '$k$ is a bijection', lean: 'Function.Bijective k'}
lean:
  binders: '(J : Type) [Nonempty J] [Countable J] (k : J → Bool)'
  space: 'TopologyByExample.RankedSupports.Mixed k'
  module: TopologyByExample.Spaces.RankedSupportStudy
references:
  - source: tsaban-2026-d-space-v4
    locator: 'Theorem 1.1, Theorem 4.1, Corollary 5.1 and Section 7'
    note: 'Tsaban constructs both kinds of example in ZFC, the second by taking finite unions at each stage, and proves that their countable powers are Lindelöf. The construction here uses labelled trees, so different labels can represent the same support, and also treats mixed products.'
---
## Definition

Use the labels of the [space of ranked supports](../../spaces/ranked-supports/index.md).
They are well-founded rooted trees with countable ordinals at the
nodes and children indexed by subsets of $\mathbb N$. For a label
$a$ write $r(a)$ for the ordinal at its root, $S(a)$ for the set of
subtrees at its children and $x_a$ for the characteristic function
of $S(a)$ in the cube on all labels.

We use two rules for admitting labels. For each rule proceed by
recursion on the rank. Call a set $P$ of labels **sparse below**
$\theta$ if all its members have rank less than $\theta$ and,
for every admitted $b$ of rank less than $\theta$, there is a
neighbourhood of $x_b$ containing $x_d$ for only finitely many
$d\in P$. Count the labels $d$ even when their points coincide.

Both rules require every $d\in S(a)$ to be admitted with
$r(d)<r(a)$. The additional requirement depends on the rule.

* For $X_0$, require $S(a)$ to be sparse below $r(a)$.
* For $X_1$, require $S(a)$ to be covered by finitely many sets
  $P_i$, each sparse below its own bound $\theta_i\le r(a)$.

In each case take the subspace of the cube consisting of the
points $x_a$ for the labels admitted by that rule. Thus $X_0$
is the original space and $X_1$ is the **ranked support ideal**.
The members of this family are the products
$$
Y_k=\prod_{j\in J} X_{k(j)}
$$
with their product topologies.

## Description

Allowing separate bounds makes finite unions of supports possible.
In particular $X_1$ is a [topological Boolean ring](results/ideal.md)
under symmetric difference and intersection. Both rules give
[Lindelöf products](values/lindelof.md), including mixed products
of countably many factors, yet [none is a D-space](values/van-douwen-d-space.md).

There is a [rational factor](results/rationals.md) in every $Y_k$.
The [density and weight](results/sizes.md) are both $\mathfrak c$,
although [every separable subspace](results/separable.md) has a
countable base.
