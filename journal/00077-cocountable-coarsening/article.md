Mark the north pole of the ordinary two-sphere. Keep every open set missing the
pole. Of the open sets containing it, keep just those with countable
complement. What becomes of the antipodal map?

Take the open southern hemisphere. Its inverse image is the northern
hemisphere, which contains the pole and misses uncountably many
points. The antipodal map has lost continuity.
In fact every continuous self-map moving the pole is constant.
So the sphere has gained the fixed-point property.

Yet every continuous map *into* the sphere from a metric space is
still continuous, and the change has admitted no new ones. This
includes every singular simplex and every homotopy between based
cubes. It even leaves the compact subsets exactly as they were.

The distinction comes down to countable closed sets. These all
remain closed. Suppose a sequence converges in the coarser topology
and fails to converge to the same point in the old one. In the old
sphere, pass to a subsequence staying away from the proposed limit,
then to a further subsequence converging to another point. Its range
together with that other point is a countable closed set. It contains infinitely many terms, yet its
complement is a neighbourhood of the proposed limit even in the
coarsening. The paper gives a version of this
argument that works even without metrizability or compactness.

Now take any finite open cover. One member covers the pole, leaving
only countably many points. Those can be covered by pairwise disjoint
open pieces subordinate to the cover and missing the pole. Putting
back the first member gives multiplicity at most two. The sphere
has covering dimension at most one and still has its top homology.
Try the same operation on the real projective plane and both the
fundamental group and first integral homology keep their order-two
torsion. Together these examples show why uniqueness of sequential
limits cannot replace weak Hausdorffness in the dimension theorem
of [the preceding paper](https://topologybyexample.com/journal/00076/).

How far can we go beyond sequences? Every continuous map from a
compact Hausdorff space into the altered sphere is continuous into
the ordinary sphere. To see this, test the image of each
closed neighbourhood against countable closed sets
in the sphere. Those images turn out to be closed. A finite
subcover argument then gives continuity.

This also answers a question of Damián Rafael Lattenero
in [Open Problem 7.1](https://arxiv.org/abs/2603.03228v6).
Identify the two ends and the zero of the extended real line
to form one point. At this point keep just the open neighbourhoods
with dense inverse image. Again the countable closed sets survive.
The resulting space, called the extended real line with reentry, is
$k_2$-Hausdorff. Two continuous maps into it from any compact
Hausdorff space have a closed coincidence set, since they are
continuous into the ordinary Hausdorff quotient. The same test
works for the altered sphere and projective plane. Even this
stronger separation condition allows both homological phenomena.

Lattenero also asks if a compact path connected space with unique
sequential limits can fail this test. Double the endpoint of the
ordinal interval $[0,\omega_1]$. The two copies give continuous
maps agreeing everywhere except at the last point, so their
coincidence set is not closed. A sequence converging to both
endpoints would eventually avoid both, leaving only countably many
smaller ordinals, bounded below $\omega_1$. Taking the cone gives paths
between any two points and preserves both uniqueness of sequential limits
and failure of the test. The cone was chosen in the solution of
TBE-OP-9391 directed by Deklan Webster.

What if we require countable complements at every point? On the
Hilbert cube every path survives. An arc would have to be an
embedded interval, and every Hausdorff subspace is now countable.
Can we still contract the entire space? Here the domain of the
homotopy has changed too. We give a test for joint continuity
and use it to explain the contraction in Evgenii Pavlov’s solution
to TBE-OP-11223, TBE-OP-11224, TBE-OP-11225 and TBE-OP-11226.
