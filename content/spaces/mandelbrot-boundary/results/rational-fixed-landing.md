---
name: 'The space of nonzero parameters landing at fixed points'
status: lean
lean: TopologyByExample.homeomorph_rat_quadraticFixedLanding
order: 51
---
## Statement

The nonzero parameters $c$ for which some $f_c^n(0)$ is fixed
by $f_c$ form a subspace homeomorphic to $\mathbb Q$.

## Proof

Their [closure is $B$](fixed-landing.md), and they are a subset
of the [countable set of Misiurewicz parameters](rational-misiurewicz.md).
Since $B$ is [perfect](perfect.md) and nonempty, the
[countable subspace criterion](../../../theorems/countable-perfect-closure.md)
applies. $\blacksquare$
