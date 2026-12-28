---
value: true
status: lean
lean: instance
---
First let $K$ be a compact subset of one cell. If its complement is
not open, one of the [three sequences in the cell](sequential.md)
lies in $K$ and converges to a point $x$ outside $K$. In the third
case take the indices distinct.

In each case every subset of the sequence is closed after adjoining
$x$. For markers of distinct tags adjoining $t$ suffices, since at most
one marker of each tag was removed from the complementary open set.
For markers of tag $d$ adjoining $a_d$ suffices, since the removed
markers have only one tag. For leaves with indices tending to $y$
adjoin $b_y$. Every other marker has a punctured neighbourhood of its
index missing all the chosen indices, since $y$ is their only possible
accumulation point. Thus every subset of the sequence is closed in $K$.
This gives an infinite closed discrete subspace of a compact space,
which is impossible.

Now let $K$ be compact in the fan. Its trace on each clopen cell is
compact, hence closed there. If $p\in K$, this suffices for the
complement to be open. Otherwise finitely many cells cover $K$, so it
is a finite union of closed sets. $\blacksquare$
