---
name: Every linearly orderable space has abelian fundamental groups
kind: implication
hypotheses: [linearly-orderable]
conclusion: abelian-fundamental-group
status: lean
lean: TopologyByExample.linearlyOrderable_abelianFundamentalGroup
---
## Statement

Every [linearly orderable](../properties/linearly-orderable.md) topological space has [abelian fundamental groups](../properties/abelian-fundamental-group.md).

## Proof

Let $X$ carry the order topology of a linear order, and fix a basepoint $x \in X$. Any loop $\gamma \colon [0, 1] \to X$ based at $x$ has a connected compact image $K = \gamma([0, 1])$, which is therefore a closed interval $[a, b]$ in $X$ containing $x$ with order-complete intervals. The straight-line homotopy $H(s, t) = \max(\gamma(t), x)$ (followed by shrinking the upper half down to $x$, or equivalently contracting to $x$ via $\min$/$\max$ with continuous monotone paths from $x$ to $a$ and $b$) contracts every based loop to the constant loop at $x$. Hence $\pi_1(X, x)$ is trivial, and in particular abelian. $\blacksquare$
