---
name: 'A compact sequential Hausdorff space is Fréchet exactly when all its Hausdorff images have $\alpha_4$'
kind: general
concerns:
  properties: [alpha-4, compact, t2, sequential, frechet-urysohn, strongly-frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.frechet_iff_images_four
---
## Statement

For a compact sequential Hausdorff space $X$, the following are
equivalent.

1. $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).
2. Every Hausdorff continuous image of $X$ has
   [$\alpha_4$](../properties/alpha-4.md).

## Proof

*From Fréchet selection to images.* A compact Hausdorff
Fréchet–Urysohn space is
[strongly Fréchet–Urysohn](regular-countably-compact-frechet-urysohn-implies-strongly-frechet-urysohn.md).
A continuous surjection to a Hausdorff space is closed with compact
fibres. Thus [strong selection descends](strong-frechet-proper-images.md)
and [implies $\alpha_4$](strongly-frechet-urysohn-implies-alpha-4.md).

*From images to Fréchet selection.* For a convergent sequence
in $X$ collapse its range together with its limit to one point.
This set is compact and hence closed. Its collapse is Hausdorff.
Indeed any two distinct fibres have disjoint open neighbourhoods
by compactness. The quotient map is closed since saturation of a
closed set adds at most the closed set being collapsed. Removing
the saturation of each neighbourhood's complement gives disjoint
saturated open neighbourhoods of the two fibres.

By condition 2 the quotient has $\alpha_4$ at the collapsed
point. This local conclusion for each such quotient suffices
by the [paired diagonal criterion](alpha-paired-quotients.md)
and sequentiality to give strong Fréchet selection in $X$.
Constant rows then give ordinary Fréchet selection. $\blacksquare$

More generally a sequential Hausdorff space is strongly
Fréchet–Urysohn precisely when every
[proper image](alpha-paired-proper.md) has $\alpha_4$.
One direction again follows from preservation of strong selection,
the other by testing the same sequence quotients. If this
Hausdorff space is also regular and countably compact, ordinary
Fréchet selection is
[equivalent as well](regular-countably-compact-frechet-urysohn-implies-strongly-frechet-urysohn.md).
