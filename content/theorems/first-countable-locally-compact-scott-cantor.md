---
name: Cantor sets in intersections of dense Scott opens
kind: general
concerns:
  properties: [first-countable, locally-compact, scott, d-space, contains-cantor-set]
status: lean
lean: TopologyByExample.FirstCountableScott.cantor_in_dense_opens
---
## Statement

Let $X$ be a [first-countable](../properties/first-countable.md)
[locally compact](../properties/locally-compact.md)
[Scott](../properties/scott.md) [$d$-space](../properties/d-space.md).
Suppose every nonempty open set contains two disjoint nonempty open
sets. For every nonempty open $O$ and sequence of dense open sets
$G_i$ there are an $x\in O$ and an embedding
$$
f:\{0,1\}^{\mathbb N}\longrightarrow O\cap\bigcap_i G_i
$$
such that $x\le f(a)$ for every $a$, in the
[specialisation order](../glossary/specialisation-preorder.md).

## Proof

Use the [increasing sequence construction](first-countable-locally-compact-scott-chains.md).
We describe how to arrange two successors at every step, separated
by disjoint open neighbourhoods. It matters that both successors
lie above the **same** point.

*Starting two children.* Recall that a viable piece $Q$ has a bound
$b_Q$ in an open set $W$ exhausted by compact sets $L_n$. The upper set
$$
H_W(b_Q)=\uparrow(W\cap\downarrow b_Q)
         =\bigcup_n \uparrow(L_n\cap\downarrow b_Q)
$$
lies outside the maximal family $\mathcal I$ of upper sets used
in the construction. At least one of the upper sets in this union
also lies outside $\mathcal I$. Indeed, $H_W(b_Q)$ covers a
nonempty open set except for a member of $\mathcal I$, whereas
any countable union of members of $\mathcal I$ has dense complement.

Fix such an $n$. There are a nonempty open $V$ and $B\in\mathcal I$
with $V\setminus B\subseteq \uparrow(L_n\cap\downarrow b_Q)$.
Inside $V\cap G_{i+1}$ choose infinitely many pairwise disjoint
nonempty open sets $V_j$, repeatedly splitting one of the two
open sets just obtained. Start a child with viable piece in
$V_j\setminus B$ and strong anchor $a_j$ for $W$. There is
$d_j\in L_n$ below both $a_j$ and $b_Q$. By the
[subsequence lower bound](scott-branching-lower-bound.md)
some $b\in W$ lies below infinitely many $d_j$. Take two such
indices. We have two children in disjoint open sets and $b$ below
both anchors and $b_Q$.

*Keeping the separation.* At each refinement of a finite tree use
these two fresh children. Process the old children just as in the
increasing sequence construction, decreasing $b$ as needed. The
two fresh children stay on the list. Successive refinements give
a point $x_i$ in the nested root pieces, below the anchors of all
children. The family of children admits refinements at arbitrarily
large precisions.

Take a pair of the separated children. For each one separately,
restrict the family to trees whose root pieces lie in its piece.
This family is nonempty and still admits refinements at arbitrarily
large precisions, since refinement shrinks the root piece. In each
family impose the countable neighbourhood base at $x_i$ as in the
original argument. The two resulting points in $G_{i+1}$ are above
$x_i$ and lie in the two disjoint open sets. Each comes with a new
family for the next step.

*Reading the branches.* Starting in $O$ gives a binary tree of
points, increasing along each branch, with level $i$ in $G_i$.
Send $a$ to the supremum $f(a)$ of its branch. Since open sets
are upper, this supremum lies in $O\cap\bigcap_i G_i$, above the
root. Every open neighbourhood of $f(a)$ contains a node on the
branch by Scott openness, hence contains the images of all branches
with that prefix. Thus $f$ is continuous.

At the first difference of two branches the disjoint open sets
separating their nodes also separate their suprema. So $f$ is
injective with Hausdorff image. Compactness of
[Cantor space](../spaces/cantor-set/index.md) makes it an embedding.
$\blacksquare$
