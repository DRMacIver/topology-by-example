---
name: A contractible locally path connected coarsening of the Hilbert cube
kind: general
concerns:
  properties: [unique-sequential-limits, contractible, simply-connected, path-connected, locally-path-connected, arc-connected, locally-arc-connected]
status: lean
lean: TopologyByExample.CocountableOpens.Hilbert.properties
---
## Statement

Write $I=[0,1]$ and $Q=I^{\mathbb N\times\mathbb N}$. Keep the
empty set and all open subsets of $Q$ having countable complement.
The resulting space has [unique sequential limits](../properties/unique-sequential-limits.md),
is contractible, simply connected, path connected and locally path
connected, and fails both [arc connectedness](../properties/arc-connected.md)
and [local arc connectedness](../properties/locally-arc-connected.md).

## Proof

All countable closed sets remain closed, so the identity back to
$Q$ is [sequentially continuous](countable-closed-test-sequential-continuity.md).
Uniqueness of limits follows. There is no arc, since every
[Hausdorff subspace is countable](global-cocountable-coarsening-hausdorff-subspaces.md).

For $t\in I$ put $a_i(t)=(1-t)\max\{0,1-(i+1)t\}$ and
$b(t)=t(1-t)$. With $x_{i,-1}=1$ define
$$H(t,x)_{ij}=a_i(t)x_{ij}+b(t)x_{i,j-1}\quad(i,j\ge0).$$
The coefficients are nonnegative and sum to at most one. In the
ordinary product the formula is continuous, going from the identity
to the zero array.

For fixed $0<t<1$ each row can be recovered from its output.
When $a_i(t)>0$ solve for the entries successively starting with
column zero. Otherwise divide each output entry in column $j+1$
by $b(t)$ to get the input at $j$. Choose $i$ with $(i+1)t\ge 1$.
Then $a_i(t)=0$, so $b(t)$ occurs in the first column. A given output
therefore determines at most countably many times, since the
quadratic takes each value at most twice. Time zero gives at most
one more input and time one is a constant slice. The
[joint continuity criterion](global-cocountable-coarsening-continuous-families.md)
gives a contraction in the new topology. This implies simple
connectivity and path connectedness.

For any nonempty retained open set $U$, choose a row $r\in I^{\mathbb N}$
absent from all the countably many arrays outside $U$. Around any
$x\in U$ choose a basic product neighbourhood inside $U$ restricting
only finitely many coordinates. Move a free row along a path in
$I^{\mathbb N}$ to $r$. Now move every other row along a path to $r$, staying in $U$ because the chosen row stays
fixed. These paths join all points to one array in $U$. The free
row can vary, so $U$ has at least two points and cannot be arc
connected. This proves both local assertions. $\blacksquare$
