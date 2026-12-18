---
name: 'Almost discrete spaces admit H-space structures'
kind: implication
hypotheses: [almost-discrete]
conclusion: h-space
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.hSpace
---
## Statement

Every [almost discrete](../properties/almost-discrete.md) space admits an
[H-space structure](../properties/h-space.md).

## Proof

If $\{e\}$ is clopen, define $ey=y$ and $xy=x$ for $x\ne e$.
This is continuous, being a projection on each of two clopen pieces,
and $e$ is a two-sided identity.

Otherwise, let $p$ be the nonisolated point. Its only open neighbourhood
is $X$, since each omitted point would have a clopen singleton. Use
the constant multiplication with value $p$. Both translations by $p$
are homotopic to the identity relative to $\{p\}$ by taking $H(0,x)=p$
and $H(t,x)=x$ for $t>0$. Each proper open set $U$ has open preimage
$(0,1]\times U$. $\blacksquare$
