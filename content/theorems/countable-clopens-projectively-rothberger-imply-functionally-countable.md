---
name: Projectively Rothberger spaces with countably many clopen sets
kind: implication
hypotheses: [countably-many-clopen-sets, projectively-rothberger]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.CountablyManyClopenSets.functionallyCountable
---
## Statement

A [projectively Rothberger](../properties/projectively-rothberger.md)
space with [countably many clopen sets](../properties/countably-many-clopen-sets.md)
is [functionally countable](../properties/functionally-countable.md).

## Proof

Every continuous real image is a
[$G_\delta$ subset of the real line](countable-clopens-real-images.md)
and therefore [Polish](../properties/polish.md). An uncountable
image would [contain a Cantor set](uncountable-polish-contains-cantor-set.md).
But the image is Rothberger, and
[a Rothberger Hausdorff space contains no Cantor set](t2-cantor-not-rothberger.md).
$\blacksquare$
