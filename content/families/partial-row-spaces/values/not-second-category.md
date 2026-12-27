---
property: second-category
value: false
when: [dense, countable]
status: lean
lean: TopologyByExample.InitialRows.meagre
lean_proof: "not_not.mpr (TopologyByExample.InitialRows.meagre h_dense h_countable)"
---
For each full row $y\in D$ the set of its prefixes is closed,
since any disagreement with $y$ is witnessed by a one-bit test.
It has empty interior. Given any window, prescribe the opposite
of $y$ at an untested position to get a
[nonempty subwindow](../results/windows.md) missing the set.
Countably many such nowhere dense sets cover the space. $\blacksquare$
