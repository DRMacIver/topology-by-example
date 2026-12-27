---
name: 'The generic omega limit of the critical point'
status: lean
lean: TopologyByExample.MandelbrotBoundary.residual_omegaLimit
order: 36
---
## Statement

For a residual set of $c\in B$ the omega limit of $0$ is the
entire filled Julia set $K_c$. Thus every neighbourhood of each
point of $K_c$ is visited at arbitrarily large times.

## Proof

The [orbit closure is generically $K_c$](dense-critical-orbit.md).
At every boundary parameter the filled set is
[connected](../../../families/filled-quadratic-julia-sets/results/connectedness.md)
and has more than one point. For instance it contains the two fixed
points when they are distinct, and at the double fixed point $1/2$
it also contains the preimage $-1/2$. Hence it is perfect.
By the [tail lemma](../../../theorems/perfect-orbit-tails.md) the
closure of each tail of the critical orbit is still $K_c$. $\blacksquare$
