---
name: The fibres contract together onto the top edge
status: lean
lean: TopologyByExample.SquareFlaps.deformation
order: 3
---
## Statement

There is a homotopy from the identity on $X$ to $(t,y,z) \mapsto (t,0,0)$
that preserves the first coordinate and fixes the top edge $E$ pointwise
throughout.

## Proof

Take
$$
H(s,(t,y,z)) = \bigl(t,(1-s)y,(1-s)z\bigr), \qquad s \in I.
$$
A point of $A$ stays in $A$. On $B$ the new coordinates still satisfy
$(1-s)z = t(1-s)y$ and $0 \le (1-s)y \le h(t)$. Thus $H$ maps into $X$.
It is continuous, keeps $t$ fixed and leaves $E$ pointwise fixed. At $s = 0$
it is the identity and at $s = 1$ it sends each point to $(t,0,0)$. $\blacksquare$
