---
name: Countable $k$-networks on closed extensions
kind: transfer
operator: closed-extension
rule: iff-all
property: countable-k-network
status: lean
lean: TopologyByExample.ClosedExtension.countableKNetwork_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+=X\cup\{p\}$
has a [countable $k$-network](../properties/countable-k-network.md)
if and only if $X$ does.

## Proof

Adjoin $\{p\}$ to a countable $k$-network on $X$. Given a compact set
$K$ in $X^+$ inside an open set $U$, first cover $K\cap X$ by finitely
many members of the original $k$-network inside $U\cap X$. This is
possible because [$X$ is closed in $X^+$](closed-extension-closed-subspace.md),
so $K\cap X$ is compact. Add $\{p\}$ if $p\in K$.

Conversely, take the traces on $X$ of a countable $k$-network on $X^+$.
Given $K$ compact in $X$ inside an open set $V$ of $X$, take a finite
cover of $K$ in $X^+$ by network members inside $V\cup\{p\}$.
Their traces cover $K$ inside $V$. $\blacksquare$
