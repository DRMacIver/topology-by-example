---
value: true
status: lean
lean: TopologyByExample.TodorcevicPairs.Tower.ccc
---
## Proof

Inside each nonempty open set choose a basic open set requiring that
the support contain $A$ and avoid $B$, for disjoint finite $A,B$.
Passing to a subset of a support preserves the defining condition,
so $A\in X$. Choose [a common element](results/intersection.md)
$m\ge 2|A|$ of the $T_i$ for $i\in A$. Choose $L>m$ large enough
to distinguish all the indices of $A\cup B$ by their traces on $[0,L)$.
Record $m,L$ and the two sets of length-$L$ traces for $A$ and $B$.
There are countably many possible records.

Suppose $A',B'$ give the same record. Then $A\cup A'$ avoids $B\cup B'$.
To see that $A\cup A'\in X$, suppose it has at least $n+2$ traces of
length $k$. For $k<L$ the traces are exactly those of $A$, and the
witness in $[n,k]$ for $A$ works for $A'$ as well, since $k<L$.
For $k\ge L$ use $m$ itself. It belongs to all the required tower
members and $n+2\le |A|+|A'|\le m< L\le k$.
Thus the two basic open sets meet. A pairwise disjoint family of
nonempty open sets has at most one member for each record. $\blacksquare$
