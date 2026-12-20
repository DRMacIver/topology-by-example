---
name: A countable Fréchet–Urysohn Boolean group without a countable local base under CH
kind: general
status: lean
axioms: [ch]
lean: TopologyByExample.GammaPair.exists_boolean
concerns:
  properties: [countable, admits-topological-group-structure, t2, frechet-urysohn, first-countable]
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). There is a countably
infinite [Hausdorff](../properties/t2.md)
[topological group](../properties/admits-topological-group-structure.md)
in which $g+g=0$ for every $g$, which is
[Fréchet–Urysohn](../properties/frechet-urysohn.md) but has no countable
local base at zero.

## Proof

Under CH there is a [$\gamma$-subspace of Cantor space of size
$\mathfrak p$](gamma-cardinal-p-under-ch.md). Since $\mathfrak p\geq\aleph_1$,
we can apply the [Boolean group construction](gamma-boolean-group.md)
to this subspace. Translations carry local bases at zero to local bases
at every point, so the failure of [first countability](../properties/first-countable.md)
already occurs at zero. $\blacksquare$
