---
value: false
status: lean
lean: TopologyByExample.MengerCurve.not_fg_fundamental
---
The slabs $3^{-(n+1)}<x_1<3^{-n}$ cut out pairwise disjoint open subsets
$U_n$ of the curve. Each meets a surviving edge and therefore
[contains a simple closed curve](results/circles.md) $C_n$.

Since the curve has [dimension at most one](dim-at-most-one.md),
the [circle extension theorem](../../theorems/circle-extension-dimension-one.md) applies.
A homeomorphism $C_n\to S^1$ extends to a continuous map on the entire
space that takes the constant value $1$ off $U_n$. Indeed, prescribe that
value on the closed complement of $U_n$ before extending.

Fix a basepoint. For each $n$ take winding numbers modulo two after applying
the corresponding map. These homomorphisms to $\mathbb Z/2$ are distinct.
A loop that goes to $C_n$, travels once around it and returns by the same
path gives $1$ for the $n$th homomorphism and $0$ for all the others.
A finitely generated group admits only finitely many homomorphisms to
$\mathbb Z/2$. $\blacksquare$
