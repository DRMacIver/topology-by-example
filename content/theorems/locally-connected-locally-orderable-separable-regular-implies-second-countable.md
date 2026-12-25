---
name: Locally connected locally orderable separable regular spaces are second countable
kind: implication
hypotheses:
  - locally-connected
  - locally-orderable
  - separable
  - regular
conclusion: second-countable
status: lean
lean: TopologyByExample.secondCountable_of_locallyConnected_locallyOrderable_separable_regular_t2
---
## Statement

Every [locally connected](../properties/locally-connected.md), [locally orderable](../properties/locally-orderable.md), [separable](../properties/separable.md), [regular](../properties/regular.md) space is [second countable](../properties/second-countable.md).

## Proof

Let $X$ be such a space. We first observe that every open subset $U \subseteq X$ is locally orderable. Given $y \in U$, pick a linearly orderable neighbourhood $W$ of $y$ in $X$. By local connectedness, there is an open connected neighbourhood $V$ of $y$ in $X$ with $V \subseteq W \cap U$. Because $V$ is a connected subspace of the linearly ordered space $W$, $V$ is order-convex in $W$, so its subspace topology is the order topology of the restricted order. Thus $V$ is a linearly orderable neighbourhood of $y$ in $U$.

Now let $C$ be any connected component of $X$. By local connectedness, $C$ is open in $X$. Therefore $C$ is connected, locally orderable, regular (as a subspace of $X$), and separable (as an open subspace of a separable space).

- If $C$ is [linearly orderable](../properties/linearly-orderable.md), then $C$ [embeds in the real line](connected-linearly-orderable-separable-implies-embeddable-in-real-line.md), and is therefore second countable.
- If $C$ is not linearly orderable, then $C$ is [homeomorphic to the circle](separable-connected-regular-locally-orderable-circle-characterisation.md), and is again second countable.

Let $D \subseteq X$ be a countable dense subset. Every connected component of $X$ is nonempty and open, so it meets $D$. Hence the open second countable sets $\{C_d : d \in D\}$, where $C_d$ is the connected component of $d$, form a countable open cover of $X$. Taking the union of a countable base for each $C_d$ yields a countable base for $X$. $\blacksquare$
