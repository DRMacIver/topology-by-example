---
name: Common accumulation points in the refined topology
status: lean
lean: TopologyByExample.BoundaryGerms.Assignment.simultaneous
---
## Statement

Let $A_0,A_1,\ldots$ be subsets of the
[refined Cantor set](../index.md). If their closures in the
ordinary Cantor set have uncountable intersection, then they
have $\mathfrak c$ common accumulation points in the refined
topology.

## Proof

The intersection of the ordinary closures contains a nonempty
perfect set $K$. We construct a binary tree of clopen cylinders
meeting $K$, with one marked point per node. Choose a sequence
of colours $i(n)\in\mathbb N$ taking every value infinitely often.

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
**only** mark in its first-difference shell around $x$. Indeed,
marks outside the node differ from $x$ earlier, while all marks
in either child tree agree with $x$ longer, since they are in the
second cylinder of the first split.

Enumerate $S$ by $s$. Choose a countable ordinal $\alpha$ above
the ranks of all marks. Each of the distinct reserved sites
$x=a(s,\alpha,t)$ belongs to $\overline S\setminus S$.
In constructing $P_x$ we must select each mark along the branch
of $x$, since it is the only candidate in its shell. These marks
tend to $x$ inside $P_x$ and every colour recurs infinitely often.
So $x$ is a common accumulation point. Varying $t$ gives
$\mathfrak c$ witnesses. $\blacksquare$
