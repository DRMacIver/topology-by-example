---
name: 'Nonseparable path-connected ordered spaces'
kind: characterisation
hypotheses: [path-connected, linearly-orderable, ~separable]
spaces: [long-ray, long-line, open-long-ray]
status: lean
lean: TopologyByExample.LongRecognition.trichotomyOfOrder
---
## Statement

Every nonseparable path-connected linearly orderable space is homeomorphic
to the [long ray](../spaces/long-ray/index.md), the [long line](../spaces/long-line/index.md)
or the [open long ray](../spaces/open-long-ray/index.md).

## Proof

*Bounded intervals.* Fix a compatible linear order on $X$. By connectedness it is densely
ordered and every nonempty bounded set has a supremum and an infimum.
Every nondegenerate bounded closed interval $[a,b]$ is order-isomorphic
to $[0,1]$. Indeed a path from $a$ to $b$ covers the interval, so the
image of a countable dense subset of its domain meets every open interval
between $a$ and $b$. An order isomorphism between a countable order-dense
subset of $(a,b)$ and the rationals in $(0,1)$ extends to the closed
intervals by taking cuts. The same holds in the long ray $L$.

*Matching the rays.* Call a ray without a greatest point long if every
countable subset is bounded above in the ray, and short otherwise.
Suppose $X$ has no greatest point. Fix $a\in X$ and match an initial
segment of $[a,\infty)$ with an initial segment of $L$ by an order
isomorphism. Start by matching $a$ to the least point of $L$. Unions of
chains of such matchings are matchings, so choose a maximal one by
Zorn's lemma. Its two segments cannot both be bounded. Otherwise their
suprema would be either both included or both omitted. Match these
suprema and extend across a nondegenerate closed interval on each side
using the preceding paragraph.

Every countable subset of $L$ is bounded, since its ordinal coordinates
have countable supremum. A bounded segment of $X$ has a countable cofinal
subset by the interval description, adding its greatest point if needed.
Such a segment cannot match all of $L$. Thus the entire ray $[a,\infty)$
is matched. If every countable subset of $X$ is bounded above, the image
must be all of $L$, since a bounded initial segment of $L$ also has a
countable cofinal subset. Otherwise the image is a bounded initial segment
without a greatest point and is therefore order-isomorphic to $[0,1)$.

*Joining the ends.* The same argument applies in the reverse order. If both directions
admitted countable cofinal sets, taking all intervals with endpoints
in these two sets would cover $X$ by countably many separable subspaces.
Thus, reversing the order if necessary, every ray $[a,\infty)$ is long
and there is no greatest point. If $X$ has a least point, this gives
$L$ itself. Otherwise split at any point. If the left-hand ray is long
too, the two rays meet at their endpoints as in the long line. If it is
short, the two rays meet as in $L$ with its least point removed. Indeed
the latter space has a countable coinitial set in its first real interval.
In either case the order isomorphisms on the two rays agree at the
splitting point and give an order isomorphism of the whole space. $\blacksquare$
