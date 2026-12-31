---
name: 'Nonisolated filter limits in well-filtered hereditarily paracompact $T_{1/2}$ spaces'
kind: general
concerns:
  properties: [t-half, well-filtered, hereditarily-paracompact]
status: lean
lean: TopologyByExample.WeakLimits.finite_nonisolated
---
## Statement

In a [well-filtered](../properties/well-filtered.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
[$T_{1/2}$](../properties/t-half.md) space every proper filter has
only finitely many nonisolated limits.

## Proof

Let $L$ be the set of nonisolated limits of the filter. Every subset
of $L$ is [compact](hereditarily-paracompact-pairwise-nonseparation.md).
For $F$ finite put $K_F={\uparrow(L\setminus F)}$, the saturation of
$L\setminus F$. This gives a filtered family of compact saturated sets.

If $z$ is nonisolated then $\{z\}$ is closed, and its open complement
contains $K_{\{z\}}$. Hence $\bigcap_F K_F$ lies in the open set of
isolated points. By well-filteredness some $K_F$ is contained in this
open set. Then $L\setminus F=\varnothing$. $\blacksquare$
