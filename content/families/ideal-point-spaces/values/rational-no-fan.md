---
property: countable-fan-tightness
value: false
status: lean
lean: TopologyByExample.IdealPoint.System.Relabel.rational_no_fan
lean_proof: 'TopologyByExample.IdealPoint.System.Relabel.rational_no_fan h_rational'
when: [rational]
---
Take the punctured rational intervals $0<|q|<1/(n+1)$. Each is positive. Any union of finite choices is locally finite away from zero and omits zero. Hence it is [nowhere dense](../results/locally-finite.md) and its closure in the extension misses $p$. $\blacksquare$
