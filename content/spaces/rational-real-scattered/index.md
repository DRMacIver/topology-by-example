---
name: Connected scattered rational-real space
construction: base
lean:
  type: TopologyByExample.RationalRealScattered.Space
  module: TopologyByExample.Spaces.RationalRealScattered
---
## Definition

Let $X = \mathbb{Q} \sqcup \mathbb{R}$, where each rational point is isolated, and a subset $U \subseteq X$ is open if whenever $r \in \mathbb{R}$ belongs to $U$, there exists $\varepsilon > 0$ such that every rational $q \in \mathbb{Q}$ with $|q - r| < \varepsilon$ belongs to $U$.

## Properties

The space is scattered (with two Cantor–Bendixson levels: the isolated rationals and the relatively discrete layer of reals), connected (any clopen partition induces a clopen partition of $\mathbb{R}$), and not pseudocompact (the canonical projection to $\mathbb{R}$ is continuous and unbounded).
