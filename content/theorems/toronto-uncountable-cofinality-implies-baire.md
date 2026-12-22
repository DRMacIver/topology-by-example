---
name: The Baire property for Toronto spaces of uncountable cofinality
kind: general
concerns:
  properties: [toronto, baire, has-isolated-point]
status: lean
lean: TopologyByExample.TorontoCategory.baire
---
## Statement

Let $X$ be a [Toronto space](../properties/toronto.md). If $|X|$ has
uncountable cofinality, then $X$ is [Baire](../properties/baire.md).

## Proof

If $X$ has an isolated point, its isolated points
[are dense](toronto-isolates-dense.md). Every dense set contains all
of them, so any intersection of dense sets is dense.

Otherwise [each proper closed set](toronto-small-closed.md) has
cardinality less than $|X|$. It follows that every nonempty open set
has cardinality $|X|$. Given countably many dense open sets, the union
of their complements still has cardinality less than $|X|$ by the
cofinality hypothesis. It cannot contain a nonempty open set, so the
intersection of the dense open sets is dense. $\blacksquare$
