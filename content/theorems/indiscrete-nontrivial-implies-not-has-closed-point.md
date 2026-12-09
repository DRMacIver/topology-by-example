---
name: A nontrivial indiscrete space has no closed point
kind: implication
hypotheses: [indiscrete]
conditions: [nontrivial]
conclusion: ~has-closed-point
status: lean
lean: TopologyByExample.indiscrete_nontrivial_not_hasClosedPoint
---
## Statement

No [indiscrete](../properties/indiscrete.md) space with at least two points [has a closed point](../properties/has-closed-point.md).

## Proof

Suppose $x \in X$ had $\{x\}$ closed in an indiscrete space $X$ with at least two points. Then $X \setminus \{x\}$ would be open, hence either $\emptyset$ or $X$. Choosing $y \in X$ with $y \ne x$ rules out $X \setminus \{x\} = \emptyset$, while $x \notin X \setminus \{x\}$ rules out $X \setminus \{x\} = X$, a contradiction. $\blacksquare$
