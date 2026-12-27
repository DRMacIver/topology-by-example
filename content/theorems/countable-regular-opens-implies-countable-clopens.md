---
name: "Clopen sets in a countable regular open algebra"
kind: implication
hypotheses: [countably-many-regular-open-sets]
conclusion: countably-many-clopen-sets
status: lean
lean: TopologyByExample.CountablyManyClopenSets.of_regularOpens
---
## Statement

A space with [countably many regular open sets](../properties/countably-many-regular-open-sets.md)
has [countably many clopen sets](../properties/countably-many-clopen-sets.md).

## Proof

A clopen set coincides with its closure and with its interior. It is
therefore regular open. $\blacksquare$
