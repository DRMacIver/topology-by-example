---
name: A closed extension is ultraconnected iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: ultraconnected
status: lean
lean: TopologyByExample.ClosedExtension.ultraconnectedSpace_iff
---
## Statement

$X^+$ is [ultraconnected](../properties/ultraconnected.md) if and only if $X$ is ultraconnected.

## Proof

The set $X$ is closed in $X^+$, its complement $\{p\}$ being open, so for $x \in X$ the closure of $\{x\}$ in $X^+$ lies in $X$ and equals the closure of $\{x\}$ in $X$. The closure of $\{p\}$ is all of $X^+$, since every nonempty open set contains $p$.

*If $X$ is ultraconnected.* Let $z, w \in X^+$. If one of them is $p$, the closure of $\{p\}$ is $X^+$, which contains the other point, so the two closures meet. Otherwise $z, w \in X$, and their closures in $X^+$ are their closures in $X$, which meet.

*If $X^+$ is ultraconnected.* Let $x, y \in X$. Their closures in $X^+$ meet, and these are their closures in $X$. $\blacksquare$
