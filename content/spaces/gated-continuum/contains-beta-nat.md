---
value: true
status: lean
lean: TopologyByExample.Gated.beta
---
## Proof

In fact every infinite closed subset $F$ contains a copy of $\beta\mathbb N$.
Choose a sequence of distinct points of $F$. A countable collection of
coordinates separates them, one for each pair. All these coordinates
occur before some countable stage. Use them for the projection $p$ at
that stage.

Pass to a subsequence on which both the projected points and the new
auxiliary coordinates converge in their countable cubes. Omit the
possible occurrence of the projected limit. For a compatible metric
thin the sequence further so that the distances $r_n$ to this limit
decrease by a factor greater than four at each step. Choose continuous
functions with value one at the respective projected points and zero
outside the disjoint annuli of radii $r_n/2$ to $2r_n$.

For any binary colouring of this subsequence, put the $n$th function
in position $2n$ for colour one and $2n+1$ for colour zero, putting
the zero function in the unused position. Repeat each auxiliary value
twice. The resulting test forces its coordinate to agree with the
colouring.

Extend the map from $\mathbb N$ enumerating the subsequence to a map
from $\beta\mathbb N$ into $F$ by compactness and Hausdorffness.
Distinct ultrafilters disagree on a subset of $\mathbb N$, so the
coordinate for its characteristic function separates their images.
The extension is thus an embedding. $\blacksquare$
