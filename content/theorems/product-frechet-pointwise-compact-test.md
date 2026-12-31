---
name: 'Testing Fréchet–Urysohn selection on compact subspaces of one factor'
kind: general
concerns:
  properties: [pointwise-countable-type, sequential, frechet-urysohn, compact]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.CompactProducts.frechet_of_compact
---
## Statement

Suppose $X$ has [pointwise countable type](../properties/pointwise-countable-type.md)
and $X\times Y$ is [sequential](../properties/sequential.md).
If $K\times Y$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md)
for every compact subspace $K$ of $X$, then so is $X\times Y$.

## Proof

For $A\subseteq X\times Y$ let $S$ be the set of limits of sequences
from $A$. We show $S$ is sequentially closed by adapting the
[compact subspace test](pointwise-countable-type-compact-frechet-test.md)
in just the first coordinate.

Take $(x_i,y_i)\in S$ converging to $(x,y)$.
Choose a compact $K$ containing $x$ with a decreasing base $(B_n)$
of open neighbourhoods. Choose $i_n\ge n$ with $x_{i_n}\in B_n$.
Take a sequence from $A$ tending to $(x_{i_n},y_{i_n})$ and
discard enough terms that every first coordinate belongs to $B_n$.
Together with $x_{i_n}$ the first coordinates of this tail form a
compact subset $K_n$ of $B_n$.

The set $C=K\cup\bigcup_n K_n$ is compact. In an open cover,
finitely many members cover $K$ and their union contains some $B_N$,
so only finitely many compact pieces remain to be covered.
In $C\times Y$ the closure of $A\cap(C\times Y)$ contains all
$(x_{i_n},y_{i_n})$ and hence $(x,y)$. By hypothesis a sequence from
this trace tends to $(x,y)$, so $(x,y)\in S$. Thus $S$ is sequentially
closed and therefore closed. It follows that $S=\overline A$.
$\blacksquare$
