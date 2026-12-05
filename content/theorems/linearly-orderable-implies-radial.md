---
name: Linearly orderable spaces are radial
kind: implication
hypotheses:
- linearly-orderable
conclusion: radial
status: lean
lean: TopologyByExample.CompactHausdorff.linearlyOrderable_radial
---
## Statement

Every [linearly orderable](../properties/linearly-orderable.md) space is [radial](../properties/radial.md).

## Proof

Let $x \in \overline{A}$. If $x \in A$, the constant sequence at $x$ suffices. Otherwise $x$ lies in the closure of $A \cap (-\infty, x)$ or of $A \cap (x, \infty)$. By Zorn's lemma on end-extending well-ordered subsets, every nonempty subset of a linear order has a cofinal well-ordered subset. A cofinal well-ordered subset of $A \cap (-\infty, x)$ (or dually a coinitial reverse-well-ordered subset of $A \cap (x, \infty)$) converges to $x$ in the order topology. $\blacksquare$
