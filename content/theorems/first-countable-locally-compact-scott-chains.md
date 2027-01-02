---
name: Increasing sequences through dense open sets in first-countable locally compact Scott spaces
kind: general
concerns:
  properties: [first-countable, locally-compact, scott, baire]
status: lean
lean: TopologyByExample.FirstCountableScott.exists_chain
references:
  - {source: he-zhang-2026-scott, locator: "Lemma 4.1", note: "The subsequence lower bound."}
---
## Statement

Let $X$ be [first countable](../properties/first-countable.md) and
[locally compact](../properties/locally-compact.md) with the
[Scott topology](../properties/scott.md). For any nonempty open $O$
and any sequence of dense open sets $G_i$, there is a sequence
$$
x_0\le x_1\le\cdots,\qquad x_0\in O,\qquad x_i\in G_i,
$$
where $\le$ is the
[specialisation preorder](../glossary/specialisation-preorder.md).

## Proof

Write $\downarrow b=\overline{\{b\}}$ and
$\uparrow A=\{y : a\le y\text{ for some }a\in A\}$.
Fix decreasing open neighbourhood bases $(U_n(x))_{n\in\mathbb N}$.
Thus $x\le y$ if and only if $y\in U_n(x)$ for every $n$.

We will choose $x_i$ by taking successive relatively closed
restrictions of a compact subset of $G_i$. At each step we arrange
that the remaining set lies below finitely many points of $G_{i+1}$.
We keep these points and add more at later steps. The difficulty is
to arrange that the points collected in $G_{i+1}$ admit the same
procedure, this time staying above $x_i$ in the limit.

First countability lets us impose $x_i\le x_{i+1}$ one open
neighbourhood of $x_i$ at a time. To do so we need the freedom
to refine the next compact set inside arbitrarily small
neighbourhoods of the points we have collected. We record these
choices in finite trees and show that each tree can be refined
while retaining its earlier choices.

*Compact sets with a bound.* We use open sets $W$ with a fixed
exhaustion by compact sets
$$
W=\bigcup_n L_n,\qquad L_n\subseteq\operatorname{int}L_{n+1}.
$$
For such a $W$, a *piece* is a compact set $P$ with a specified
bound $b_P\in W$ satisfying
$$
P\subseteq\downarrow b_P,\qquad
W\cap\downarrow b_P\subseteq\uparrow P.
$$
In particular $P$ is nonempty, since $b_P$ itself must be above
a point of $P$. The points of $P$ need not lie in $W$.
A *refinement* $Q$ of $P$ uses
the same $W$, is a relatively closed subset of $P$, and has
$b_Q\le b_P$. We allow $Q=P$. Refinements compose. For any
$z\in W$ with $z\le b_P$, the set $P\cap\downarrow z$ with bound
$z$ is a refinement. Indeed, a point below $z$ which is above
some member of $P$ is above a member of this intersection.

An *anchor* of $P$ is a point $a\in P$ such that every open
neighbourhood of $a$ contains a refinement of $P$.
There is always an anchor. Otherwise cover $P$ by finitely many
open sets containing no refinement and delete them one by one.
At the first deletion of an open set $U$ that destroys coverage of
$W\cap\downarrow b_P$, some $z$ there loses all its predecessors
in the remaining set. Let $R$ be the remainder just before this
deletion. Then $R\cap\downarrow z$, with bound $z$, is a refinement
inside $U$, a contradiction.

All the anchors together form a refinement with bound $b_P$.
Indeed, a neighbourhood containing no refinement misses every
anchor, so the anchors form a relatively closed set. For coverage,
take $z\in W\cap\downarrow b_P$ and choose an anchor of
$P\cap\downarrow z$. This is an anchor of $P$ below $z$.

*Starting the next piece.* Say two points are *compatible in* $V$
if they share a lower bound in $V$. The set of points compatible
with $d$ in $V$ is the upper set
$$
H_V(d)=\uparrow(V\cap\downarrow d).
$$
Choose by Zorn's lemma a maximal family $\mathcal I$ of upper sets
containing $\varnothing$, closed under finite unions, such that
each member has dense complement. The family $\{\varnothing\}$
works to start with, and so does the union of any nonempty chain
of such families. Two facts will be useful.

1. If an upper set $C$ is outside $\mathcal I$, then for some
   nonempty open $U$ and some $B\in\mathcal I$ we have
   $U\setminus B\subseteq C$. Otherwise we could adjoin $C$ and
   all the unions $B\cup C$.
