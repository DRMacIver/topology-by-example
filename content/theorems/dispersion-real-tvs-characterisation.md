---
name: "Recognising the real line by a countable dispersion set"
kind: characterisation
hypotheses: [real-tvs-topology, nondegenerate, has-countable-dispersion-set]
spaces: [real-line]
status: lean
lean: TopologyByExample.VectorRecognition.line_of_dispersion
---
## Statement

A [nondegenerate](../properties/nondegenerate.md)
[real topological vector space](../properties/real-tvs-topology.md)
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is homeomorphic to the [real line](../spaces/real-line/index.md).

## Proof

Let $D$ be a countable dispersion set. If $v,w$ are independent, then
the lines $rw+\mathbb Rv$ for $r\in\mathbb R$ are pairwise disjoint.
Each is a nontrivial connected set, as the continuous image of the real
line, so each must meet $D$. This is impossible. Thus the vector space
has dimension one. Its topology cannot be indiscrete, since deleting a
countable set would leave a nontrivial indiscrete space. The closure
of zero is a proper vector subspace and therefore trivial. This makes
the topology Hausdorff, so it is the usual topology of the line. $\blacksquare$
