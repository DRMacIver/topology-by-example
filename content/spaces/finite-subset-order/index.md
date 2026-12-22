---
name: Countably generated closed sets in a finite-subset order
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.FiniteSubsetOrder.CountablyClosed.nonempty}
lean:
  type: TopologyByExample.FiniteSubsetOrder.CountablyClosed
  module: TopologyByExample.Spaces.FiniteSubsetOrder.Examples
forms:
  subject: the countably generated finite-subset order
---
## Definition

Let $I$ be a set of cardinality $2^{2^{\mathfrak c}}$, well-ordered in the order type of
that cardinal. Take two disjoint copies of $I$, and write $i^-$ and $i^+$ for the *left* and
*right* elements corresponding to $i\in I$. Let $G$ be the group of finite subsets of the
union of the two copies under symmetric difference, written $+$. Its identity is $\varnothing$
and every element is its own inverse. Define subsets of $G$ by
$$
L=\{\{i^-\}:i\in I\},\qquad R=\{\{j^+\}:j\in I\},\qquad
P=\{\{i^-,j^+\}:i\le j\}.
$$

Let $X=G\times\{0,1,2,3\}$ and call the second coordinate the *level*. For $a<b$ put
$(x,a)<(y,b)$ if $x+y\in D_{ab}$, where
$$
\begin{aligned}
D_{01}&=D_{12}=D_{23}=\{\varnothing\},& D_{02}&=\{\varnothing\}\cup L,\\
D_{13}&=\{\varnothing\}\cup R,& D_{03}&=\{\varnothing\}\cup L\cup R\cup P.
\end{aligned}
$$
This is a partial order. For transitivity, of two consecutive steps at most one changes the
first coordinate, and the sets $D_{ab}$ grow when $a$ decreases or $b$ increases.

For $N\subseteq X$ let ${\downarrow}N$ be the set of points below or equal to a member of $N$.
The closed sets are $X$ and the lower sets contained in ${\downarrow}N$ for some countable $N$.
Finite unions and arbitrary intersections of such sets have the same form, so this defines a
topology. The closure of a point $p$ is ${\downarrow}\{p\}$. A homeomorphism preserves closures
of points, so it is an automorphism of the order.

## Description

The [translations](results/translations.md) by elements of $G$ are the only homeomorphisms.
They have [order at most two](torsion-homeomorphism-group.md), and the four levels are their
[orbits](finitely-many-orbits.md). The space has
[more than $2^{\mathfrak c}$ points](cardinality-at-most-2-to-c.md). Its homeomorphism group is
[not a topological group](compact-open-homeo-group.md) in the compact-open topology.

For any countable $C\subseteq G$ there is
$s\in G$ such that $s+c\notin D_{03}$ for every $c\in C$. Indeed, only countably many left
elements belong to members of $C$. Choose distinct $i,j$ with $i^-,j^-$ not among them, and put
$s=\{i^-,j^-\}$. Then $s+c$ contains two left elements, while every member of $D_{03}$
contains at most one. All the sets $D_{ab}$ are contained in $D_{03}$. Hence for a countable
$N\subseteq X$, taking $C$ to consist of the first coordinates of its members gives $s$ with
$(s,a)\notin{\downarrow}N$ for every level $a$.
