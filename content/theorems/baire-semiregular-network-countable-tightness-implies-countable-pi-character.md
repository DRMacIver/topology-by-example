---
name: Countable π-character in countably tight semiregular Baire spaces with a σ-locally finite network
kind: implication
hypotheses: [baire, semiregular, sigma-locally-finite-network, countable-tightness]
conclusion: countable-pi-character
status: lean
lean: TopologyByExample.NetworkPiCharacter.countablePiCharacter
---
## Statement

Every [semiregular](../properties/semiregular.md)
[Baire space](../properties/baire.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md) and
[countable tightness](../properties/countable-tightness.md) has
[countable π-character](../properties/countable-pi-character.md).

## Proof

The points with a countable neighbourhood base
[form a dense set](baire-semiregular-network-dense-countable-character.md).
By countable tightness,
[their bases supply countable local π-bases at every point](countable-tightness-dense-countable-character.md).
$\blacksquare$
