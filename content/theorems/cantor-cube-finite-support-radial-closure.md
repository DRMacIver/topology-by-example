---
name: Radial closure of the finite supports in a Cantor cube
kind: general
concerns:
  properties: [pseudoradial]
status: lean
lean: TopologyByExample.ScottCube.bits_mem_of_finite
---
## Statement

Identify subsets of $I$ with their characteristic functions in the
Cantor cube $\{0,1\}^I$, with discrete factors. If a
[radially closed](../properties/pseudoradial.md) set contains all
finite supports, then it contains every support $S\subseteq I$.

## Proof

Proceed by induction on $|S|$. The finite case is given. For infinite
$S$, well-order $S$ with the order type of its initial ordinal, the
least ordinal of cardinality $|S|$. Each segment
$S_i=\{j\in S:j\leq i\}$ then has cardinality strictly smaller than
$|S|$. The induction hypothesis places its characteristic function
in the given radially closed set.

The characteristic functions of the $S_i$ converge to that of $S$
along this well-order. Each coordinate in $S$ is eventually $1$,
and every other coordinate is constantly $0$. Radial closedness
gives the result. $\blacksquare$