2. Countably many members $B_n$ of $\mathcal I$ have union with
   dense complement. In any nonempty open $U$ take a compact
   neighbourhood $K\subseteq U$ of one of its points. Choose
   $y_n\in\operatorname{int}K$ outside $B_0\cup\cdots\cup B_n$.
   The [subsequence lower bound](scott-branching-lower-bound.md)
   gives $y\in U$ below infinitely many $y_n$. The upper sets
   $B_n$ all miss $y$.

Call $P$ *viable* if $H_W(d)\notin\mathcal I$ for every
$d\in W\cap\downarrow b_P$. This passes to all refinements.

We claim that for every nonempty open $U$ and $B\in\mathcal I$
there is a viable piece in $U\setminus B$. Take a compact set
$K\subseteq U$ with nonempty interior. Choose a nonempty $W$
with an exhaustion as above inside $\operatorname{int}K$.
Start with a singleton there and enlarge each compact set to a
compact neighbourhood inside $\operatorname{int}K$, using a
finite cover by interiors of compact neighbourhoods. The union
is open.

For each $n$ let $D_n$ be the set of $d\in L_n$ with
$H_W(d)\in\mathcal I$. There is a finite $F_n\subseteq D_n$
such that every member of $D_n$ is compatible in $W$ with some
member of $F_n$. Otherwise successively choose points of $D_n$
pairwise incompatible in $W$, contradicting the subsequence lower
bound in $L_n\subseteq W$. Thus $D_n$ is covered by
$\bigcup_{d\in F_n}H_W(d)\in\mathcal I$.
Choose $b\in W$ outside all these upper sets and outside $B$,
using fact 2. Every predecessor of $b$ in $W$ also avoids all
the $D_n$. Hence $K\cap\downarrow b$, with bound $b$, is a viable
piece in $U\setminus B$.

In particular, given a viable $P$ and a dense open $G$, we can
start a viable piece in $G$ all of whose points are compatible
with $b_P$ in $W$. Apply fact 1 to $H_W(b_P)$ and use the claim
inside $U\cap G$ avoiding $B$.

*Strengthening the anchors.* Let $V$ be a second open set with a
compact exhaustion $M_n\subseteq\operatorname{int}M_{n+1}$.
It will be the open set associated with the preceding piece.
Say that a set $D$ *persists* in $Q$ if every refinement of $Q$
meets $D$. An anchor $a$ of $P$ is *strong for* $V$ if the following
holds for each $n$.

> If $d\in M_n$ and $d\le a$, every open neighbourhood of $a$
> contains a refinement $Q$ of $P$ in which $H_{M_{n+1}}(d)$ persists.

Fix $n$. Every refinement of $P$ has a further refinement all of
whose points satisfy the displayed condition for this $n$ and the
original $P$. Suppose this fails below some refinement $P_0$.
In $P_j$ choose an anchor $a_j$ failing the condition, possible
since the anchors form a refinement. Take witnesses $d_j\in M_n$,
$d_j\le a_j$, and an open neighbourhood of $a_j$. Choose a
refinement of $P_j$ inside this neighbourhood. By failure of the
condition, some further refinement $P_{j+1}$ misses
$H_{M_{n+1}}(d_j)$. If $k>j$, then $a_k\in P_{j+1}$, so $d_k$
and $d_j$ cannot share a lower bound in $M_{n+1}$. This contradicts
the subsequence lower bound in
$M_n\subseteq\operatorname{int}M_{n+1}$.

*Meeting all levels while retaining compatibility.* Suppose
$K\subseteq U$ with $K$ compact and $U$ open, and $H_K(d)$
persists in $P$. We show that $P$ has a strong anchor for $V$
in $H_U(d)$.

For every refinement $R$ of $P$ choose an anchor $a_R$ of $R$
in $H_K(d)$, using persistence on the refinement consisting of
the anchors. Take $y_R\in K$ below $d$ and $a_R$. At precision
$n$ allow as successors of $R$ all refinements $S$ of $R$ such
that

* $S\subseteq U_n(a_R)$, and
* every point of $S$ is an anchor of $P$ satisfying the displayed
  condition for $P$ at all levels through $n$.

Such successors exist. First refine inside $U_n(a_R)$, then
restrict to the anchors of the resulting piece, which are anchors
of $P$, and then handle the finitely many levels in turn.
The sets of successors decrease with $n$. A successor of $S$ at
the same precision is still an allowed successor of $R$.

Apply the [branching lower bound theorem](scott-branching-lower-bound.md)
to the labels $y_R$. We obtain a nonempty family of refinements
having successors within the family at every precision, and
$c\in U$ below all their labels. In particular $c\le d$ and
$c\le a_R$ throughout this family.

