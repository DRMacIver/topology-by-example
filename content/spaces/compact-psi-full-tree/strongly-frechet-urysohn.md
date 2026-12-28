---
value: true
status: lean
lean: TopologyByExample.PsiPartitions.FullTree.compact_stronglyFrechet
---
## Proof

Label each tip of the Ψ-space by its infinite binary branch. For a natural
number coding a finite string, choose as label any infinite extension
of that string. Give any unused natural numbers pairwise distinct labels.
This defines a continuous map to Cantor space. Indeed, along a branch
the labels of its longer and longer prefixes agree with the branch on
arbitrarily long initial segments.

Each fibre is closed. It lies in the compact set consisting of a branch's
prefixes and its tip, together with at most one unused natural number,
so it is compact. The Ψ-space is first-countable, since the tips have
countably many finite deletions and the other points are isolated. It is
[locally compact](../../families/psi-spaces/values/compact-open-basis.md)
and [Hausdorff](../../families/psi-spaces/values/t2.md). Apply the
[compact fibre criterion](../../theorems/one-point-compactification-strongly-frechet-compact-fibres.md).
$\blacksquare$
