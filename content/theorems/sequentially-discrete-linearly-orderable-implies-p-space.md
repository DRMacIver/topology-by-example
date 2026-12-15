---
name: Sequentially discrete linearly orderable spaces are P-spaces
kind: implication
hypotheses: [sequentially-discrete, linearly-orderable]
conclusion: p-space
status: lean
lean: TopologyByExample.SequentiallyDiscreteSpace.pSpace_of_orderTopology
lean_proof: "by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.SequentiallyDiscreteSpace.pSpace_of_orderTopology"
---
## Statement

Every [sequentially discrete](../properties/sequentially-discrete.md) [linearly orderable](../properties/linearly-orderable.md) space is a [P-space](../properties/p-space.md).

## Proof

Let $U_0, U_1, \dots$ be open sets containing a point $x$; we find a neighbourhood of $x$ inside all of them. Suppose $x$ has points below it. Each $U_n$ contains an interval $(l_n, x]$ with $l_n < x$. If no $a < x$ bounded all the $l_n$, the increasing sequence $m_n = \max(l_0, \dots, l_n)$ of points below $x$ would have supremum $x$ and so converge to $x$ without ever equalling $x$, contradicting sequential discreteness. So some $a < x$ bounds every $l_n$, and $(a, x]$ lies in every $U_n$. The same argument applies above $x$ (and if $x$ has no points below, or above, there is nothing to do on that side), so $\bigcap_n U_n$ is a neighbourhood of $x$. $\blacksquare$
