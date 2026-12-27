---
name: 'Conjugacy with uniformly close orbits'
status: lean
lean: TopologyByExample.eventually_exists_conjugacy_juliaMap
order: 41
---
## Statement

Suppose $c\notin\partial M$. Given $\varepsilon>0$, for every sufficiently
nearby $b$ there is a homeomorphism $h:J_c\to J_b$ such that
$$
h\circ f_c=f_b\circ h,\qquad
|f_c^n(z)-f_b^n(h(z))|<\varepsilon\quad(z\in J_c,\ n\ge0).
$$

## Proof

Take an [expanding iterate](expansion.md). By compactness of $J_c$
the derivative modulus has minimum greater than some $q>1$ there.
The divided difference of the polynomial $f_b^p$ in two variables
extends continuously to the diagonal with value its derivative, jointly
in $b$. Hence the distance expansion by $q$ holds on a neighbourhood
of each $(c,z,z)$ for $z\in J_c$.

The Julia sets are completely invariant, nonempty compact sets,
[continuous at $c$](continuity.md) in the Hausdorff metric. Each
polynomial is open. Thus [orbit matching](../../../theorems/orbit-matching-expansion.md)
gives a unique match in both directions for a common tolerance
$0<\delta<\varepsilon$. These pairs form a closed subset of $J_c\times J_b$,
so both projections are homeomorphisms by compactness. A matched pair
remains matched after applying the two maps because the inequalities
hold at all times. Uniqueness gives the conjugacy equation. $\blacksquare$
