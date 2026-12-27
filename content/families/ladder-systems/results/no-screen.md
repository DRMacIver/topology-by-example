---
name: 'An obstruction to pseudonormality'
order: 21
status: lean
lean: TopologyByExample.LadderSystems.Data.Maximal.not_pseudonormal
---
## Statement

A [maximal](maximality.md) system with infinitely many tips
does not give a pseudonormal space.

## Proof

Take countably infinitely many tips and choose
[disjoint tails](countable.md) for their ladders.
Suppose there is a [screen](pseudonormality.md) for this set of
tips. Shorten the disjoint tails further to lie inside the tails
of the screen. Choose one node on each resulting tail.

Any chosen ladder meets this infinite set in only finitely many
nodes, since its shortened tail contains just the node chosen
there. Every other ladder has a tail missing all the selected
nodes by the screen. This contradicts maximality. $\blacksquare$
