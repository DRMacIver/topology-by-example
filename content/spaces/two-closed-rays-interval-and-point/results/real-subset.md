---
name: Identification of the complementary real subset
status: lean
lean: TopologyByExample.ClosedRealRaySums.complementInteriorHomeomorph
references:
- source: steen-seebach-2e
  locator: Example 32, item 9, pp. 61–62, Figure 12
---
## Statement

For the real subset $A$ giving [fourteen closure–complement sets](../../../theorems/fourteen-closure-complement-sets.md),
$$\mathbb{R} \setminus \operatorname{int}(A) = (-\infty, 2] \cup \{3\} \cup [4, 5] \cup [6, \infty)$$
is homeomorphic to $([0, \infty) \sqcup I \sqcup [0, \infty)) \sqcup \{*\}$.

## Proof

Since $\operatorname{int}(A) = (2, 3) \cup (3, 4) \cup (5, 6)$, its complement in $\mathbb{R}$ is the disjoint union of the closed set $C = (-\infty, 2] \cup [4, 5] \cup [6, \infty) = \mathbb{R} \setminus \operatorname{int}(\overline{\operatorname{int}(A)})$ and the singleton $\{3\}$. Because both $C$ and $\{3\}$ are closed in $\mathbb{R}$ and disjoint, each is open in their union $C \cup \{3\}$, so $\mathbb{R} \setminus \operatorname{int}(A)$ is the topological disjoint sum $C \sqcup \{3\}$.

By [the homeomorphism identifying $\mathbb{R} \setminus \operatorname{int}(\overline{\operatorname{int}(A)})$](../../two-closed-rays-and-interval/results/real-subset.md), $C$ is homeomorphic to $[0, \infty) \sqcup I \sqcup [0, \infty)$, and $\{3\}$ is homeomorphic to the one-point space $\{*\}$. Taking the disjoint sum of these two homeomorphisms identifies $\mathbb{R} \setminus \operatorname{int}(A)$ with $([0, \infty) \sqcup I \sqcup [0, \infty)) \sqcup \{*\}$. $\blacksquare$
