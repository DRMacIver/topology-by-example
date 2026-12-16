---
name: Perfectly normal spaces are shrinking
kind: implication
hypotheses: [perfectly-normal]
conclusion: shrinking
status: lean
lean: TopologyByExample.shrinking_of_perfectlyNormal
references:
  - {source: yajima-1989-shrinking, locator: "p. 84, after Proposition 1", note: "for regular T₁ spaces"}
---
## Statement

Every [perfectly normal](../properties/perfectly-normal.md) space is
[shrinking](../properties/shrinking.md).

## Proof

For each member $U$ of an open cover, write $U$ as a countable union
of closed sets $F(U,n)$. Normality gives open sets $W(U,n)$ with
$$
F(U,n)\subseteq W(U,n)\subseteq\overline{W(U,n)}\subseteq U.
$$
Together these sets cover the space. Perfectly normal spaces are
[countably paracompact](perfectly-normal-implies-countably-paracompact.md),
so the [regular σ-shrinking criterion](countably-paracompact-sigma-shrinking.md)
gives a shrinking. $\blacksquare$
