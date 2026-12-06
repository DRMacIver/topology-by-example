---
name: A disjoint sum has countable tightness iff both summands do
kind: transfer
operator: sum
rule: iff-all
property: countable-tightness
axioms: []
status: lean
lean: TopologyByExample.CompactHausdorff.countablyTightSpace_sum_iff
---
## Statement

$X \sqcup Y$ has [countable tightness](../properties/countable-tightness.md) if and only if $X$ and
$Y$ both have countable tightness.

## Proof

The summands $X$ and $Y$ are clopen in $X \sqcup Y$, so for any $A \subseteq X \sqcup Y$, a point
$x \in X$ lies in $\overline{A}$ if and only if $x \in \overline{A \cap X}$ in $X$, and similarly
for points of $Y$. Hence countable tightness holds in $X \sqcup Y$ precisely when it holds in each
summand. $\blacksquare$
