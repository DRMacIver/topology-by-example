---
name: A countable power is quasi-regular iff its base is
kind: transfer
operator: countable-power
rule: iff-all
property: quasi-regular
status: lean
lean: TopologyByExample.QuasiRegularSpace.power_iff
---
## Statement

The countable power $X^{\mathbb N}$ is [quasi-regular](../properties/quasi-regular.md) if and only if $X$ is quasi-regular.

## Proof

*From the base to the power.* Apply the [product theorem](quasi-regular-products.md)
to countably many copies of $X$.

*From the power to the base.* For a nonempty open set $U\subseteq X$, the cylinder
$\{f:f(0)\in U\}$ is nonempty and open. Choose a nonempty open set whose closure lies
inside this cylinder, and a nonempty basic open box $B$ inside that set.
Write $V$ for the zeroth coordinate set of $B$, taking $V=X$ if this coordinate
is unrestricted. Fixing the remaining coordinates of a point in $B$ and varying its
zeroth coordinate over $\overline V$ gives points in $\overline B$.
Thus $V$ is nonempty and open with $\overline V\subseteq U$. $\blacksquare$
