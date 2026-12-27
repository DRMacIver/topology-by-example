---
property: ultrametrizable
value: true
status: lean
lean: TopologyByExample.BranchBox.ultra
lean_proof: 'TopologyByExample.BranchBox.ultra h_countable'
when: [countable]
---
List the basic equivalence relations as a sequence, repeating
terms if necessary. Send each point to its sequence of classes,
taking the class sets discrete. Each component is continuous by
[clopenness](zero-dimensional.md), and the classes separate
points and give the original topology.

Give equal sequences distance zero and distinct sequences distance
$2^{-n}$ for their first index $n$ of disagreement. This is symmetric
and positive on distinct sequences. Agreement through a given index
is transitive, which gives the strong triangle inequality. The balls
are initial cylinders, so pulling this ultrametric back gives the
required topology. $\blacksquare$
