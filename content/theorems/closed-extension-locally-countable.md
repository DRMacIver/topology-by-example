---
name: A closed extension is locally countable iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: locally-countable
axioms: []
status: lean
lean: TopologyByExample.ClosedExtension.locallyCountableSpace_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ is
[locally countable](../properties/locally-countable.md) if and only if $X$ is.

## Proof

Write $p$ for the new point. If $X$ is locally countable, each $x \in X$
has a countable open neighbourhood $U$ in $X$. Then $U \cup \{p\}$ is a
countable open neighbourhood of $x$ in $X^+$, and $\{p\}$ itself is open.
Conversely, countable neighbourhoods in the extension restrict to countable
neighbourhoods in $X$. $\blacksquare$
