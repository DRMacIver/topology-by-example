---
name: A two-pole extension is second countable iff the space is
kind: transfer
operator: two-pole-extension
rule: iff-all
property: second-countable
status: lean
lean: TopologyByExample.TwoPoleExtension.secondCountableTopology_iff
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) $S(X)$ is
[second countable](../properties/second-countable.md) if and only if $X$ is second
countable.

## Proof

*If $X$ is second countable.* Let $\mathcal{B}$ be a countable base for $X$. Then
$\mathcal{B} \cup \{X \cup \{p\}, X \cup \{q\}\}$ is a countable family of open sets of
$S(X)$. Every open set of $S(X)$ is a union of open sets of $X$ together with whichever
of $X \cup \{p\}$ and $X \cup \{q\}$ it contains, so this family is a countable base for
$S(X)$.

*If $S(X)$ is second countable.* As a [subspace of $S(X)$](two-pole-extension-open-embedding.md),
$X$ is second countable. $\blacksquare$
