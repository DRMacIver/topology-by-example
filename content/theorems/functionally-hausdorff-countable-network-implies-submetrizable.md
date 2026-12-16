---
name: 'Countable networks and separating functions'
kind: implication
hypotheses: [functionally-hausdorff, countable-network]
conclusion: submetrizable
status: lean
lean: TopologyByExample.submetrizable_of_network
cross_ids:
  pi-base: [T000509]
---
## Statement

Every functionally Hausdorff space with a countable network is submetrizable.

## Proof

For every pair of network members that a continuous real function
maps to disjoint sets, choose one such function. This gives a countable
family separating points. Indeed, given distinct points, take a continuous
real function distinguishing them and disjoint open intervals about the
two values. Refine their inverse images by network members containing
the respective points. The function chosen for this pair also separates
the two points.

The joint evaluation map into a countable product of real lines is
therefore continuous and injective. It induces a coarser metrizable topology.
$\blacksquare$
