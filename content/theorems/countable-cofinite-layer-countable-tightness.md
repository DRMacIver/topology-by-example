---
name: Countable tightness after adding a countable cofinite layer
kind: transfer
operator: countable-cofinite-layer
rule: iff-all
property: countable-tightness
status: lean
lean: TopologyByExample.CofiniteLayer.countablyTightSpace_iff
---
## Statement

The [countable cofinite layer extension](../operators/countable-cofinite-layer.md)
of $X$ has [countable tightness](../properties/countable-tightness.md)
if and only if $X$ does.

## Proof

Suppose $X$ has countable tightness and $z\in\overline A$ in the extension.
Write $A=(A\cap X)\cup(A\setminus X)$. If $z$ is in the closure
of the second set, this set itself is a countable witness.
Otherwise $z$ is in the closure of $A\cap X$, hence lies in the
closed copy of $X$. Countable tightness in $X$ supplies a countable
witness there.

Conversely, for $A\subseteq X$, any countable subset of $A$ witnessing
closure at $x\in X$ in the extension does so also in $X$. $\blacksquare$
