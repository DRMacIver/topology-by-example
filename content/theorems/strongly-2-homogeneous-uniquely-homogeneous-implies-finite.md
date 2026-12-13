---
name: Every strongly 2-homogeneous, uniquely homogeneous space is finite
kind: implication
hypotheses: [strongly-2-homogeneous, uniquely-homogeneous]
conclusion: finite
status: lean
lean: TopologyByExample.SampleTrivialResolutions.finite_of_stronglyTwoHomogeneous_uniquelyHomogeneous
---
## Statement

Every [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md), [uniquely homogeneous](../properties/uniquely-homogeneous.md) space is [finite](../properties/finite.md) (in fact, has at most two points).

## Proof

If $X$ had three distinct points $a, b, c$, strong 2-homogeneity would yield an autohomeomorphism $h$ with $h(a) = a$ and $h(b) = c \neq b$. Since $h \neq \mathrm{id}_X$ yet $h(a) = a$, this contradicts unique homogeneity. $\blacksquare$
