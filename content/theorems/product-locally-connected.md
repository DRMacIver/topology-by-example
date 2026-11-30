---
name: A product of two nonempty spaces is locally connected iff both factors are
kind: transfer
operator: product
rule: iff-all
property: locally-connected
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.locallyConnectedSpace_prod_iff
references:
  - {source: willard, locator: "27.13"}
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is
[locally connected](../properties/locally-connected.md) if and only if $X$ and $Y$
are both locally connected.

## Proof

*If $X$ and $Y$ are locally connected.* Let $N$ be a neighbourhood of $(x, y)$. It
contains an open box $U \times V$ with $x \in U$ and $y \in V$. Choose open
connected sets $U'$ and $V'$ with $x \in U' \subseteq U$ and
$y \in V' \subseteq V$. Then $U' \times V'$ is open, it lies in $N$, and it is
connected by the theorem that
[a product of two nonempty spaces is connected iff both factors are](product-connected.md).

*If $X \times Y$ is locally connected.* We use the form of local connectedness by
neighbourhood bases of connected sets. Since $Y$ is nonempty, we may choose $y \in Y$. Let $N$ be a neighbourhood of $x \in X$. Then $N \times Y$ is a
neighbourhood of $(x, y)$, so it contains an open connected set $W \ni (x, y)$,
and $W$ contains an open box $U \times V \ni (x, y)$. The image of $W$ under the
continuous projection to $X$ is connected, contains $U$, so it is a neighbourhood
of $x$, and lies in $N$. Exchanging the roles of $X$ and $Y$ gives the same for
$Y$. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction
only: if $Y$ is empty, then $X \times Y$ is empty, and so locally connected, whatever $X$ is.
