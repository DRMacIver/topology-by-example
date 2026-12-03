---
name: The positive reciprocal sequence is a discrete countable space
kind: general
status: lean
lean: TopologyByExample.ReciprocalSubsets.reciprocalHomeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 1, p. 60'}
---
## Statement

The map $n \mapsto 1/(n + 1)$ is a homeomorphism from the discrete space
$\mathbb{N}$ onto the subspace $\{1/(n + 1) : n \in \mathbb{N}\}$ of
$\mathbb{R}$.

## Proof

The map $n \mapsto 1/(n + 1)$ is a bijection from $\mathbb{N}$ onto
$A = \{1/(n + 1) : n \in \mathbb{N}\}$, and it is continuous because
$\mathbb{N}$ is discrete. Each point $1/(n + 1) \in A$ is isolated in $A$: for
$n = 0$ the open interval $(1/2, 2)$ meets $A$ only at $1$, and for $n \ge 1$
the open interval $(1/(n + 2), 1/n)$ meets $A$ only at $1/(n + 1)$. Hence $A$
is discrete, so the bijection is a homeomorphism. $\blacksquare$
