---
value: true
status: lean
lean: instance
---
Each radius $\{ru : 0 < r \le 1\}$ carries its Euclidean subspace topology,
and the rim $\{z \in X : |z| = 1\}$ likewise carries its Euclidean subspace
topology because open radial intervals avoid the rim. Thus straight radial
segments and arcs along the rim are continuous in the wheel topology.

Two distinct points on the same radius are joined by the straight radial
segment between them. For points on different radii, go radially outward
from the first point to the rim, follow an injective arc along the rim to
the second radius, and then go radially inward to the second point, omitting
either radial piece if its endpoint already lies on the rim.

Each radial piece meets the rim only at its outer endpoint, and the two
radial pieces lie on different radii, so the concatenated path is a
continuous injection from the compact interval $I$ into the Hausdorff space
$X$ (whose topology refines the Euclidean topology), hence an arc.
$\blacksquare$
