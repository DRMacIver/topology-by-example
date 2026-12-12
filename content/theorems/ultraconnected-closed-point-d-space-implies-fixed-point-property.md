---
name: Ultraconnected $d$-spaces with a closed point have the fixed-point property
kind: implication
hypotheses: [ultraconnected, has-closed-point, d-space]
conclusion: fixed-point-property
status: lean
lean: TopologyByExample.SpecializationContractions.ultraconnected_closedPoint_fixedPoint
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md)
[$d$-space](../properties/d-space.md) with a
[closed point](../properties/has-closed-point.md) has the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

A closed singleton meets the closure of every point, so its element
is least in the specialisation order. Let $f:X\to X$ be continuous.
Then $f$ is monotone for this order, and
$A=\{x:x\leq f(x)\}$ contains the least element.

Any nonempty chain in $A$ has a supremum $s$ in $X$. For each member
$x$ of the chain we have $x\leq f(x)\leq f(s)$, so $s\leq f(s)$ and
$s\in A$. By Zorn's lemma choose a maximal $a\in A$.
Since $a\leq f(a)$, monotonicity gives $f(a)\leq f(f(a))$.
Thus $f(a)$ also belongs to $A$, and maximality gives
$f(a)=a$. $\blacksquare$
