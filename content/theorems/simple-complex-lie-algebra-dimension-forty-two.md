---
name: A simple complex Lie algebra cannot have dimension forty-two
kind: general
status: lean
lean: TopologyByExample.RootCount.finrank_ne_forty_two
---
## Statement

A finite-dimensional simple complex Lie algebra has dimension different
from $42$. Here *simple* means nonabelian with no nonzero proper ideals.

## Proof

Suppose the dimension is $42$. In the root decomposition relative to a
Cartan subalgebra of dimension $r$, the nonzero weights form a reduced
irreducible crystallographic root system $\Phi$ of rank $r$. Each root
space has dimension one. Thus
$$
42=r+|\Phi|.
$$
We establish a lower bound on $|\Phi|$ and a divisibility condition
that force $r=2$, then rule out rank two.

Use the real Euclidean span of $\Phi$, with inner product $(\, ,\, )$.
For each root $\alpha$, its reflection
$s_\alpha x=x-\langle x,\alpha^\vee\rangle\alpha$ preserves $\Phi$, where
$\langle x,\alpha^\vee\rangle=2(x,\alpha)/(\alpha,\alpha)$.
Pairings between roots and coroots are integers. A base $\Delta$ of
simple roots is a basis in which each root has integral coefficients
all of one sign. Distinct simple roots have nonpositive inner product.

*The lower bound.* Join two distinct simple roots when they are not
orthogonal. The graph is connected. Otherwise the span of a component
would be invariant under the simple reflections, hence under all
reflections since the simple ones generate the reflection group. This
contradicts irreducibility.

There are at least $r(r+1)/2$ nonempty connected subsets of $\Delta$.
Indeed order the vertices by starting at any vertex and successively
adjoining a neighbour of the current set. For every $k$ repeat this
construction within the first $k$ vertices, starting at vertex $k$.
The $k$ resulting nonempty prefixes are connected subsets whose last
vertex in the original order is $k$. Different $k$ give disjoint lists.

The sum over each such subset is a root. In the growth order, each
new simple root has strictly negative inner product with the preceding
sum. If two roots $\alpha,\beta$ have negative inner product and are
not opposite, then $\alpha+\beta$ is a root. Indeed the two coroot
pairings are negative integers whose product is strictly less than four
by Cauchy–Schwarz, since a reduced system has no proportional roots
other than opposites or equal roots. One pairing is $-1$, so a reflection
gives the sum. In the growth order the roots cannot be opposite by the
basis expansion. Different subsets give different sums, all positive.
Taking their negatives too gives $|\Phi|\ge r(r+1)$.

*Divisibility.* For each root put
$P_\alpha x=\langle x,\alpha^\vee\rangle\alpha$ and let
$D=\sum_{\alpha>0}P_\alpha$. Since $P_{-\alpha}=P_\alpha$, twice $D$
is the sum over all roots. Each reflection permutes the terms by
conjugation, so $D$ commutes with it. In particular $D$ preserves the
one-dimensional $-1$ eigenspace of a simple reflection. Thus
$D\alpha=c\alpha$ for some simple root $\alpha$. The $c$-eigenspace of
$D$ is invariant under every reflection and is nonzero, so it is the
whole space. The matrix of $D$ in the simple basis has integral entries
by the integrality of root coefficients and of the pairings. Therefore
$c$ is an integer. Each $P_\alpha$ has trace two, giving
$r c=\operatorname{tr}D=|\Phi|$.

*Rank two.* The rank is positive and even since roots occur in opposite
pairs. The lower bound gives $r(r+2)\le42$, so $r$ is two or four.
Since $r$ divides $|\Phi|$, it divides $42$, ruling out four.

Suppose first that every pairing is between $-2$ and $2$. A root is
determined by its pairings with the two simple coroots since they span
the dual. There are at most $5^2=25$ possible pairs.

Otherwise some pairing has absolute value three, since the product of
the two pairings lies between zero and three for nonproportional roots
and either pairing is then zero if the other is zero.
The angle $\theta$ between any two distinct nonopposite roots satisfies
$$
4\cos^2\theta
=\langle\alpha,\beta^\vee\rangle\langle\beta,\alpha^\vee\rangle
\in\{0,1,2,3\}.
$$
Distinct root directions are therefore at least $\pi/6$ apart, with
equality for the pair giving three after changing a sign if necessary.
The two corresponding reflections generate a rotation through $\pi/3$,
giving twelve equally spaced root directions from this pair. There is
room for no others, and reducedness gives one root per ray.
Both cases contradict $|\Phi|=40$. $\blacksquare$
