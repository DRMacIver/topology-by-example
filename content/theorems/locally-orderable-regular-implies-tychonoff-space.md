---
name: 'Regular locally orderable spaces are Tychonoff'
kind: implication
hypotheses: [locally-orderable, regular]
conclusion: tychonoff-space
status: lean
lean: TopologyByExample.LocallyOrderableSpace.tychonoff
cross_ids:
  pi-base: [T000752]
---
## Statement

Every regular locally orderable space is Tychonoff.

## Proof

The space is locally Hausdorff, so singletons are closed. Regularity
therefore gives the Hausdorff property. Given a point $x$ outside a
closed set $K$, take a closed neighbourhood $F$ of $x$ inside an
orderable neighbourhood and disjoint from $K$. Since ordered spaces are
hereditarily normal, $F$ is normal. On $F$ take a continuous function
to $[0,1]$ vanishing at $x$ and equal to $1$ off the interior of $F$.
Extend it by $1$ outside $F$. The closed pasting lemma gives continuity,
and the extension separates $x$ from $K$.
$\blacksquare$
