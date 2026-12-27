---
name: 'Size for nondiscrete targets'
order: 12
status: lean
lean: TopologyByExample.OrdinalFunction.nondiscrete_size
when: [nondiscrete]
---
## Statement

If $G$ is nondiscrete, then
$|H_\alpha(G)|=(\aleph_\alpha)^{\aleph_0}$.

## Proof

*Upper bound.* The group is a [$W$-space](../values/game.md)
and hence [Fréchet–Urysohn](../../../theorems/w-space-implies-frechet-urysohn.md).
Each function is therefore the limit of a sequence in a fixed
[dense subset of size $\aleph_\alpha$](invariants.md). Each such
sequence has at most one limit by Hausdorffness.

*Lower bound.* Since a nonisolated point can be translated to
zero, metrizability gives nonzero $y_n$ converging to zero.
Choose distinct successor ordinals $s(n,i)<\kappa$ for all
$(n,i)\in\mathbb N\times[0,\kappa)$. Given a sequence $(i_n)$ in
$[0,\kappa)$ use value $y_n$ at $s(n,i_n)$ and zero elsewhere.
An open set missing zero has open inverse image since each chosen
point is isolated. An open set containing zero has inverse image
with finite complement. Hence the function is continuous, and
its nonzero set recovers the sequence. $\blacksquare$
