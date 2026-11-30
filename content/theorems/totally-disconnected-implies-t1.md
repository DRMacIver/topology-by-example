---
name: Totally disconnected spaces are T₁
kind: implication
hypotheses: [totally-disconnected]
conclusion: t1
cross_ids:
  pi-base: [T000047, T000049]
status: lean
lean: instance
references:
  - {source: steen-seebach-2e, locator: "p. 32", note: "observes that the points of a totally disconnected space are closed"}
---
## Statement

Every [totally disconnected](../properties/totally-disconnected.md) space is
[T₁](../properties/t1.md).

## Proof

Let $X$ be totally disconnected and $x \in X$. The closure of a connected set is
connected, so $\overline{\{x\}}$ is a connected set. It contains $x$, so it has
exactly one point, and $\overline{\{x\}} = \{x\}$. So every one-point set is
closed. $\blacksquare$
