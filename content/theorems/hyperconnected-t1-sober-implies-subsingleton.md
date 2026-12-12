---
name: A hyperconnected sober T₁ space has at most one point
kind: implication
hypotheses: [hyperconnected, t1, sober]
conclusion: subsingleton
status: lean
lean: TopologyByExample.subsingleton_of_hyperconnected_t1_sober
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md)
[sober](../properties/sober.md) [$T_1$](../properties/t1.md) space
[has at most one point](../properties/subsingleton.md).

## Proof

Suppose $X$ is nonempty. The whole space is an irreducible closed set,
since its expression as a union of two proper closed sets would yield
two disjoint nonempty open sets by taking complements. Sobriety gives
a point $x$ with $X=\overline{\{x\}}$. Since $X$ is $T_1$, this closure
is just $\{x\}$. $\blacksquare$

For example, [Van Douwen's space](../spaces/van-douwen-space/index.md)
is [hyperconnected](../spaces/van-douwen-space/hyperconnected.md) and
[$T_1$](../spaces/van-douwen-space/t1.md) with underlying set $\mathbb N$.
Thus it is not sober, even though it is
[compact](../spaces/van-douwen-space/compact.md) and
[KC](../spaces/van-douwen-space/kc-space.md).
