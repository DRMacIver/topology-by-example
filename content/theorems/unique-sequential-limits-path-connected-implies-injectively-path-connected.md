---
name: "Unique sequential limits, Path connected implies Injectively path connected"
kind: implication
hypotheses: [unique-sequential-limits, path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace
---
## Statement

Every [path connected](../properties/path-connected.md) space with [unique sequential limits](../properties/unique-sequential-limits.md) is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Let $X$ be such a space, let $x$ and $y$ be distinct points of $X$, and let
$\gamma : [0,1] \to X$ be a path from $x$ to $y$. Put $s \sim t$ if $\gamma(s) = \gamma(t)$.

*This relation is closed in $[0,1]^2$.* Let $(s_n, t_n) \to (s, t)$ with $s_n \sim t_n$ for every
$n$. The sequence $\gamma(s_n) = \gamma(t_n)$ converges to $\gamma(s)$ and to $\gamma(t)$, so
$\gamma(s) = \gamma(t)$.

Let $Q = [0,1]/{\sim}$ be the quotient space and $q : [0,1] \to Q$ the quotient map. The
[quotient of a compact Hausdorff space by a closed equivalence relation is Hausdorff](closed-relation-compact-quotient.md), so $Q$ is Hausdorff.
The map $\gamma$ induces a continuous injection $\bar\gamma : Q \to X$ with
$\bar\gamma \circ q = \gamma$. Now $q$ is a path in $Q$ from $q(0)$ to $q(1)$, and these points
differ because $x \ne y$. A
[path in a Hausdorff space between distinct points contains an injective one](hausdorff-path-contains-arc.md),
so there is an injective path $\delta$ in $Q$ from $q(0)$ to $q(1)$. The composite
$\bar\gamma \circ \delta$ is an injective path in $X$ from $x$ to $y$. $\blacksquare$
