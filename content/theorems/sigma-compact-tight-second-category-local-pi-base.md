---
name: A countable local $\pi$-base in a semiregular $\sigma$-compact space of second category
kind: general
concerns:
  properties: [semiregular, countable-tightness, sigma-compact, second-category, countable-pi-character]
status: lean
lean: TopologyByExample.CountablePiCharacter.exists_of_sigmaCompact
---
## Statement

Let $X$ be [semiregular](../properties/semiregular.md),
[$\sigma$-compact](../properties/sigma-compact.md) and of
[countable tightness](../properties/countable-tightness.md).
If $X$ is of [second category](../properties/second-category.md),
some point has a [countable local $\pi$-base](../properties/countable-pi-character.md).

## Proof

Cover $X$ by countably many compact sets. If all were nowhere dense,
$X$ would be meagre. Hence one has closure with nonempty interior and
[contains a point with a countable local $\pi$-base](compact-somewhere-dense-local-pi-base.md). $\blacksquare$
