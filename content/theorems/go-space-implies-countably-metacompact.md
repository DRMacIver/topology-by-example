---
name: 'Every GO-space is countably metacompact'
kind: implication
hypotheses: [go-space]
conclusion: countably-metacompact
status: lean
lean: TopologyByExample.countablyMetacompact_go
---
## Statement

Every GO-space is countably metacompact.

## Proof

Use the [closed shrinking argument for linearly orderable
spaces](linearly-orderable-implies-countably-metacompact.md). It needs exactly two facts about
the order. Each neighbourhood of a point contains a convex neighbourhood of that point, so the
classes defined by intervals lying in a cover member are open. Also the open rays are open, so a
convex set can gain at most its supremum and infimum on taking its closure.

The first fact is part of the definition. For the second, if $x<y$, the $T_1$ axiom gives a
neighbourhood of $x$ omitting $y$. A convex neighbourhood inside it lies entirely below $y$. The
dual argument applies to upper rays. Thus both steps of the shrinking argument apply. $\blacksquare$
