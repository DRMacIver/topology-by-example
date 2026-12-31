---
name: A half-interval extension is first countable iff the base space is
kind: transfer
operator: half-interval-extension
rule: iff-all
property: first-countable
status: lean
lean: TopologyByExample.HalfIntervalExtension.firstCountableTopology_iff
---
## Statement

The [half-interval extension](../operators/half-interval-extension.md) $X \cup (0, 1]$ of a space $X$ is [first countable](../properties/first-countable.md) if and only if $X$ is.

## Proof

Because $X$ embeds as a subspace, first countability of $X \cup (0, 1]$ implies first countability of $X$. Conversely, if $X$ is first countable, every point of the open Euclidean subspace $(0, 1]$ has a countable local base there, while at any $x \in X$ a decreasing countable local base $\{U_n\}_{n \in \mathbb{N}}$ of open sets in $X$ yields the countable local base $\{U_n \cup (0, 1/(n+1))\}_{n \in \mathbb{N}}$ in $X \cup (0, 1]$. $\blacksquare$
