---
name: 'Locally finite spaces are countable-dimensional'
kind: implication
hypotheses: [locally-finite]
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.LocallyFiniteSpace.countableDimensional
---
## Statement

Every [locally finite](../properties/locally-finite.md) space
is [countable-dimensional](../properties/countable-dimensional.md).

## Proof

The space is [Alexandrov](locally-finite-implies-alexandrov.md), so
each point $x$ has a least open neighbourhood $U_x$. These neighbourhoods
are finite. Group the points into subspaces $A_n$ according to
$|U_x|=n$.

If $x,y\in A_n$ and $y\in U_x$, then $U_y\subseteq U_x$, hence
$U_y=U_x$ by equality of their finite sizes. Thus the sets $U_x\cap A_n$
partition $A_n$ into open blocks that form a base. Each block is also
closed, since its complement is a union of blocks. This gives countably
many zero-dimensional subspaces covering the space. $\blacksquare$