Follow a sequence of successors within the family. At step $j$
take precision $n\ge j$ large enough that
$U_n(a_R)\subseteq U_j(c)$. This is possible since the open set
$U_j(c)$ contains $a_R$. The pieces are nested nonempty relatively
closed subsets of the initial compact piece. A point of their
intersection is an anchor of $P$ satisfying all levels, and is
above $c$ since it belongs to every $U_j(c)$. This proves the assertion.

Taking $K=P$, $U=X$ and $d=b_P$ gives a strong anchor in any
piece, since $P\subseteq H_P(b_P)$. More importantly, suppose
$a$ is a strong anchor of $P$
and $d\in V$ lies below $a$. Inside any open neighbourhood of $a$
we can choose a refinement $Q$ of $P$ such that **every** refinement
$R$ of $Q$ has a strong anchor of its own compatible with $d$ in
$V$. Indeed, take $n$ with $d\in M_n$ and choose $Q$ by the displayed
condition. Then $H_{M_{n+1}}(d)$ persists in $R$, so apply the
assertion to $R$ with $K=M_{n+1}$ and $U=V$.

*Finite trees.* A node at index $i$ carries a viable piece
$P\subseteq G_i$ and a strong anchor $a$ for the preceding open
set $V$. For the initial node we can take $V=W$, the open set of
$P$. Its children form a finite list, possibly empty. Each child
is at index $i+1$, uses $W$ as its preceding open set, and has
anchor above $b_P$. We work with finite trees satisfying these
conditions at all nodes.

A *refinement of a tree at precision* $n$ has a new root piece
refining $P$ inside $U_n(a)$, with a strong anchor for the same
$V$. Its list of children is nonempty. The list includes every old
child and a refinement at precision $n$ of every old child, where
a child denotes the whole subtree starting there.

We prove by induction on the finite tree that a refinement exists
at any precision $n$. If given $d\in V$ with $d\le a$, we may
also require the new root anchor to be compatible with $d$ in $V$.

Choose $Q$ refining $P$ inside $U_n(a)$ as in the preceding
paragraph if $d$ is specified. Otherwise use the anchor property.
Start a fresh child in $G_{i+1}$ by the construction for viable
pieces applied to $Q$. Choose a strong anchor for $W$ in this new
piece and give the child no children. We have $b\in W$ below both
$b_Q$ and this new anchor.

Process the old children one at a time. For a child with anchor
$a_f$, we have $b\le b_Q\le b_P\le a_f$. By induction refine its
subtree at precision $n$ with the extra requirement for $b$ in $W$.
Keep this refinement as an additional child. Replace $b$ by a
common predecessor in $W$ of $b$ and the new child's anchor.
Thus $b$ remains below all the anchors already retained.
This also describes the case of a leaf, where only the fresh
child is needed.

At the end take $R=Q\cap\downarrow b$ with bound $b$.
It is a viable refinement of $Q$. Choose a strong anchor of $R$
for $V$, compatible with $d$ if requested. This is possible by
the choice of $Q$ before processing the children. The resulting
tree has all the required properties.

*Passing from one index to the next.* Start with a nonempty family
of trees at index $i$ admitting refinements within the family at
arbitrarily large precisions for each tree. Let $D_j$ be any
sequence of opens containing the root anchors of the entire family.
Starting with any tree in the family, take successive refinements
within it. At step $j$ take precision $n\ge j$ with
$U_n(a)\subseteq D_j$ at the current anchor. A common point $y$
of the nested root pieces exists by compactness and belongs to
$G_i\cap\bigcap_j D_j$.

Take all children of the successive roots. This is a nonempty
family at index $i+1$ with the same refinement property. Indeed,
every child is retained from the step where it first appears, so
it receives refinements at arbitrarily large precisions. Also $y$
is below the anchor of each child, since it lies in the root piece
at the step where that child occurs.

At index zero take all trees with root piece inside $O$. There
is one by the construction of a viable piece in $O\cap G_0$
and the existence of a strong anchor. The induction on finite
trees gives the refinement property. Take all $D_j=O$ to obtain
$x_0$ and a family at index one. Having obtained $x_i$, use
$D_j=U_j(x_i)$ in the next family. These opens contain all its
root anchors, so we obtain $x_{i+1}\in G_{i+1}$ above $x_i$ and
a family for the next step. $\blacksquare$

If every nonempty open set contains two disjoint nonempty opens,
the construction [allows two separated successors](first-countable-locally-compact-scott-cantor.md)
at each step. In a dcpo the suprema of the branches then give
a Cantor copy.
