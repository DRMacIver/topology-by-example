---
name: Countability of all metrizable images
kind: general
concerns: {properties: [functionally-countable, metrizable, submetrizable]}
status: lean
lean: TopologyByExample.FunctionallyCountable.submetrizable_image
---
## Statement

Every continuous image of a [functionally countable](../properties/functionally-countable.md) space in a
[submetrizable](../properties/submetrizable.md) space is countable.
In particular, functional countability is equivalent to countability
of every [metrizable](../properties/metrizable.md) continuous image.

## Proof

First let $Y$ be a metrizable continuous image. It is
[functionally countable](functionally-countable-continuous-images.md)
and normal, hence [has countable extent](functionally-countable-normal-implies-countable-extent.md).
Metrizability gives [paracompactness](metrizable-implies-paracompact.md),
therefore [metacompactness](paracompact-implies-metacompact.md) and the
[meta-Lindelöf property](metacompact-implies-meta-lindelof.md).
Since $Y$ is $T_1$, it follows that
[$Y$ is Lindelöf](countable-extent-t1-meta-lindelof-implies-lindelof.md)
and hence [separable](lindelof-metrizable-implies-separable.md).
The [real image criterion](countable-real-images-metrizable.md)
now gives countability of $Y$.

For a submetrizable target, replace the topology by a coarser metrizable
one. The map stays continuous and its range is unchanged.
Conversely, the real line itself is metrizable. $\blacksquare$
