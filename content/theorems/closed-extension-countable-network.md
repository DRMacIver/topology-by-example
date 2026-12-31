---
name: Countable networks on closed extensions
kind: transfer
operator: closed-extension
rule: iff-all
property: countable-network
status: lean
lean: TopologyByExample.ClosedExtension.countableNetwork_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+=X\cup\{p\}$
has a [countable network](../properties/countable-network.md) if and
only if $X$ does.

## Proof

Adjoin $\{p\}$ to a countable network of $X$. At $p$ this singleton
is contained in every neighbourhood. At $x\in X$ the trace of any open
neighbourhood is open in $X$ and contains a member of the original
network containing $x$.

Conversely, take traces on $X$ of a countable network of $X^+$.
Given $x\in X$ in an open set $V$ of $X$, there is a network member
containing $x$ and contained in $V\cup\{p\}$. Its trace contains $x$
and lies in $V$. $\blacksquare$
