---
name: Noetherian arc-connected spaces have finitely many open sets
kind: implication
hypotheses: [noetherian, arc-connected]
conclusion: finitely-many-open-sets
status: lean
lean: TopologyByExample.finite_opens_of_noetherian_of_arcConnected
---
## Statement

Every [Noetherian](../properties/noetherian.md) [arc-connected](../properties/arc-connected.md) space has [finitely many open sets](../properties/finitely-many-open-sets.md).

## Proof

If $X$ contained two distinct points, an arc between them would embed the unit interval $[0, 1]$ into $X$. Since every subset of a Noetherian space is compact, the embedded copy of $[0, 1)$ would be compact, contradicting that the increasing open cover $\bigl\{[0, 1 - \frac{1}{n+2})\bigr\}_{n \ge 0}$ has no finite subcover. Thus $X$ has at most one point and therefore finitely many open sets. $\blacksquare$
