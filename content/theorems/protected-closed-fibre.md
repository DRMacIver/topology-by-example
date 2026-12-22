---
name: Preserving one closed point while varying fibre sizes
kind: general
concerns:
  properties: [finite, t0, has-isolated-point, has-closed-point, collectionwise-hausdorff,
    van-douwen-d-space, homeomorphism-fixed-point-property, pseudonormal,
    locally-injectively-path-connected]
status: lean
lean: TopologyByExample.MarkedFibres.UnitSites.realize
---
## Statement

Let $X$ be a finite [T₀ space](../properties/t0.md). Suppose it has
a [closed point](../properties/has-closed-point.md) $z$ whose least
open neighbourhood is closed. Require that no other singleton is clopen.
Suppose there are three further distinct closed points $b,c,t$, with
$b,c$ sharing a generisation. Suppose also that there are two distinct
nonclosed [isolated points](../properties/has-isolated-point.md) $a,u$.

Choose an infinite cardinal $\kappa$ and prescribe which of four
properties hold, subject to the following restrictions.

* If [collectionwise Hausdorffness](../properties/collectionwise-hausdorff.md)
  fails, $z$ must be isolated.
* The [D-space property](../properties/van-douwen-d-space.md) requires
  failure of collectionwise Hausdorffness.
* [Pseudonormality](../properties/pseudonormal.md) requires
  collectionwise Hausdorffness and uncountable $\kappa$.
* [Local injective path connectedness](../properties/locally-injectively-path-connected.md)
  requires $\kappa\ge\mathfrak c$.

Then there is a non-T₀ space $Y$ of size $\kappa$ with Kolmogorov
quotient $X$ and precisely the prescribed answers to these four tests.
It has a closed point and has an isolated point exactly when $z$ is
isolated. Every homeomorphism has a [fixed point](../properties/homeomorphism-fixed-point-property.md).

## Proof

Mark $z$. If collectionwise Hausdorffness is to fail, mark $b,c$ as
well. Mark all closed points if the D-space property is desired.
Use [indiscrete fibres](indiscrete-fibres-prescribed-sizes.md) of size
one over the marks and size $\kappa$ elsewhere, subject to two changes.

* For failure of pseudonormality give $b$ a doubleton if it is unmarked.
* For failure of local injective path connectedness give $a$ a doubleton.

The fibre over $u$ still has size $\kappa$. The only possible
[isolated point](indiscrete-fibres-closed-isolated.md) lies over $z$.
If $z$ is isolated, this point is unique. Otherwise $z$ is the only
marked closed point. Either uniqueness forces a fixed point.

The [separation test](indiscrete-fibres-collectionwise-hausdorff.md)
detects the marked pair $b,c$ exactly when requested. The mark at
$t$ detects whether every closed point is marked, the criterion for
[closed discrete kernels](indiscrete-fibres-closed-kernels.md).

When the fibre over $b$ is countable, it cannot be separated from
the closed fibre over $c$. When pseudonormality is requested, every
closed point except $z$ has an uncountable fibre. Thus a point with
countable closure in $Y$ projects to a point specialising to $z$.
The least neighbourhood of $z$ is closed, so any point sharing a
generisation with such a point also specialises to $z$. This verifies
the [pseudonormality criterion](indiscrete-fibres-pseudonormal.md).

Finally the fibre over $a$ violates the
[local path criterion](indiscrete-fibres-local-injective-paths.md)
when small. Otherwise all isolated points have fibres of size at
least $\mathfrak c$, with the possible exception of $z$, whose
singleton fibre is then clopen. $\blacksquare$
