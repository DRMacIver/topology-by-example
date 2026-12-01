---
name: Metacompact countably compact spaces are compact
kind: implication
hypotheses: [metacompact, countably-compact]
conclusion: compact
status: lean
lean: TopologyByExample.compactSpace_of_metacompactSpace_of_countablyCompactSpace
references:
  - {source: steen-seebach-2e, locator: "p. 23", note: "statement"}
---
## Statement

Every metacompact countably compact space is compact.

## Proof

Let $\mathcal V$ be a point-finite open refinement of an open cover. Suppose
$\mathcal V$ has no finite subcover. Choose points $x_n$ recursively, taking
$x_n$ outside every member of $\mathcal V$ that contains one of the earlier
points. Only finitely many members are excluded at each stage, so the choice
is possible. Each member of $\mathcal V$ contains at most one term of the
sequence.

Countable compactness gives a cluster point of this sequence. A member of
$\mathcal V$ containing that point is an open neighbourhood and must contain
infinitely many terms, a contradiction. Thus $\mathcal V$ has a finite
subcover; choosing a containing member of the original cover for each of
these gives a finite subcover of the original cover. $\blacksquare$
