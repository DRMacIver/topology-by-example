---
name: Locally countable $W$-spaces are first countable
kind: implication
hypotheses:
- w-space
- locally-countable
conclusion: first-countable
status: lean
lean: TopologyByExample.WSpace.of_locally_countable
cross_ids:
  pi-base:
  - T000580
---
## Statement

Locally countable $W$-spaces are first countable.

## Proof

Fix a countable neighbourhood $D$ of $x$. Intersect $D$ with every move of a winning strategy at $x$ after a finite history of replies from $D$. There are countably many such histories. If none of these intersections lay inside a given neighbourhood of $x$, the second player could reply from $D$ outside that neighbourhood forever. $\blacksquare$
