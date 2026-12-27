---
name: 'Countable $\pi$-character upgrades Volterra to Baire in nodec spaces'
kind: implication
hypotheses: [countable-pi-character, nodec, volterra]
conclusion: baire
status: lean
lean: TopologyByExample.NodecSpace.baire_of_volterra
---
## Statement

Every [Volterra](../properties/volterra.md)
[nodec](../properties/nodec.md) space of
[countable $\pi$-character](../properties/countable-pi-character.md)
is [Baire](../properties/baire.md).

## Proof

Each nonempty open subspace $U$ is [nodec](subspace-nodec.md) and
[weakly Volterra](volterra-iff-open-weakly-volterra.md).
At a point of $U$, keep just the members of a countable local
$\pi$-base contained in $U$. These form a local $\pi$-base there
since every relatively open subset of $U$ is open in the whole space.
Consequently $U$ is of
[second category](nodec-countable-pi-character-weakly-volterra-imply-second-category.md).
Apply the [local Baire criterion](baire-of-open-second-category.md). $\blacksquare$
