---
property: homogeneous
value: true
status: lean
lean: TopologyByExample.ManifoldProducts.homogeneous
lean_proof: "TopologyByExample.ManifoldProducts.homogeneous m odd"
---
We construct Euclidean charts of dimension $N-3$ on $M(P)$, where
$N$ is the number of elements of the enlarged vertex set $V$.

*Coordinates.* Send each [pair](../index.md) $(A,B)$ to the vector
$\mathbf 1_A-\mathbf 1_B$ in $[-1,1]^V$, extending affinely over
each simplex. The image consists of the points $x$ with
$$
\max_i x_i=1,\qquad \min_i x_i=-1,\qquad
\{i:x_i>0\}\in K,\qquad \{i:x_i<0\}\in K^*.
$$
Indeed, in a chain with positive barycentric weights the smallest
pair supplies both extreme values. The largest pair gives the two
strict sign sets.

Conversely, list the distinct positive values of $|x_i|$ as
$0<t_1<\cdots<t_r=1$ and set $t_0=0$. Take the pairs
$$
\bigl(\{i:x_i\ge t_j\},\{i:x_i\le -t_j\}\bigr)
\quad\text{with weights } t_j-t_{j-1}.
$$
They form a decreasing chain and recover $x$. This expression is
unique, since along a strictly decreasing chain a coordinate
contributes with one sign until it disappears, so the distinct
positive absolute values are exactly the successive partial sums
of the weights. The continuous bijection from the compact complex
to this Hausdorff subspace is a homeomorphism.

*Three equations.* Fix a point $x$ and partition $V$ into the
positive, negative and zero sets $U,L,Z$. The first two are nonempty
by the extreme values. Also $U\in K$ while $U\cup Z\notin K$ by
duality, so $Z$ is nonempty. Work in the open region where a vector
$y$ stays positive on $U$, negative on $L$, and satisfies $|y_i|<1$
on $Z$. Put
$$
\tau(y)=
\max_{\substack{E\subseteq Z\\ U\cup E\notin K}}
\ \min_{i\in E} y_i .
$$
The maximum runs over a nonempty finite family of nonempty sets.
The positive set of $y$ is a nonface precisely when $\tau(y)>0$.
The complement of the negative set is a nonface precisely when
$\tau(y)\ge 0$. Thus in this region the image is cut out by
$$
\max_{i\in U} y_i=1,\qquad
\min_{i\in L} y_i=-1,\qquad \tau(y)=0.
$$

*Charts.* In each block choose one index and subtract its coordinate
from all the others in that block. These $N-3$ differences are
coordinates. To invert, start with the chosen coordinates zero.
Translate each block by the unique constant making its equation
hold. Indeed each of the three functions increases by exactly the
constant added to its block and depends only on that block. These
translations depend continuously on the differences, since finite
maxima and minima are continuous. The differences for which the
reconstructed vector belongs to the open region therefore form
an open subset of $\mathbb R^{N-3}$. This gives a chart about $x$.

*Moving points.* In a chart, a closed ball about any point can be
chosen inside the chart. A homeomorphism fixing the boundary can
move its centre to any interior point by mapping the radial
segments linearly to the segments from that point to the same
boundary points. Extend by the identity outside the ball. Thus every
orbit is open, and [connectedness](connected.md) forces a single
orbit. Orthogonal transformations act transitively on the spheres
and on the lines representing $R$. The
[product of homogeneous spaces is homogeneous](../../../theorems/product-homogeneous.md).
$\blacksquare$
