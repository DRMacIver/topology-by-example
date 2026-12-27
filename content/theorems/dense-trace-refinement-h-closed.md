---
name: 'Trace refinements of compact Hausdorff spaces'
kind: general
concerns:
  properties: [compact, t2, h-closed]
status: lean
lean: TopologyByExample.TraceRefinement.hClosed
---
## Statement

Let $D$ be dense in a [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space $K$. Refine the topology of $K$
by taking at each $x$ the basic neighbourhoods
$$
\{x\}\cup(U\cap D),
$$
where $U$ is an open neighbourhood of $x$ in $K$.
The resulting space is [H-closed](../properties/h-closed.md).

## Proof

Every original open set stays open, so Hausdorffness persists.
For any open cover of the refined space, choose at each $x$ an
original open neighbourhood $U_x$ for which the displayed set lies
inside some cover member $V_x$. Then $U_x$ lies in the refined
closure of $V_x$. Indeed, if $y\in U_x$, each original open
neighbourhood $W$ of $y$ meets $U_x\cap D$ by density, so the
corresponding basic neighbourhood of $y$ meets $V_x$.

Finitely many $U_x$ cover $K$ by compactness. The refined closures
of the corresponding $V_x$ cover the refined space. $\blacksquare$
