---
name: 'The two transversal dichotomies vary independently when $\alpha_4$ fails'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy]
  spaces: [sequential-fan, star-branch-space, tagged-level-space]
status: lean
lean: TopologyByExample.Alpha.Transversal.Profile.empty
---
## Statement

Each of the four assignments of truth values to the
[full](../properties/full-transversal-dichotomy.md) and
[partial](../properties/partial-transversal-dichotomy.md)
transversal dichotomies occurs at a point at which all five
conditions [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and
[$\alpha_4$](../properties/alpha-4.md) fail.

## Proof

We first realise both choices for the partial dichotomy while
retaining the full one. In each case
[failure of $\alpha_4$ rules out the other four $\alpha$-conditions](alpha-profile-point.md).

*Both dichotomies.* The [sequential fan](../spaces/sequential-fan/index.md)
[has a countable $k$-network](../spaces/sequential-fan/countable-k-network.md).
In particular it locally has one, taking the whole fan as a
neighbourhood at every point. This gives both the
[full dichotomy](locally-countable-k-network-implies-full-transversal-dichotomy.md)
and the [partial dichotomy](locally-countable-k-network-implies-partial-transversal-dichotomy.md).
At the vertex the spines [witness failure of $\alpha_4$](../spaces/sequential-fan/alpha-4.md).

*Only the full dichotomy.* The [space of stars and branches](../spaces/star-branch-space/index.md)
[satisfies the full dichotomy](../spaces/star-branch-space/full-transversal-dichotomy.md).
Following a branch through any thinning of the stars shows that
[the partial dichotomy fails at the root](../spaces/star-branch-space/partial-transversal-dichotomy.md).
The stars at the one-letter words
[witness failure of $\alpha_4$ there](../spaces/star-branch-space/alpha-4.md).

*The other two choices.* At each of these two points $\alpha_2$
fails. Combining each point in turn with the distinguished point
of the tagged level space [makes the full dichotomy fail](transversal-drop-full.md)
while preserving the other six truth values. This gives a point
satisfying only the partial dichotomy and one satisfying neither.
$\blacksquare$

The same four choices occur for whole spaces. Indeed, in the two
starting spaces and the [tagged level space](../spaces/tagged-level-space/index.md),
every point other than the one used is isolated. In each union of
two axes a point outside their intersection differs from it in
one coordinate. That coordinate is isolated in its factor, and the
cylinder over its singleton meets the axes in just that point.
Thus every other point is isolated. All seven conditions hold at
an isolated point since no countably infinite set converges there.
The distinguished point therefore determines the seven global
truth values. $\blacksquare$
