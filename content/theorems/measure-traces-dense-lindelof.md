---
name: 'Dense Lindelöf subspaces detect Sierpiński sets'
kind: general
concerns:
  properties: [lindelof, hereditarily-lindelof, hurewicz, countable-extent, separable]
status: lean
lean: TopologyByExample.MeasureInterval.lindelof_tests
references:
  - {source: tall-1976-density-topology, locator: "Theorem 4.2, p. 281", note: "hereditarily Lindelöf subspaces of the density topology are Sierpiński sets"}
---
## Statement

Fix the [measure refinement](measure-traces-closures.md) $X$ of any
Lebesgue measurable set of positive finite measure.
The following are equivalent.

1. A [Sierpiński set](../axioms/exists-sierpinski-set.md) exists.
2. $X$ has a dense subspace all of whose subspaces are
   [Hurewicz](../properties/hurewicz.md).
3. $X$ has a dense [Lindelöf](../properties/lindelof.md) subspace.
4. $X$ has an uncountable subspace of
   [countable extent](../properties/countable-extent.md).

## Proof

*From a Sierpiński set to a dense subspace.* A Sierpiński set $A$
has positive outer measure, since otherwise it would meet the null
set $A$ uncountably. The set $D=X\cap(A+\mathbb Q)$ is therefore
[dense](measure-traces-rational-translates.md). Each rational
translate of $A$ meets each null set countably by translation
invariance of nullity. Thus $D$ has the same intersection property.
The [subspace classification](measure-traces-classification.md)
gives the hereditary Hurewicz property.

*From selection to countable extent.* A Hurewicz space is Lindelöf.
Every dense subspace of $X$ is uncountable since it has
[full outer measure](measure-traces-full-outer-measure.md).
A dense Lindelöf subspace therefore gives the fourth condition by
[countable extent of Lindelöf spaces](lindelof-implies-countable-extent.md).

*From countable extent to a Sierpiński set.* By the same
[subspace classification](measure-traces-classification.md)
any such uncountable subspace, viewed as a set of real numbers,
is itself a Sierpiński set. $\blacksquare$
