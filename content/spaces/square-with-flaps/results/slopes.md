---
name: Connected sets off the top edge cannot cross from the square to a flap
status: lean
lean: TopologyByExample.SquareFlaps.lies_in_sheet
order: 4
---
## Statement

Every connected subset of $X \setminus E$ that meets $A$ lies in $A$.

## Proof

On $X \setminus E$ we have $y > 0$, so the slope
$$
q(t,y,z) = z/y
$$
is continuous there. It is zero on the square and equal to $t$ on a flap.
It misses $1/n$ for every integer $n \ge 1$, since $h(1/n) = 0$.

If a connected subset met both the square and a point outside it, its image
under $q$ would contain zero and some positive number. The interval between
them contains $1/n$ for all sufficiently large $n$, a contradiction. $\blacksquare$
