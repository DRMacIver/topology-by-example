---
name: The stabiliser of a connected summand has at most two double cosets
kind: general
concerns: {properties: [connected, finite-homeomorphism-group, countable-homeomorphism-group], operators: [sum]}
status: lean
lean: TopologyByExample.IndependentProjection.two_double_cosets
---
## Statement

Suppose that $X$ is [connected](../properties/connected.md). Let $H$
be the group of self-homeomorphisms of the [sum](../operators/sum.md)
$X\sqcup Y$, and let $K$ be the subgroup preserving both summands.
There is a $t\in H$ such that
$$
H=K\cup KtK.
$$

## Proof

If $H=K$ take $t$ to be the identity. Otherwise fix $t\in H\setminus K$.
For $h\in H\setminus K$ both $t(X)$ and $h(X)$ are contained in $Y$,
since any image of $X$ meeting $X$ equals $X$ by connectedness and
clopenness.

The map $ht^{-1}$ carries $t(X)$ onto $h(X)$. By
[correcting moves across the summands](sum-connected-correction.md)
we obtain $k\in K$ agreeing with $ht^{-1}$ throughout $t(X)$.
Thus $kt$ agrees with $h$ on $X$, so $(kt)^{-1}h$ fixes $X$
pointwise and belongs to $K$. This puts $h$ in $KtK$. $\blacksquare$
