---
name: Menger and Rothberger selection after countable deletions in one factor
kind: general
concerns:
  properties: [menger, rothberger]
  operators: [cocountable-refinement, product]
status: lean
lean: TopologyByExample.CocountableRefinement.prod_selection
---
## Statement

Let $X^*$ be the [cocountable refinement](../operators/cocountable-refinement.md)
of $X$. If $X\times Y$ is [Menger](../properties/menger.md), then
$X^*\times Y$ is Menger. The same holds for the
[Rothberger property](../properties/rothberger.md).

## Proof

If either factor is empty the result is immediate. Assume both
factors are nonempty. Take a sequence of open covers
of $X^*\times Y$ and partition the innings into infinitely many
infinite blocks.

In the first block, refine each cover by basic rectangles
$(U\setminus C)\times V$, where $U$ is open in $X$, $C$ is countable
and $V$ is open in $Y$. The enlarged rectangles $U\times V$ cover
$X\times Y$. Select finitely many per inning, or one in the Rothberger
case, to cover $X\times Y$. For each selected rectangle choose an
original cover member containing its smaller rectangle.

Let $D$ be the union of the sets $C$ in these choices. It is countable,
and the chosen members cover every point outside $D\times Y$. Assign
a separate remaining block to each $x\in D$. The fibre $\{x\}\times Y$
is a continuous image of $X\times Y$, so we can cover it by making
the required selections from the covers restricted to the fibre.
Choose corresponding members of the original covers. Fill unused
innings arbitrarily. $\blacksquare$
