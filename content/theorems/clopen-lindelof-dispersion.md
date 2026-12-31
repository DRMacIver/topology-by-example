---
name: 'Separating off a totally disconnected clopen subspace'
kind: general
concerns:
  properties: [locally-lindelof, para-lindelof, has-countable-dispersion-set, totally-disconnected]
status: lean
lean: TopologyByExample.DispersionNetwork.split
---
## Statement

A [locally Lindelöf](../properties/locally-lindelof.md)
[para-Lindelöf](../properties/para-lindelof.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
has a clopen Lindelöf subspace whose complement is
[totally disconnected](../properties/totally-disconnected.md).

## Proof

[Enclose the dispersion set](countable-set-clopen-lindelof.md) in a
clopen Lindelöf subspace. Its complement lies in the complement of the
dispersion set and hence is totally disconnected. $\blacksquare$
