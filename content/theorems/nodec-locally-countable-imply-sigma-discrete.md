---
name: Locally countable nodec spaces are σ-discrete
kind: implication
hypotheses: [nodec, locally-countable]
conclusion: sigma-discrete
status: lean
lean: TopologyByExample.NodecSpace.sigmaDiscrete_of_locallyCountable
---
## Statement

Every [locally countable](../properties/locally-countable.md)
[nodec](../properties/nodec.md) space is
[σ-discrete](../properties/sigma-discrete.md).

## Proof

Choose a maximal family of pairwise disjoint countable open sets
by Zorn's lemma, taking unions along chains of families. Its union
is dense, since every nonempty open set contains a nonempty
countable open set. The complement of the union is nowhere dense
and hence [discrete](nodec-iff-nowhere-dense-discrete.md).

Number the points in each member of the family by distinct natural
numbers. The points assigned any one number form a discrete set,
since each lies in an open member containing no other point with
that number. Together with the complement these sets give the cover.
$\blacksquare$
