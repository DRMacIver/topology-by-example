---
name: Radial sequentially discrete spaces are P-spaces
kind: implication
hypotheses: [sequentially-discrete, radial]
conclusion: p-space
status: lean
lean: TopologyByExample.SequentiallyDiscreteSpace.pSpace_of_radialSpace
---
## Statement

Every [radial](../properties/radial.md) [sequentially discrete](../properties/sequentially-discrete.md) space is a [P-space](../properties/p-space.md).

## Proof

Let $G = \bigcap_n U_n$ with each $U_n$ open, and suppose a point $x \in G$ lies in the closure of $X \setminus G$. By radiality a well-ordered family $(y_\alpha)$ in $X \setminus G$ converges to $x$, so each $U_n$ contains a final segment of the family, starting at some index $\alpha_n$. A point beyond every $\alpha_n$ would lie in $G$, which is impossible, so the $\alpha_n$ are cofinal in the index set, and the points $y_{\beta_k}$, for an increasing sequence $\beta_k$ cofinal among the $\alpha_n$, form a sequence of points different from $x$ converging to $x$. This contradicts sequential discreteness, so $G$ is open. $\blacksquare$
