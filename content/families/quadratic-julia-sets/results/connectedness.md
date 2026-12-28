---
name: 'The Julia connectedness locus'
status: lean
lean: TopologyByExample.isConnected_juliaSet_iff
order: 1
---
## Statement

$J_c$ is connected if and only if $c\in M$.

## Proof

For every $c$ the exterior of $K_c$ is connected. In fact every iterate
is bounded by
$\max(2,|c|)$ on $K_c$. A bounded complementary domain would have boundary
in $K_c$, so the maximum modulus principle would give the same bound
throughout that domain for every iterate.

If $c\in M$, the [filled set is connected](../../filled-quadratic-julia-sets/results/connectedness.md).
In the sphere, $K_c$ and the closure of its exterior are continua covering
the sphere. Their intersection $J_c$ is connected by unicoherence.
If $c\notin M$, the [Cantor description](cantor.md) gives disconnection. $\blacksquare$
