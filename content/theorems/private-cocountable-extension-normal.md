---
name: 'Normality of private co-countable extensions'
kind: transfer
operator: private-cocountable-extension
conditions: [arg1.nonempty]
rule: iff-all
property: normal
status: lean
lean: TopologyByExample.PrivateCocountableExtension.normal_iff
---
## Statement

Let $X$ be nonempty. Its [private co-countable extension](../operators/private-cocountable-extension.md)
$P(X,N)$ is [normal](../properties/normal.md) if and only if both $X$ and $N$ are normal.

## Proof

Suppose $X$ and $N$ are normal. Let $A$ and $B$ be disjoint closed subsets of the extension.
Separate their traces on $X$ by disjoint open neighbourhoods $U$ and $V$. In each copy of
$N$, separate the traces there by disjoint open neighbourhoods as well. Make these choices
subject to two conventions. If the copy belongs to a point of $U$ and misses $B$, take the
whole copy on the side of $A$ and the empty set on the side of $B$. Interchange the roles
of the two sides for a copy belonging to a point of $V$ and missing $A$.

The unions of these neighbourhoods on the two sides are disjoint and contain $A$ and $B$
respectively. For $x\in U$, openness of the complement of $B$ gives an open neighbourhood
$W$ of $x$ in $X$ over which only countably many copies meet $B$. Over $W\cap U$ each
remaining copy belongs entirely to the first neighbourhood, so this neighbourhood is
open at $x$. The same argument applies on the other side.

Conversely, $X$ and each copy of $N$ are closed in the extension, so inherit normality. $\blacksquare$
