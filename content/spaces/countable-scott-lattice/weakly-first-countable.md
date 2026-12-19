---
value: false
status: lean
lean: TopologyByExample.CountableScottLattice.not_weaklyFirstCountable
---
Suppose $B_n(x)$ is a weak base. We construct an infinite branch in
the base row tree whose downward closure passes the weak closedness
test but omits the supremum $p_{r_0}$.

Fix a tree node $t$ and a cut $x$. There are a child $s$ of $t$ and an
index $n$ such that for every tree descendant $y$ of $s$ (including
$s$ itself),
$$
x\not\le y \quad\Longrightarrow\quad B_n(x)\cap\downarrow y=\varnothing.
$$
Otherwise, for each $i$ choose a descendant $y_i$ of the $i$th child
with $x\not\le y_i$ but $B_i(x)$ meeting $\downarrow y_i$.
The union of these principal ideals is Scott closed. Indeed, distinct
ideals intersect exactly in $\downarrow t$ by the prefix order.
A directed subset of the union either stays in this common ideal or
has a member outside it, in which case the entire directed subset
lies in that member's unique ideal. In either case its supremum
belongs to the union. The open complement contains $x$ and misses
a point of every $B_i(x)$, a contradiction.

Enumerate all cuts as $x_0,x_1,\ldots$. Start at a tree node of the base row and at
stage $i$ choose the next child as above for $x_i$. Let $A$ be the
downward closure of the branch. Whenever $x_i\notin A$, the chosen
$B_n(x_i)$ misses all ideals on the branch from that stage onward,
and hence misses all of $A$. The weak base criterion gives that
$A$ is closed. Yet the branch is directed with supremum $p_{r_0}$
outside $A$. Indeed, no finite word bounds the branch and each tip of
another row bounds only finitely many of its nodes.
