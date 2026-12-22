---
name: Chains of singleton closures in spaces with the fixed-point property
kind: general
concerns:
  properties: [fixed-point-property, has-closed-point]
status: lean
lean: TopologyByExample.FixedPointProperty.chain
---
## Statement

In a space $X$ with the
[fixed-point property](../properties/fixed-point-property.md), every
family of singleton closures linearly ordered by inclusion has
nonempty intersection.

## Proof

Suppose a chain $\mathcal C$ has empty intersection. For each
$A\in\mathcal C$ choose $p_A$ with $A=\overline{\{p_A\}}$.
Well-order $\mathcal C$, independently of its inclusion order.
Let $A_x$ be the first member in this well-order missing $x$ and put
$f(x)=p_{A_x}$. Since $f(x)\in A_x$, this map has no fixed point.

For $y\notin A_x$, the set $A_y$ occurs no later than $A_x$.
If it occurs earlier, it contains $x$, so comparability gives
$A_x\subseteq A_y$. Thus in both cases $f(x)\in\overline{\{f(y)\}}$.
Every open set containing $f(x)$ therefore contains the image of the
whole open neighbourhood $X\setminus A_x$ of $x$. This proves
continuity, a contradiction. $\blacksquare$
