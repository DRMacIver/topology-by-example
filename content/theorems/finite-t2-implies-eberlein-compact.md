---
name: Finite Hausdorff spaces are Eberlein compact
kind: implication
hypotheses:
- finite
- t2
conclusion: eberlein-compact
status: lean
lean: TopologyByExample.CompactHausdorff.finite_t2_eberleinCompact
---
## Statement

Every [finite](../properties/finite.md) [Hausdorff](../properties/t2.md) space is [Eberlein compact](../properties/eberlein-compact.md).

## Proof

Sending each point $x \in X$ to the indicator function $\mathbf{1}_{\{x\}} \in \mathbb{R}^X$ embeds $X$ into $c_0(X)$. $\blacksquare$
