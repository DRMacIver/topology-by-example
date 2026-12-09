---
name: An indiscrete space with at least two points has no closed point
kind: implication
hypotheses: [indiscrete, ~subsingleton]
conclusion: ~has-closed-point
status: lean
lean: TopologyByExample.indiscrete_not_subsingleton_not_hasClosedPoint
---
## Statement

No [indiscrete](../properties/indiscrete.md) space with [at least two points](../properties/subsingleton.md) [has a closed point](../properties/has-closed-point.md).

## Proof

Suppose $x \in X$ had $\{x\}$ closed in an indiscrete space $X$ with at least two points. Then $X \setminus \{x\}$ would be open, hence either $\emptyset$ or $X$. Choosing $y \in X$ with $y \ne x$ rules out $X \setminus \{x\} = \emptyset$, while $x \notin X \setminus \{x\}$ rules out $X \setminus \{x\} = X$, a contradiction. $\blacksquare$
