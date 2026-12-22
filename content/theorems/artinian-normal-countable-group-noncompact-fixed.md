---
name: Fixed points in a noncompact normal Artinian space without isolated points
kind: implication
hypotheses: [artinian, normal, countably-compact, coherent,
  abelian-homeomorphism-group, countable-homeomorphism-group, ~compact, ~has-isolated-point]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.ArtinianSpace.normal_fixed_of_no_isolated
---
## Statement

Let $X$ be a noncompact [normal](../properties/normal.md)
[Artinian](../properties/artinian.md) space with no isolated points.
Suppose $X$ is [countably compact](../properties/countably-compact.md)
and [coherent](../properties/coherent.md), and has a countable abelian
homeomorphism group. Then $X$ has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

A [finite set](artinian-subsets-have-finite-cofinal-sets.md) has
closure $X$. Since each component is closed, the components meeting
this set cover $X$. At least one such component $C$ is noncompact.
The [Alexandrov property](artinian-implies-alexandrov.md) makes $C$
open and $X$ a P-space, so $C$ is
[ultraconnected](normal-p-space-ultraconnected-components.md).

There is a minimal nonempty open subset of $C$. It has at least
two points, and any two of them are indistinguishable. Swapping
two of them and fixing all other points gives a homeomorphism.
Every homeomorphism of $X$ commutes with this swap, so preserves
the pair and hence $C$.

The clopen subspace $C$ inherits Artinianity, countable compactness
and coherence. Every homeomorphism of $C$ extends by the identity,
so its homeomorphism group is countable. It has no focal point,
since an open set containing such a point would cover $C$.
Thus every homeomorphism of $X$ restricts to a homeomorphism
of $C$ [with a fixed point](artinian-ultraconnected-coherent-countable-group-fixed.md).
$\blacksquare$
