---
name: Finiteness of the homeomorphism group for a non-T₀ space with a trivial point stabilizer
kind: implication
hypotheses: [~nontrivial-point-stabilizers, ~t0]
conclusion: finite-homeomorphism-group
status: lean
lean: TopologyByExample.PointStabilizers.finite_of_not_t0
---
## Statement

If $X$ fails to be [T₀](../properties/t0.md) and has a
[trivial point stabilizer](../properties/nontrivial-point-stabilizers.md),
then its [homeomorphism group is finite](../properties/finite-homeomorphism-group.md).

## Proof

Choose a point $x$ with trivial stabilizer. Evaluation at $x$ is injective on
the homeomorphism group, since $f(x)=g(x)$ implies that $g^{-1}f$ fixes $x$
and hence is the identity.

Take distinct points $a,b$ that belong to exactly the same open sets.
Their transposition $\tau$ preserves every open set and is therefore a
homeomorphism. For any homeomorphism $f$, the distinct maps $f$ and $\tau f$
must differ at $x$. Thus $f(x)$ belongs to $\{a,b\}$. Evaluation at $x$
now gives at most two homeomorphisms, so the identity and $\tau$ exhaust
the group. $\blacksquare$
