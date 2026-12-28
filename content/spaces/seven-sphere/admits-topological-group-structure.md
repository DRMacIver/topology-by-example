---
value: false
status: lean
lean: TopologyByExample.SevenSphere.sphere_not_group
---
Suppose $G$ is a topological group with underlying space $S^7$. We show
that its Lie algebra would have dimension seven and a nondegenerate
Killing form, which is impossible.

*The dimension is seven.* The [compact](compact.md) [CW-complex](cw-complex.md)
$S^7$ is [finite-dimensional](../../theorems/cw-complex-compact-implies-finite-dimensional.md).
It is locally Euclidean by stereographic projection, hence locally connected.
Consequently $G$ has a
[faithful finite-dimensional unitary representation](../../theorems/compact-group-faithful-unitary-representation.md).
By compactness the representation identifies $G$ with a closed subgroup
of $U(n)$. The closed subgroup theorem gives a Lie algebra $\mathfrak g$
of skew-Hermitian matrices whose exponential is a homeomorphism near zero
onto a neighbourhood of the identity. Comparing this chart with stereographic
projection gives $\dim_{\mathbb R}\mathfrak g=7$ by invariance of dimension.

*There are no nontrivial continuous characters.* Any continuous homomorphism
$\chi:G\to\mathbb C^\times$ lifts to a continuous function $f:G\to\mathbb C$
under the exponential with $f(1)=0$, by [simple connectivity](simply-connected.md).
The function $f(xy)-f(x)-f(y)$ takes values in $2\pi i\mathbb Z$ on the
connected space $G\times G$ and vanishes at $(1,1)$. Thus $f(x^m)=mf(x)$
for every positive integer $m$. Compactness bounds $f$, so $f=0$.

*The centre of $\mathfrak g$ is zero.* A central matrix $X$ commutes with
every exponential, hence with all of $G$ since a neighbourhood of the
identity generates a connected group. If $X\ne0$, it has a nonzero eigenvalue
$i r$ with $r$ real. Its eigenspace is invariant under $G$. Taking the
determinant there gives a continuous character whose value at $\exp(tX)$
is $\exp(i r k t)$, where $k>0$ is the dimension of the eigenspace.
This contradicts the preceding step.

*The Killing form is nondegenerate.* On $\mathfrak g$ the inner product
$-\operatorname{Re}\operatorname{tr}(XY)$ makes every operator
$\operatorname{ad}_X:Y\mapsto XY-YX$ skew-adjoint by cyclicity of trace.
For $X\ne0$ this operator is nonzero, so
$\operatorname{tr}(\operatorname{ad}_X^2)<0$. Thus the Killing form
$(X,Y)\mapsto\operatorname{tr}(\operatorname{ad}_X\operatorname{ad}_Y)$
is negative definite.

*The roots rule out dimension seven.* The complexification is semisimple
by Cartan's criterion. In its root decomposition relative to a Cartan
subalgebra of dimension $\ell$, the nonzero roots form a reduced root
system $\Phi$ spanning the dual of that subalgebra, and each root space has
dimension one. Therefore
$$
7=\ell+|\Phi|,\qquad |\Phi|\ge 2\ell,
$$
since a basis of roots and their negatives are distinct. Roots occur in
opposite pairs, so $\ell$ is odd and must be one. A reduced root system
of rank one consists of a single opposite pair, giving dimension three,
a contradiction. $\blacksquare$
