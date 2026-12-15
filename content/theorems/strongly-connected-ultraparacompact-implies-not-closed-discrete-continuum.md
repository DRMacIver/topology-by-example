---
name: A space that is strongly connected and ultraparacompact has no closed discrete subset of cardinality $\mathfrak{c}$
kind: implication
hypotheses:
- strongly-connected
- ultraparacompact
conclusion: ~closed-discrete-continuum
status: lean
lean: TopologyByExample.ForbiddenTriples.T063
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T063 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is strongly connected](../properties/strongly-connected.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [has no closed discrete subset of cardinality $\mathfrak{c}$](../properties/closed-discrete-continuum.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is pseudocompact](strongly-connected-implies-pseudocompact.md). It follows that $X$ [is limit point compact](normal-pseudocompact-implies-limit-point-compact.md) and [has countable extent](limit-point-compact-implies-countable-extent.md).

Thus $X$ [has no closed discrete subset of cardinality $\mathfrak{c}$](closed-discrete-continuum-implies-not-countable-extent.md). $\blacksquare$

## Examples

* [The uncountable particular point topology](../spaces/particular-point-uncountable/index.md) has a closed discrete subset of cardinality $\mathfrak{c}$ and is strongly connected.
* [The Michael line](../spaces/michael-line/index.md) has a closed discrete subset of cardinality $\mathfrak{c}$ and is ultraparacompact.
* [The empty space](../spaces/empty-space/index.md) is strongly connected and is ultraparacompact.
