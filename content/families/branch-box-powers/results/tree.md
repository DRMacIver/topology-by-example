---
name: 'A tree of incompatible tests'
order: 2
status: lean
lean: TopologyByExample.BranchBox.Copy.branch
when: [cantor]
---
## Statement

Let $e:2^{\mathbb N}\to A$ be a continuous injection, and form the
tree of marked words described below. Along any infinite path a
single test in the image of $e$ succeeds at all the marked words.

## Proof

We build a tree in which each node has infinitely many incompatible
children. The $k$th child occurs at a higher level than its parent
and at a level greater than $k$.

A node at level $N$ has a name $c\in 2^{\mathbb N}$ and word
$c_N(e(c))$. The root is at level zero. A test **fits** a node
if it gives its word at its level. Each word determines all its
lower words by deleting entries outside the smaller square.

Start with $M=N$. Since reading a word is continuous into the
discrete set of words and $c$ is not isolated, some $d\ne c$
gives the same word at level $M$. Since $e$ is injective,
their words differ at some level $L>M$. Give the next child
level $L$ and name $d$, and replace $M$ by $L$ before choosing
another child. Every later child still agrees with the parent
name at this level $L$, so no test fits both children.

Along a path the names whose tests fit a given node form
nonempty nested closed sets. Compactness of Cantor space gives
a common name. $\blacksquare$
