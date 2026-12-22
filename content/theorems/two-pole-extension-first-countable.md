---
name: A two-pole extension is first countable iff the space is
kind: transfer
operator: two-pole-extension
rule: iff-all
property: first-countable
status: lean
lean: TopologyByExample.TwoPoleExtension.firstCountableTopology_iff
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) $S(X)$ is
[first countable](../properties/first-countable.md) if and only if $X$ is first countable.

## Proof

*If $X$ is first countable.* Each point $x \in X$ has a countable neighbourhood base in the
[open subspace $X$](two-pole-extension-open-embedding.md), which is also a neighbourhood
base at $x$ in $S(X)$. Each pole $p$ has the single-element neighbourhood base
$\{X \cup \{p\}\}$.

*If $S(X)$ is first countable.* As a [subspace of $S(X)$](two-pole-extension-open-embedding.md),
$X$ is first countable. $\blacksquare$
