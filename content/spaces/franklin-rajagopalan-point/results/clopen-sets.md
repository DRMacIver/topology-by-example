---
name: 'The sets $D_\alpha$ are open and closed'
status: lean
lean: TopologyByExample.FranklinRajagopalanPoint.isClopen_image_downSet
order: 3
---
## Statement

For every index $\alpha$, the set $D_\alpha$ is open and closed in $Z$.

## Proof

The set $D_\alpha$ is open in $X$, and $X$ is
[an open subspace of $Z$](open-subspace.md), so $D_\alpha$ is open in $Z$. Its
complement is $\{\infty\} \cup (X \setminus D_\alpha)$. The set $X \setminus D_\alpha$ is
open in $X$, since $D_\alpha$ is closed in $X$ by the result that
[the basic sets are compact, open and closed](../../franklin-rajagopalan-space/results/basic-sets-compact-clopen.md).
The natural numbers in $D_\alpha$ are those of $C_\alpha$, so $N(\alpha, \emptyset)$
misses $D_\alpha$. So the complement of $D_\alpha$ is open. $\blacksquare$

Likewise a singleton $\{n\}$ of a natural number is open and closed: it is open in
$X$, and its complement contains $N(\alpha, \{n\})$ for any index $\alpha$ and is
open in $X$ away from $\infty$.
