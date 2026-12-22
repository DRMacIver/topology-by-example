---
name: Locally connected cut-point spaces are semiregular
kind: implication
hypotheses: [cut-point-space, locally-connected]
conclusion: semiregular
status: lean
lean: TopologyByExample.CutPointSpace.semiregular_of_locallyConnected
---
## Statement

A [locally connected](../properties/locally-connected.md)
[cut-point space](../properties/cut-point-space.md) is
[semiregular](../properties/semiregular.md).

## Proof

Connected open sets form a basis. Each
[contains the interior of its closure](cut-point-interior-closure.md),
so each is regular open. $\blacksquare$
