---
name: A lower bound on pointwise stabilisers of finite sets in separable CDH spaces
kind: general
concerns:
  properties: [separable, countable-dense-homogeneous, discrete, countable-homeomorphism-group]
status: lean
lean: TopologyByExample.HomeoGroups.power_aleph0_le_pointwiseStabilizer
---
## Statement

Let $X$ be a non-[discrete](../properties/discrete.md) [separable](../properties/separable.md) [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space. For a finite set $F \subseteq X$, its *pointwise stabiliser* $G_F$ consists of the homeomorphisms of $X$ fixing every point of $F$. Then
$$
|G_F| \geq |X|^{\aleph_0}.
$$
In particular, at least continuum many homeomorphisms fix $F$ pointwise.

## Proof

Choose a countable dense set $D$ containing $F$. The space $X$ is [uncountable](countable-not-discrete-not-cdh.md), so there is a bijection $e : \mathbb{N} \times X \to X \setminus D$. Encode each sequence $s : \mathbb{N} \to X$ by the countable dense set
$$
A_s = D \cup \{e(n,s(n)) : n \in \mathbb{N}\}.
$$
Removing $D$ and applying $e^{-1}$ recovers the graph of $s$.

Choose a homeomorphism $h_s$ taking $A_s$ onto $D$. The maps $h_s$ are distinct since $h_s^{-1}(D) = A_s$. Each restriction $h_s|_F$ takes values in $D$, so there are only countably many restrictions. For each restriction $r$ that occurs, choose one representative $g_r$ among the maps with that restriction. Then $g_r^{-1} \circ h_s$ fixes $F$ pointwise when $r = h_s|_F$.

The pair $(r,g_r^{-1} \circ h_s)$ determines $h_s$, hence determines $s$. Thus $|X|^{\aleph_0} \leq \aleph_0 \cdot |G_F|$. Since the left side is at least $2^{\aleph_0}$, the countable factor can be dropped. $\blacksquare$
