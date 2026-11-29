---
name: Countable sets are bounded above
status: lean
lean: TopologyByExample.OmegaOne.bddAbove_of_countable
order: 3
---
## Statement

Every countable subset of $\omega_1$ has an upper bound in $\omega_1$.

## Proof

Let $A \subseteq \omega_1$ be countable. Its supremum $\sup A$ is the union of the
ordinals in $A$ (the ordinal $0$ if $A$ is empty). This is a countable union of
countable sets, hence countable, so $\sup A$ is a countable ordinal, that is, an
element of $\omega_1$. It is an upper bound of $A$. $\blacksquare$
