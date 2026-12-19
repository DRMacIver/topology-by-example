---
name: A countable Fréchet–Urysohn Boolean group from an uncountable γ-set
kind: general
status: lean
lean: TopologyByExample.GammaPair.exists_boolean_of_gerlitsNagy
concerns:
  spaces: [cantor-set]
  properties: [countable, admits-topological-group-structure, t2, frechet-urysohn, first-countable]
  operators: [pointwise-function-space]
---
## Statement

Suppose an uncountable subspace $B$ of [Cantor space](../spaces/cantor-set/index.md)
satisfies [$S_1(\Omega,\Gamma)$](gamma-cover-diagonal-selection.md).
Then there is a countably infinite [Hausdorff](../properties/t2.md)
[topological group](../properties/admits-topological-group-structure.md)
in which $g+g=0$ for every $g$, which is
[Fréchet–Urysohn](../properties/frechet-urysohn.md) and fails to be
[first countable](../properties/first-countable.md).

## Proof

Take the functions from $2^{\mathbb N}$ to the discrete group
$\mathbb Z/2\mathbb Z$ that depend on a finite initial segment, and
let $G$ consist of their restrictions to $B$. There are only finitely
many functions for each fixed length, so $G$ is countable. With pointwise
addition and the topology of pointwise convergence it is a subgroup
of the Hausdorff product group $(\mathbb Z/2\mathbb Z)^B$. Each element
is its own inverse.

Each function is continuous since it factors through a finite discrete
cube. Identifying the two values with $0,1\in\mathbb R$ embeds $G$ as
a subspace of $C_p(B)$, since this identification preserves the discrete
topology in every coordinate. The space $B$ is metrizable and hence
Tychonoff, so the [Gerlits–Nagy theorem](gerlits-nagy-pointwise-functions.md)
makes $C_p(B)$ Fréchet–Urysohn. This property passes to subspaces.

Suppose $U_n$, $n\in\mathbb N$, form a local base at zero in $G$. For
each $n$ choose a finite set $F_n\subseteq B$ such that every element
vanishing on $F_n$ belongs to $U_n$. Choose $b\in B\setminus\bigcup_n F_n$.
The neighbourhood of functions vanishing at $b$ contains some $U_n$.
A sufficiently long initial segment of $b$ distinguishes it from every
point in $F_n$. The indicator of the corresponding cylinder restricts
to a member of $U_n$ that is one at $b$, a contradiction. This also
shows that $G$ is infinite, since finite Hausdorff spaces are discrete.
$\blacksquare$
