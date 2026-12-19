---
name: Continuity along a section for second countable targets
kind: general
concerns:
  properties: [scattered, second-countable]
  spaces: [scattered-rank-single-quotient, scattered-rank-double-quotient]
status: lean
lean: TopologyByExample.Scatter.exists_section_continuous
---
## Statement

Let $h:X\to\mathbb R$ be the real label in the
[scattered rank construction](../spaces/scattered-rank-single-quotient/index.md)
before collapse. For every continuous map $f:X\to Y$ with
[second countable](../properties/second-countable.md) target, there
is a set-theoretic section $b:\mathbb R\to X$ of $h$ such that $f\circ b$ is
continuous.

## Proof

Pull a countable base of $Y$ back to $X$ by $f$. Choose a
[section with open traces](scattered-rank-open-section.md) for the
resulting countable family of open sets. Then $(f\circ b)^{-1}(U)$
is open for each basic open set $U$ of $Y$, hence for every open set
by taking unions. $\blacksquare$
