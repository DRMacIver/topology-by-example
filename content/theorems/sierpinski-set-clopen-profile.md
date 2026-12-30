---
name: 'A hereditarily paracompact extremally disconnected space from a Sierpiński set'
kind: general
axioms: [exists-sierpinski-set]
concerns:
  properties: [countable-extent, extremally-disconnected, hereditarily-paracompact, t2, rothberger, projectively-rothberger, countable-sets-closed, baire, hereditarily-lindelof, hurewicz]
status: lean
lean: TopologyByExample.BooleanSierpinski.of_sierpinski
references:
  - {source: tall-1976-density-topology, locator: "Theorem 4.2, p. 281, and p. 282", note: "Sierpiński sets as hereditarily Lindelöf subspaces of the density topology and of Scheinberg's extremally disconnected enlargement"}
  - {source: just-miller-scheepers-szeptycki-1995, locator: "Theorem 2.10, p. 13 of the preprint", note: "Sierpiński sets of reals with the usual topology satisfy S₁(Γ,Γ) but are not Rothberger"}
---
## Statement

Assume the [existence of a Sierpiński set](../axioms/exists-sierpinski-set.md).
There is an uncountable [Hausdorff](../properties/t2.md)
[extremally disconnected](../properties/extremally-disconnected.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
space of [countable extent](../properties/countable-extent.md)
which is not [Rothberger](../properties/rothberger.md).

It can be taken [submetrizable](../properties/submetrizable.md),
[Baire](../properties/baire.md), with no isolated points, with
every countable set closed and every nowhere dense set closed.
Every subspace is Hurewicz, yet the space fails even
[projective Rothberger selection](../properties/projectively-rothberger.md).

## Proof

Take an uncountable bounded part $S$ of a Sierpiński set and its
[measure refinement](measure-traces-closures.md). The
[existence argument](measure-traces-sierpinski-set.md) gives
countable extent, and the
[classification](measure-traces-classification.md) gives the
hereditary Hurewicz and hereditary Lindelöf properties. The base
is clopen, so [hereditary paracompactness follows](hereditarily-lindelof-regular-implies-hereditarily-paracompact.md).

The [category calculation](measure-traces-null.md) gives the
other local properties. Every nonempty open set has positive outer
measure, which excludes isolated points. Projection onto the ordinary
real coordinates is a continuous injection, giving submetrizability
and Hausdorffness.

The projected set still has positive outer measure. It cannot be
Rothberger by the [null image theorem](rothberger-null-continuous-images.md)
applied to its inclusion into the line. This also rules out the
[Rothberger property of the refinement](rothberger-implies-projectively-rothberger.md). $\blacksquare$
