---
name: 'Zero-dimensional targets on the ranked ideal space'
aliases: ['$C_p(X,\mathbb Z)$ on the ranked ideal space']
family: ranked-ideal-functions
hypothesis: [zero]
hypothesis_phrase: '$G$ has a clopen base'
order: 1
witness:
  G: 'ℤ'
example: 'the discrete integers as target, $G=\mathbb Z$'
example_name: '$C_p(X,\mathbb Z)$ on the ranked ideal space'
construction: base
lean:
  module: TopologyByExample.Spaces.IdealPointFunctionStudy
forms:
  subject: 'a pointwise function group with zero-dimensional target on the ranked ideal space'
---
## Definition

Take a nontrivial separable metrizable group with a clopen base as
target in the [pointwise function group](../../families/ranked-ideal-functions/index.md) on the
[ranked ideal space](../ranked-ideal-point/index.md) $X$. For the
discrete integers, a function is admissible precisely when it equals
its value at the added point off a small set.

## Description

The functions inherit a [clopen base](../../families/ranked-ideal-functions/values/zero-dimensional.md)
from the product. This is an
[ultraparacompact](../../families/ranked-ideal-functions/values/ultraparacompact.md) space
[without the D property](../../families/ranked-ideal-functions/values/not-van-douwen-d-space.md).
One can [move any ordered pair](../../families/ranked-ideal-functions/values/two-zero.md)
of distinct functions to any other such pair by a homeomorphism.
