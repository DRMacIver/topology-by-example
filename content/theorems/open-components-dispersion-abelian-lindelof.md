---
name: 'Lindelöfness under countable dispersion with open components and an abelian homeomorphism group'
kind: implication
hypotheses: [locally-lindelof, para-lindelof, has-countable-dispersion-set, open-components, abelian-homeomorphism-group]
conclusion: lindelof
status: lean
lean: TopologyByExample.DispersionNetwork.restricted
lean_proof: >-
  @TopologyByExample.DispersionNetwork.restricted X t h1 h2 h3 h4 (Or.inr (Or.inr h5))
---
## Statement

A [locally Lindelöf](../properties/locally-lindelof.md)
[para-Lindelöf](../properties/para-lindelof.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md),
[open components](../properties/open-components.md) and
[an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
is [Lindelöf](../properties/lindelof.md).

## Proof

There are [only finitely many clopen singletons](open-components-finite-clopen-singletons.md).
Apply the [criterion for countably many clopen singletons](open-components-clopen-singletons-lindelof.md).
$\blacksquare$
