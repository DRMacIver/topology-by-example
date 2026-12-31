---
name: 'Finite generation of fundamental groups from vanishing Euler characteristic in dimension at most one under semilocal contractibility'
kind: implication
hypotheses: [dim-at-most-one, countably-paracompact, meta-lindelof, semilocally-contractible, euler-characteristic-zero]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.SemilocallySimple.fg_pi1_of_euler
lean_proof: "@TopologyByExample.CWComplexes.SemilocallySimple.fg_pi1_of_euler X t h1 h2 h3 h5 (@TopologyByExample.LiftedGroups.contract X t h4)"
---
## Statement

Let $X$ be a [countably paracompact](../properties/countably-paracompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space of
[dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [semilocally contractible](../properties/semilocally-contractible.md).
If $X$ has [vanishing Euler characteristic](../properties/euler-characteristic-zero.md),
then it has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

At each point take an open neighbourhood whose inclusion in $X$
is nullhomotopic. Every loop in the neighbourhood contracts in $X$.
Consequently any two paths in this open neighbourhood with the same
endpoints are homotopic relative to their endpoints in $X$.
Thus for each $x\in X$, every
[countable subgroup](order-two-countable-subgroups.md) of
$G=\pi_1(X,x)$ is free.

Vanishing Euler characteristic includes the finite-dimensionality
of $H_1(X;\mathbb Q)$. The
[finite first Betti number criterion](countable-subgroups-finite-betti.md)
therefore gives finite generation of $G$. $\blacksquare$
