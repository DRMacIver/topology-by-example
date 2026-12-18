---
name: First countability of finite support extensions
kind: transfer
operator: finite-support-extension
rule: iff-all
property: first-countable
status: lean
lean: TopologyByExample.FiniteSupportExtension.firstCountable_iff
---
## Statement

The [finite support extension](../operators/finite-support-extension.md)
is first countable if and only if $X$ is first countable.

## Proof

Suppose $X$ is first countable. Since
[$X$ is open](finite-support-extension-open-embedding.md), its countable
local bases still work at original points. At $v_A$ choose for each
$x\in A$ an open set $U_x$ from a fixed countable local base at $x$.
The sets
$$
\{v_B:B\subseteq A\}\cup\bigcup_{x\in A}U_x
$$
are open and form a countable family since $A$ is finite. Every open
neighbourhood of $v_A$ contains all these subvertices and its trace
on $X$ contains $A$, so it contains one such set. Conversely, first
countability passes to subspaces. $\blacksquare$
