---
name: A product of two nonempty spaces is totally separated iff both factors are
kind: transfer
operator: product
rule: iff-all
property: totally-separated
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.totallySeparatedSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is
[totally separated](../properties/totally-separated.md) if and only if $X$ and $Y$
are both totally separated.

## Proof

We use the form of total separatedness by sets that are both open and closed.

*If $X$ and $Y$ are totally separated.* Let $(x, y) \ne (x', y')$. If $x \ne x'$,
some set $U$, open and closed in $X$, contains $x$ but not $x'$; its preimage
$U \times Y$ under the continuous projection is open and closed, and contains
$(x, y)$ but not $(x', y')$. If $y \ne y'$, the same argument applies to $Y$.

*If $X \times Y$ is totally separated.* Since $Y$ is nonempty, we may choose $y_0 \in Y$; let $e(x) = (x, y_0)$. Let $x \ne x'$ in $X$. Some set $W$,
open and closed in $X \times Y$, contains $(x, y_0)$ but not $(x', y_0)$. Its
preimage $e^{-1}(W)$ under the continuous map $e$ is open and closed, and contains
$x$ but not $x'$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$.
$\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction
only: if $Y$ is empty, then $X \times Y$ is empty, and so totally separated, whatever $X$ is.
