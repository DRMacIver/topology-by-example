---
name: A space that is countable and zero-dimensional is ultranormal
kind: implication
hypotheses:
- countable
- zero-dimensional
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T786
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T786 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is countable](../properties/countable.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is Lindelöf](countable-implies-lindelof.md) and [is ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md). Thus $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md). $\blacksquare$

## Examples

* [Jia's countable dcpo](../spaces/jia-dcpo/index.md) is countable and is not ultranormal.
* [The space of rational numbers](../spaces/rationals/index.md) is countable and is zero-dimensional.
* [Novak's space](../spaces/novak-space/index.md) is not ultranormal and is zero-dimensional.
