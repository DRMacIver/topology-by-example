---
name: 'Countably many sets with uncountably many common closure points in the Cantor set have continuum many common accumulation points'
status: lean
lean: TopologyByExample.BoundaryGerms.Assignment.simultaneous
---
## Statement

Let $A_0,A_1,\ldots$ be subsets of the
[space](../index.md). If their closures in the
ordinary Cantor set have uncountable intersection, then they
have at least $\mathfrak c$ common accumulation points in the space.

## Proof

The intersection of the ordinary closures contains a nonempty
perfect set $K$. We construct a binary tree of clopen cylinders
meeting $K$, with one marked point per node. Choose a sequence
of indices $i(n)\in\mathbb N$ taking every value infinitely often.

Start with the full Cantor set. In the cylinder at a node of
level $n$, take two disjoint smaller cylinders meeting $K$.
Mark a point of $A_{i(n)}$ in the first. This is possible since
the ordinary closure of $A_{i(n)}$ contains $K$. Inside the second
cylinder choose two disjoint child cylinders meeting $K$.
In each splitting step we use the fact that each relatively open
nonempty part of $K$ contains distinct points. Increase the prefix
length at every step.

Let $S$ be the set of all marks. Its ordinary closure is
uncountable. Each branch of nested cylinders gives a limit
of marks, and distinct branches give distinct limits.
Conversely, every $x\in\overline S\setminus S$ follows a branch.
At each node containing $x$ the marks there consist of one mark
at the node and the marks of the two child trees. Thus $x$ lies
in the closure of the marks in one of the child cylinders.

For such an $x$ the mark at each node on its branch is the
only mark in its set $B_n(x)$, in the notation of the
[construction](../index.md). Indeed,
marks outside the node differ from $x$ earlier, while all marks
in either child tree agree with $x$ longer, since they are in the
second cylinder of the first split.

Enumerate $S$ by $s$. Choose a countable ordinal $\alpha$ above
the ranks of all marks. For $t\in C$ the points
$x=a(s,\alpha,t)$ are distinct and each belongs to $\overline S\setminus S$.
In constructing $P_x$ we must select each mark along the branch
of $x$, since it is the only term of $s$ in its set $B_n(x)$. These marks
tend to $x$ inside $P_x$, and every index recurs infinitely often
along the branch.
So $x$ is a common accumulation point. Varying $t$ gives
$\mathfrak c$ witnesses. $\blacksquare$
