---
name: 'Connected para-Lindelöf spaces with compact neighbourhoods'
kind: implication
hypotheses: [weakly-locally-compact, para-lindelof, connected]
conclusion: lindelof
status: lean
lean: TopologyByExample.CompactHausdorff.lindelof_of_para_connected
cross_ids:
  pi-base: [T000698]
---
## Statement

Every connected weakly locally compact para-Lindelöf space is Lindelöf.

## Proof

Refine the cover by interiors of compact neighbourhoods to a locally
countable open cover. Each member meets at most countably many members.
Indeed, it lies in a compact set which can be covered by finitely many
neighbourhoods each meeting only countably many members.

If the space is nonempty, start with a nonempty member and take all
members reachable from it by finite chains of intersecting members.
There are only countably many of these. Their union is open, and so
is its complement, the union of the remaining members. Connectedness
therefore gives a countable cover by compact sets, which suffices.
The empty space is Lindelöf as well.
$\blacksquare$
