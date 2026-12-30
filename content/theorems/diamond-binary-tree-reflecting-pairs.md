---
name: Diamond gives a binary Souslin tree reflecting pairs
kind: general
axioms: [diamond]
status: lean
lean: TopologyByExample.ProjectiveFree.exists_reflecting_tree
references:
  - source: handbook-set-theoretic-topology
    locator: "Chapter 6 (Todorčević), Theorem 6.6, p. 268"
    note: "a full Souslin tree under diamond"
---
## Statement

Assume [diamond](../axioms/diamond.md). There exists a
[normal binary Souslin tree](../axioms/binary-souslin-tree.md)
$T$ which **reflects pairs**, in the following sense. The *height*
of a node is its length, and its *predecessors* are its initial
segments. For any relation $R$ on the nodes and any coordinate
$i<\omega_1$ there is a level $\alpha$ with $i<\alpha<\omega_1$
such that if $(x,y)\in R$, both heights are at least $\alpha$, and
$x(i)\ne y(i)$, then $x$ and $y$ have predecessors $u$ and $v$,
respectively, of heights below $\alpha$ with $(u,v)\in R$.

## Proof

Take the [integer rows supplied by diamond](diamond-reflection-for-pairs-of-tree-nodes.md).
Replace each letter by one bit, using both values, and retain
the height. Restrictions and extensions still exist. The
integer successors give both binary successors.

Pull $R$ back to the original pairs of node names and take
a reflecting level $\alpha>i$. Choose rows representing $x$
and $y$. Their restrictions at level $\alpha$ differ since
the projected rows already differ at $i$. The lower witnesses
in the integer tree project to the required predecessors.

For the antichain condition, reflection of pairs in the
integer tree also gives reflection for single nodes. Given a
family of names, apply pair reflection to pairs whose second
member belongs to it. Alongside any row at the reflecting
level, take another row with a different first letter, using
integer splitting and normality. This gives the required lower
witness in the second coordinate. Thus the names projecting
into any binary antichain must have bounded height, since a
higher one would have a strictly lower predecessor projecting
into the same antichain. There are only countably many names
below a countable height. $\blacksquare$
