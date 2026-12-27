---
property: menger
value: false
when: [nonempty, polish, nowhere-locally-compact]
status: lean
lean: TopologyByExample.ThinDeletion.no_menger
---
Any Menger selection in the refinement works for covers of
$X$. The resulting Menger property of $X$ would
[pass to its countable-deletion refinement](../../countable-deletions/results/selections.md),
which [fails that property](../../countable-deletions/values/not-menger.md)
under these hypotheses. $\blacksquare$
