---
name: Infinitely many assigned sets have a common isolated point
status: lean
lean: TopologyByExample.BoundedPrefixes.common_dot
---
## Statement

For every [branch](../index.md) $x$ choose a positive integer
$d(x)$ and a finite set $F_x$ of colours. There are branches
$x^0,x^1,\ldots$ with pairwise distinct first coordinates and
a point $(b,t)$ belonging to every
$B(x^j,d(x^j),F_{x^j})$. No constancy of the colours on cylinders
is required.

## Proof

*Finding a tree.* Call a prefix of length $k$ good if for some
$n\ge k$ it is the root of a tree of prefixes ending at length
$n$, with each shorter node having uncountably many immediate
successors and each leaf extending to a branch $x$ with $d(x)=n$.
Each step appends one countable ordinal.

A prefix that is not good has at most countably many good
successors. Otherwise uncountably many would work with the same
$n$ and their trees could be joined at the prefix. If the empty
prefix were not good, we could thus follow a branch $x$ all of
whose prefixes failed to be good. Its prefix of length $d(x)$
is good by the tree consisting of that prefix alone. This proves
that a tree as above exists with $k=0$. Fix one, of height $n$.
Since $d$ is positive, $n>0$.

*Assigning partial functions.* At each leaf choose a branch $x$
as above and mark the leaf with the finite partial function
$c\mapsto c(x)$ on $F_x$. Work up the tree. At an internal node
apply the [$\Delta$-system lemma](../../../theorems/finite-delta-system.md)
to the domains of the marks at its children. On an uncountable
set of children these domains have a common finite root $R$ and
are pairwise disjoint outside $R$. There are only countably many
functions $R\to\mathbb N$. Retain uncountably many children whose
marks agree on $R$ and use their restriction to $R$ as the mark
at the parent.

Given any countable set $D$ of colours and any countable ordinal
bound, we can now choose a child appending an ordinal above the
bound and whose mark restricted to $D$ is contained in the parent
mark. Indeed, at most countably many retained children use a
colour in $D\setminus R$, and only countably many append an
ordinal [at or below the bound](../../omega-one/results/initial-segments-countable.md).

*Choosing compatible leaves.* Begin with the root repeated in an
infinite sequence. At each successive level form a sequence of
children whose marks agree on overlaps. Require that within each
coordinate the ordinals be pairwise distinct and that each
coordinate value be strictly smaller than every value in the
next coordinate.

To choose each new child take an unused index in the parent
sequence. Choose the appended ordinal above all ordinals in
that sequence and all those already appended at this step.
This is possible since [countable sets of countable ordinals
are bounded](../../omega-one/results/countable-sets-bounded.md).
For $D$ take the union of all parent mark domains and the
domains of all children already chosen at this step. If the new
mark shares a colour with a previous child mark, the colour
therefore occurs at the new parent. As it lies in a parent
domain, it must also occur at the previous child's parent. Both
children agree with their parents there, and the parents agree
by induction. The two requirements on ordinals hold by the
choice of distinct parent indices and the successive bounds.

At the leaves take the branches $x^j$ chosen when marking them.
Their first coordinates are distinct. For $i<n$ put
$b_i=\sup_j x^j_i$, a countable ordinal. For $i+1<n$ we have
$b_i\le x^j_{i+1}$ for every $j$. Put $b_i=0$ for $i\ge n$
and take $t$ to be the union of the leaf marks in this sequence,
extended by zero to all colours. The point $(b,t)$ satisfies
all the required inequalities and colour equalities. $\blacksquare$
