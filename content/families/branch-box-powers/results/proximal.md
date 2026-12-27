---
name: 'Eventual constancy in the proximal game'
order: 1
status: lean
lean: TopologyByExample.BranchBox.Letter.stabilizes
references:
  - source: qagt-v32n2-p79-nyikos
    locator: 'Definition 1.3, pp. 81–82'
---
## Statement

On the alphabet, playing $E(n,\varnothing)$ in inning $n$ forces
every legal sequence of replies to become constant.

## Proof

The entourages decrease, and each is an equivalence relation.
Thus even four successive steps in one entourage have the effect
of a single step. The level of the first letter played is
preserved throughout. Once $n$ exceeds this level, each move
must repeat the preceding letter. This wins the
[proximal game](../../../properties/proximal.md) by convergence.
$\blacksquare$
