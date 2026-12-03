---
name: Homeomorphic subspaces need not be ambiently homeomorphic
status: lean
lean: TopologyByExample.BookEmbeddings.no_ambient_homeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 8, p. 61'}
---
## Statement

For the subspaces $A = \{0\} \cup [1, 2] \cup \{3\}$ and $B = [0, 1] \cup \{2, 3\}$ of $\mathbb{R}$, no homeomorphism $h : \mathbb{R} \to \mathbb{R}$ satisfies $h(A) = B$.

## Proof

Suppose $h : \mathbb{R} \to \mathbb{R}$ is a homeomorphism with $h(A) = B$. Every continuous injective function $\mathbb{R} \to \mathbb{R}$ is either strictly increasing or strictly decreasing (by the intermediate value theorem).

*If $h$ is strictly increasing.* Then $h$ maps the least element of $A$ to the least element of $B$, so $h(0) = 0$, and hence $h(1) > h(0) = 0$. Choose $y$ with $0 < y < \min\{h(1), 1\}$. Then $y \in [0, 1] \subseteq B = h(A)$, so $y = h(x)$ for some $x \in A$. Because $h(0) < h(x) < h(1)$ and $h$ is strictly increasing, we have $0 < x < 1$, contradicting $x \in A$.

*If $h$ is strictly decreasing.* Then $h$ maps the greatest element of $A$ to the least element of $B$, so $h(3) = 0$, and hence $h(2) > h(3) = 0$. Choose $y$ with $0 < y < \min\{h(2), 1\}$. Again $y \in B = h(A)$, so $y = h(x)$ for some $x \in A$. Because $h(3) < h(x) < h(2)$ and $h$ is strictly decreasing, we have $2 < x < 3$, contradicting $x \in A$.

Both cases fail, so no such homeomorphism exists. $\blacksquare$
