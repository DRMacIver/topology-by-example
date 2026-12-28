---
name: Crossed extensions fail the Baire property
kind: transfer
operator: crossed-extension
clauses:
  - [~result.baire]
status: lean
lean: TopologyByExample.CrossedExtension.not_baire
---
## Statement

The [crossed extension](../operators/crossed-extension.md) of any space fails the
[Baire property](../properties/baire.md).

## Proof

Give every root depth zero. As for the
[original crossed columns](../spaces/crossed-columns/baire.md), the columns
of depth at least $n$ form a nonempty open set $U_n$. It is open in
the extension and [dense](crossed-extension-hyperconnected.md).
Every label has finite depth and none of the $U_n$ meet $X$, so their
intersection is empty. $\blacksquare$
