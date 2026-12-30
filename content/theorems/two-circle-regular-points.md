---
name: 'The two circles have only countably many points without closed neighbourhood bases'
kind: general
concerns:
  properties: [quasi-regular, t1]
status: lean
lean: TopologyByExample.HalfLineBridges.Bands.few_irregular
---
## Statement

In the [two-circle construction](two-circle-real-charts.md) with a
[$T_1$](../properties/t1.md) space of centres, place the intervals
$L_i,R_i$ of $A$ and $J_{ij}$ of $B$ inside a punctured circle
parametrised by $\mathbb R$, translating their coordinates by distinct
nonnegative multiples of $8$. In the resulting space all but countably
many of the points that are not centres have a basis of closed
neighbourhoods.

## Proof

Exclude the omitted point of each punctured circle, the ends of
all the intervals $L_i,R_i,J_{ij}$ and the midpoint of every $J_{ij}$.
In each $L_i,R_i$ exclude coordinate $2$ and all the cut coordinates
$a_j,c_j$. These exclusions form a countable set.

At every remaining point there is a neighbourhood $W$ of one of
three kinds. It lies entirely in $A\cap B$, entirely in $A\setminus B$
or entirely in $B\setminus A$. Indeed, only finitely many of these
intervals meet a bounded piece of a punctured circle. Within a half
block $L_i$ or $R_i$, the only possible accumulation coordinate of
the open intervals used for identifications is $2$.

Choose $W$ small enough that no centre belongs to $\overline W$.
To see why this is possible, consider first a point in a half
block of $A$. Keep $W$ in the same block, bounded away from coordinate
$0$. The associated isolated centre $i$ misses $W$ in a sufficiently
small neighbourhood, since its chart uses only the two half blocks
near $0$. Every other centre has a neighbourhood using no points
assigned to $i$, by the $T_1$ assumption and the support of the
curves. At a point outside the half blocks of $A$ and the junction
intervals of $B$, one may take $W$ missing all assigned points.
Every nonexcluded point inside a junction interval lies in a half
block by the identifications.

Now take an arbitrarily small compact subarc in $W$ around the given
point. This subarc is closed relative to each open circle, since in
each it is either compact or empty. Its closure misses the centres,
so the subarc is closed in the full space. $\blacksquare$
