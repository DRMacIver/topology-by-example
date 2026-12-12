---
value: true
status: lean
lean: TopologyByExample.EuclideanEmbeddable.erdos
---
Map $x$ to $((x_n)_n,\lVert x\rVert)$ in
$\mathbb{Q}^{\mathbb{N}} \times \mathbb{R}$. This map is continuous and injective.
If its values at $x^k$ converge to its value at $x$, then the norms of the
$x^k$ are bounded. Approximating $x$ by its finite truncations and applying
Cauchy–Schwarz to the tails gives
$\langle x^k,x\rangle \to \lVert x\rVert^2$ by coordinatewise convergence.
Expanding $\lVert x^k-x\rVert^2$ now gives norm convergence. Both spaces are
metrizable, so the inverse on the image is continuous.
The rationals have a countable clopen base of intervals with endpoints in
a fixed countable dense set of irrationals. Thus the sequence space is
zero-dimensional, second countable and Hausdorff, so it embeds in the line.
Together with the norm this gives an embedding in the plane. $\blacksquare$
