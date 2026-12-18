---
value: false
status: lean
lean: TopologyByExample.NoetherianMAD.not_alpha_one
---
The chosen maximal almost disjoint family contains the sets of prefix
codes of all infinite binary sequences. Let $B=\{x_0,x_1,\ldots\}$ be
the branch of all zeros, where $x_i$ codes the prefix of length $i$.
Let $B_n$ be the branch with its only one at position $n$, indexing
from zero. Then $x_i\in B_n$ whenever $i\le n$.

Every block of the family converges as a set to each of its members.
Indeed, a subbasic closed set missing such a member meets the block
in only finitely many points. Suppose $\alpha_1$ holds. At $x_i$ apply
it to the sequence $B_i,B_{i+1},\ldots$. This gives a set $A_i$
converging to $x_i$ and containing all but finitely many points of
each of those branches.

Choose a code $u_n>n$ in $B_n\setminus B$ belonging to every $A_i$
with $i\le n$. Only finitely many points of $B_n$ are excluded.
The set of chosen codes is infinite, so maximality gives a block $C$
containing infinitely many of them. For every $i$, all but finitely
many chosen codes belong to $A_i$. Thus $C$ meets $A_i$ infinitely
often. Since $C$ is closed and $A_i$ converges to $x_i$, necessarily
$x_i\in C$. Now $B\subseteq C$, so almost disjointness forces $B=C$.
But every chosen code lies outside $B$. $\blacksquare$
