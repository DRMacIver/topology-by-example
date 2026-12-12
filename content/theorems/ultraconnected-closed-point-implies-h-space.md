---
name: Ultraconnected spaces with a closed point admit H-space structures
kind: implication
hypotheses: [ultraconnected, has-closed-point]
conclusion: h-space
status: lean
lean: TopologyByExample.ultraconnected_hasClosedPoint_admitsHSpace
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md) space with a
[closed point](../properties/has-closed-point.md) admits an
[H-space structure](../properties/h-space.md).

## Proof

Let $p$ be a closed point. For each point $x$ the closure of $\{x\}$
meets the closed singleton $\{p\}$. Thus every open neighbourhood of
$p$ contains every $x$.

Use the constant multiplication with value $p$. Both translations
by $p$ are homotopic to the identity relative to $\{p\}$ by setting
$H(0,x)=p$ and $H(t,x)=x$ for $t>0$. For any proper open set $U$
the preimage is $(0,1]\times U$, which proves continuity. $\blacksquare$
