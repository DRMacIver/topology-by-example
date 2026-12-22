---
name: Ordered pairs form a contractible space
status: lean
lean: TopologyByExample.HilbertPairs.contractible
order: 2
---
## Statement

The space $E$ of ordered pairs of distinct points of $Q$ is contractible.

## Proof

Let $s(x)=(0,x_0,x_1,\ldots)$. Move both entries simultaneously
by the interpolation $x\mapsto(1-t)x+t\,s(x)$. For $t<1$ two
different points still differ at their first differing coordinate.
At $t=1$ use injectivity of $s$.

From the shifted pair interpolate linearly to the fixed pair
$(0,(1,0,0,\ldots))$. At every positive time in this second
interpolation the initial coordinates differ. Both homotopies
are continuous in each output coordinate, so their concatenation
contracts $E$. $\blacksquare$
