---
name: A space that admits a topological group structure and is countable is ultranormal
kind: implication
hypotheses:
- admits-topological-group-structure
- countable
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T302
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T302 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [admits a topological group structure](../properties/admits-topological-group-structure.md) and [is countable](../properties/countable.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is completely regular](admits-group-implies-completely-regular.md), [is zero-dimensional](countable-completely-regular-implies-zero-dimensional.md), and [is Lindelöf](countable-implies-lindelof.md). It follows that $X$ [is ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md).

Thus $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) admits a topological group structure and is countable.
* [The circle](../spaces/circle/index.md) admits a topological group structure and is not ultranormal.
* [Jia's countable dcpo](../spaces/jia-dcpo/index.md) is countable and is not ultranormal.
