---
name: Indiscrete spaces are ultraconnected
kind: implication
hypotheses: [indiscrete]
conclusion: ultraconnected
status: lean
lean: instance
cross_ids:
  pi-base: [T000036, T000091, T000296, T000546, T000547]
---
## Statement

Every [indiscrete](../properties/indiscrete.md) space is
[ultraconnected](../properties/ultraconnected.md): the closures of any two points meet.

## Proof

Let $X$ be indiscrete and $x, y \in X$. The only closed sets of $X$ are
$\emptyset$ and $X$, and $\overline{\{x\}}$ contains $x$, so
$\overline{\{x\}} = X$. In particular $y \in \overline{\{x\}}$, and also
$y \in \overline{\{y\}}$, so $\overline{\{x\}} \cap \overline{\{y\}}$ is nonempty.
$\blacksquare$
