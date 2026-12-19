---
name: A generic point gives contractions fixing any prescribed point
kind: implication
hypotheses: [has-generic-point]
conclusion: pointed-contractions
status: lean
lean: TopologyByExample.PointedContractions.of_generic
---
## Statement

Every space with a [generic point](../properties/has-generic-point.md)
admits [pointed contractions at every point](../properties/pointed-contractions.md).

## Proof

Let $p$ be generic and fix $x$. Define $f$ to take the value $x$ on
$\overline{\{x\}}$ and $p$ elsewhere. Every nonempty open set contains
$p$, so its preimage is either the whole space or the open complement
of $\overline{\{x\}}$. In particular $f$ is continuous.

For each $y$, both $y$ and $x$ lie in $\overline{\{f(y)\}}$.
Thus $f$ is homotopic to the identity by keeping it unchanged up to
the final instant and then switching to the identity. Indeed, for any
open $U$, the inverse image of $U$ under this homotopy is
$([0,1)\times f^{-1}(U))\cup([0,1]\times U)$, which is open.
The same argument works for the constant map at $x$. Both homotopies
fix $x$, so reversing the first and following it by the second gives
the desired contraction. $\blacksquare$
