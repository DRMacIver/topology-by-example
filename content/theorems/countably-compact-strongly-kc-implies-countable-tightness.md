---
name: Countably compact strongly KC spaces have countable tightness
kind: implication
hypotheses: [countably-compact, strongly-kc]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.countablyTight_of_countablyCompact_stronglyKC
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[strongly KC](../properties/strongly-kc.md) space has
[countable tightness](../properties/countable-tightness.md).

## Proof

For $A\subseteq X$ let $B$ be the union of the closures of all countable
subsets of $A$. Every sequence in $B$ lies in the closure of a single
countable subset of $A$. Indeed, choose a countable witness for each
term and take their union. By countable compactness the sequence has a
cluster point in $X$, and that point lies in the same closure, hence
in $B$. Thus $B$ is countably compact. Since $X$ is strongly KC, $B$
is closed. As $A\subseteq B\subseteq\overline A$, this gives
$B=\overline A$. $\blacksquare$
