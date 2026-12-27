---
name: 'Joint continuity of evaluation'
order: 8
status: lean
lean: TopologyByExample.BernsteinCross.product_joint
---
## Statement

In the compact-open topology the action of $\operatorname{Homeo}(X_A)$
on $X_A$ is jointly continuous.

## Proof

For one factor the [affine formula](self.md) allows the recovery of
$b$ and $q$ continuously from the images of $0$ and any fixed
nonzero vector. Indeed, subtract the image of $0$ and divide in a real
coordinate where the vector is nonzero. Evaluation is therefore jointly
continuous on that factor.

Every homeomorphism acts [coordinatewise](coordinates.md), and applying
this to the inverse shows that the coordinate actions are homeomorphisms.
Restriction to the copy of $G_i$ with all other coordinates zero followed
by projection gives a continuous map of compact-open function spaces,
since compact sets have compact images and open sets have open preimages.
The $i$th component of evaluation is consequently continuous for every $i$. $\blacksquare$
