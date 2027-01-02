---
name: "Functionally Hausdorff, Second countable implies Submetrizable"
kind: implication
hypotheses: [functionally-hausdorff, second-countable]
conclusion: submetrizable
status: lean
lean: TopologyByExample.submetrizableSpace_of_secondCountableTopology_of_functionallyHausdorffSpace
---
## Statement

Every [functionally Hausdorff](../properties/functionally-hausdorff.md) [second countable](../properties/second-countable.md) space is [submetrizable](../properties/submetrizable.md).

## Proof

A countable base of a space is in particular a
[countable network](../properties/countable-network.md), and every
[functionally Hausdorff space with a countable network is submetrizable](functionally-hausdorff-countable-network-implies-submetrizable.md).
$\blacksquare$
