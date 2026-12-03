---
name: The alternating reciprocal subset is homeomorphic to the ordinal space below omega times two
kind: general
status: lean
lean: TopologyByExample.TwoOmegaSum.alternatingHomeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 3, p. 60'}
---
## Statement

The subspace
$$S = \{1/n : n \ge 1\} \cup \{1 + 1/n : n \ge 1\}$$
of $\mathbb{R}$ is homeomorphic to the [ordinal space $[0, \omega \cdot 2)$](../spaces/countable-limit-ordinal/index.md).

## Proof

Since $1 = 1/1$ belongs to the first set in the union, we can decompose $S = L \cup U$, where
$$L = \{1/n : n \ge 2\}, \qquad U = \{1\} \cup \{1 + 1/n : n \ge 1\}.$$
Every point of $L$ is at most $1/2 < 3/4$ and every point of $U$ is at least $1 > 3/4$, so the open rays $(-\infty, 3/4)$ and $(3/4, \infty)$ separate $S$ into the disjoint open summands $L$ and $U$.

In $L$, each point $1/n$ ($n \ge 2$) is isolated in $S$, so $L$ is homeomorphic to the discrete space $\mathbb{N}$. Translation by $1$ maps $\{0\} \cup \{1/n : n \ge 1\}$ homeomorphically onto $U$, identifying $U$ with the convergent sequence together with its limit, which is homeomorphic to the compact ordinal space $[0, \omega]$ (with $1$ corresponding to $\omega$). Hence $S$ is homeomorphic to $\mathbb{N} \sqcup [0, \omega]$.

In $[0, \omega \cdot 2)$, the initial segment $[0, \omega] = [0, \omega + 1)$ and its complement $\{\omega + n + 1 : n \in \mathbb{N}\}$ are disjoint open subsets covering the space. Each point $\omega + n + 1$ is a successor ordinal and therefore isolated in $[0, \omega \cdot 2)$, so sending $n \in \mathbb{N}$ to $\omega + n + 1$ and acting as the identity on $[0, \omega]$ defines a homeomorphism $[0, \omega] \sqcup \mathbb{N} \to [0, \omega \cdot 2)$. Composing with the homeomorphism $S \cong \mathbb{N} \sqcup [0, \omega] \cong [0, \omega] \sqcup \mathbb{N}$ gives the required homeomorphism $S \cong [0, \omega \cdot 2)$. $\blacksquare$

In particular, the point $1 \in S$ corresponds to $\omega$ and is the unique non-isolated point of $S$, being the limit of the sequence $(1 + 1/n)_{n \ge 1}$.
