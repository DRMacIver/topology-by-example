---
name: Every convergently strongly Choquet space is of countable type
kind: implication
hypotheses: [convergently-strongly-choquet]
conclusion: countable-type
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.countableType
---
## Statement

Every [convergently strongly Choquet](../properties/convergently-strongly-choquet.md) space is [of countable type](../properties/countable-type.md).

## Proof

Fix a winning strategy and a compact set $K$. Build a tree of plays,
starting with the empty play and region $X$. At each level the regions
are open and cover $K$. For each $x\in K$ choose one region containing
$x$ and extend its play by marking $x$ in that region. Take the replies
as the new regions, retaining finitely many that together cover $K$.
Write $W_n$ for the union of the regions at level $n$ and put
$L=\bigcap_n W_n$.

For any open cover of $L$ by sets open in $X$, some $W_n$ is covered
by finitely many members. Otherwise each level has a region with no
finite subcover. Such regions form a subtree since each region lies
inside its parent. By König's lemma there is an infinite branch of
them. The strategy supplies a point in every region along that branch,
hence in $L$, and some region lies inside a single cover member
containing that point. This is a contradiction.

It follows that $L$ is compact. Applying the same argument to a cover
by one open neighbourhood of $L$ shows that the $W_n$ form an outer
base there. Since $K\subseteq L$, this proves the claim. $\blacksquare$
