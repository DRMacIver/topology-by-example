---
name: "Almost hereditarily Lindelöf"
role: secondary
counted: false
lean: (TopologyByExample.AlmostHereditarilyLindelof X)
lean_invariant: TopologyByExample.AlmostHereditarilyLindelof.invariant
forms:
  adjective: "almost hereditarily Lindelöf"
  predicate: "is almost hereditarily Lindelöf"
  negation: "is not almost hereditarily Lindelöf"
  plural: "are almost hereditarily Lindelöf"
  plural_negation: "are not almost hereditarily Lindelöf"
---
## Definition

A space $X$ is **almost hereditarily Lindelöf** if every family
$\mathcal U$ of open sets has a countable subfamily $\mathcal V$ with
$$\bigcup\mathcal U\subseteq\bigcup_{V\in\mathcal V}\overline V.$$
The closures are taken in $X$.

## Motivation

The family may cover just part of the space. Taking open covers of the
whole space gives [almost Lindelöfness](almost-lindelof.md). Allowing
arbitrary unions also gives the
[countable chain condition](../theorems/almost-hereditarily-lindelof-implies-countable-chain-condition.md)
and, in a Hausdorff space, makes
[every point a $G_\delta$](../theorems/almost-hereditarily-lindelof-t2-imply-gdelta-points.md).
