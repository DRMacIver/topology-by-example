---
name: 'Point selections for countable deletions'
order: 28
status: lean
lean: TopologyByExample.ThinDeletion.selection_iff
---
## Statement

For each of the Menger and Rothberger properties,
$X_{\aleph_0}$ has the property if and only if $X$ does.

## Proof

*From $X$ to the refinement.* The property passes to the
[countable-deletion refinement](../../countable-deletions/results/selections.md)
in which all countable deletions are allowed. Every sequence of
open covers of $X_{\aleph_0}$ is also such a sequence for that
finer topology. The same selections work.

*From the refinement to $X$.* Each original open cover is an
open cover in the refinement, so the same argument works again. $\blacksquare$
