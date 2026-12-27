---
name: 'Dimension and interior'
status: lean
lean: TopologyByExample.dimAtMostOneSpace_filledJuliaSet_iff
order: 6
---
## Statement

The covering dimension of $K_c$ is at most one if and only if
$\operatorname{int}K_c=\varnothing$.

## Proof

A nonempty interior contains a closed square, of dimension two.
Covering dimension is monotone on closed subspaces of metric spaces.

Conversely suppose the interior is empty. Cover the plane as far as possible
by the open taxicab balls of radius $s$ centred on $s\mathbb Z^2$.
Rounding both coordinates to nearest multiples of $s$ shows that only the
centres of the grid squares are missed. No three balls meet. Indeed, distinct
centres of balls that meet have taxicab distance $s$, and adjacent lattice
points have opposite parity. Since $K_c$ is closed and nowhere dense, each
missed point gives a nowhere dense set of translations taking it into $K_c$.
By Baire a single translate avoids $K_c$ at all missed points. These covers
have arbitrarily small mesh, so taking $2s$ below a Lebesgue number of a
given open cover supplies a refinement of multiplicity at most two. $\blacksquare$
