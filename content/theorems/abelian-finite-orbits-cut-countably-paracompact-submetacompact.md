---
name: Fixed cut points under countable paracompactness and submetacompactness
kind: implication
hypotheses: [locally-connected, path-connected, finitely-many-orbits, abelian-homeomorphism-group, has-cut-point, nowhere-locally-compact, countably-paracompact, submetacompact]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.OrbitIntervals.fixedPoint_of_compactClosure
lean_proof: >-
  TopologyByExample.OrbitIntervals.fixedPoint_of_compactClosure
  (fun _ hk ↦ TopologyByExample.CountablyParacompactSpace.compactClosure_of_submeta hk)
---
## Statement

Let $X$ be [locally connected](../properties/locally-connected.md),
[path connected](../properties/path-connected.md),
[nowhere locally compact](../properties/nowhere-locally-compact.md),
[countably paracompact](../properties/countably-paracompact.md) and
[submetacompact](../properties/submetacompact.md). Suppose the
[homeomorphism group is abelian](../properties/abelian-homeomorphism-group.md)
and has [finitely many orbits](../properties/finitely-many-orbits.md).
If $X$ has [a cut point](../properties/has-cut-point.md), it has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

In a countably paracompact space every compact set has
[countably compact closure](countably-paracompact-compact-closure-countably-compact.md).
The closure inherits submetacompactness as a closed subspace,
so it is [compact](countably-compact-submetacompact-implies-compact.md).

Suppose a homeomorphism moves a cut point $a$. Take $b,D$ from the
[interval lemma](dense-translates-of-a-moving-cut-point.md). A path
from $a$ to $b$ meets every separating translate supplied by the lemma.
Its compact image therefore has closure containing the nonempty open
set $D$. This contradicts nowhere local compactness, since the closure
is compact. Thus every homeomorphism fixes $a$. $\blacksquare$
