---
name: A closed extension is $\omega$-Lindelöf if and only if the original space is
kind: transfer
operator: closed-extension
rule: iff-all
property: omega-lindelof
status: lean
lean: TopologyByExample.ClosedExtension.omegaLindelof_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ is
[$\omega$-Lindelöf](../properties/omega-lindelof.md) if and only if
$X$ is $\omega$-Lindelöf.

## Proof

Given an $\omega$-cover of $X$, adjoin the extra point $p$ to each
member. This gives an $\omega$-cover of $X^+$, and any countable
$\omega$-subcover restricts to one on $X$.

Conversely, given an $\omega$-cover of $X^+$, take the traces on $X$
of the members containing $p$. Each trace is proper, and any finite
$F\subseteq X$ lies in one of them since some member of the cover
contains $F\cup\{p\}$. A countable $\omega$-subcover by traces gives
one of $X^+$ on putting $p$ back. $\blacksquare$
