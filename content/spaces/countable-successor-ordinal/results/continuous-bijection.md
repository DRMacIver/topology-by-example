---
name: A continuous bijection from a discrete space
status: lean
lean: TopologyByExample.BookIllustrations.harmonic_bijection
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 2, p. 60'}
---
## Statement

Let $H_0 = \{0\} \cup \{1/n : n \ge 1\}$ carry the subspace topology of $\mathbb{R}$. The map
$e : \mathbb{N} \to H_0$ defined by $e(0) = 0$ and $e(n + 1) = 1/(n + 1)$ is a continuous
bijection from $\mathbb{N}$ (with the discrete topology) onto $H_0$, yet $\mathbb{N}$ and $H_0$
are not homeomorphic.

## Proof

Every point of $H_0$ occurs exactly once as $e(m)$, so $e$ is bijective, and every map from a
discrete space is continuous. The space $H_0$ is compact (any open set containing $0$ contains all
but finitely many points $1/n$), whereas the infinite discrete space $\mathbb{N}$ is not compact,
as its cover by singletons has no finite subcover. Because homeomorphisms preserve compactness,
$\mathbb{N}$ and $H_0$ are not homeomorphic. $\blacksquare$
