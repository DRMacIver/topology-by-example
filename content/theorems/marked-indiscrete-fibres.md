---
name: Keeping selected isolated and closed points in a finite space with indiscrete fibres
kind: general
concerns:
  properties: [finite, t0, connected, has-isolated-point, has-closed-point, has-focal-point,
    has-cut-point, homeomorphism-fixed-point-property, abelian-homeomorphism-group,
    collectionwise-hausdorff, pseudonormal, locally-injectively-path-connected]
status: lean
lean: TopologyByExample.MarkedFibres.realize
---
## Statement

Let $X$ be a [connected](../properties/connected.md)
[finite](../properties/finite.md) [T₀](../properties/t0.md) space with
an isolated point, a closed point and no
[focal point](../properties/has-focal-point.md). Let $\kappa\geq 3$
be a cardinal. If $X$ has no [cut point](../properties/has-cut-point.md),
choose independently whether to retain an isolated point and whether to
retain a closed point. If $X$ has a cut point, choose to retain both.

There is a space $Y$ with Kolmogorov quotient homeomorphic to $X$
having the following properties.

* $|Y|\geq\kappa$. The space is finite exactly for finite $\kappa$,
  and $|Y|=\kappa$ for infinite $\kappa$.
* It has [isolated](../properties/has-isolated-point.md) and
  [closed](../properties/has-closed-point.md) points as prescribed.
  It has a cut point exactly when $X$ does.
* Its homeomorphism group is
  [nonabelian](../properties/abelian-homeomorphism-group.md).
  It has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
  exactly when at least one point was retained.
* It is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
  If $\kappa$ is uncountable and no closed point was retained,
  it is [pseudonormal](../properties/pseudonormal.md).
* If $\kappa\geq\mathfrak c$ and no isolated point was retained,
  it is [locally injectively path connected](../properties/locally-injectively-path-connected.md).

## Proof

Choose an isolated point $a$ and a closed point $b$. If there is a cut
point, include one among $a,b$. Indeed, a cut point is either isolated
or closed. To see this, write its complement as a union of two disjoint
nonempty relatively open sets. Extend them to open sets of $X$. If
both extensions contain the cut point, their intersection is its
singleton. If neither does, the singleton is closed. If just one does,
the extensions disconnect $X$.

No point is both isolated and closed, since a clopen singleton would be
the whole space, giving a focal point. There is a second closed point
$c\ne b$. Indeed, some point does not specialise to $b$ and its closure
contains a closed point, by compactness and the T₀ condition.

Take [indiscrete fibres](indiscrete-fibres-prescribed-sizes.md) over $X$.
Use a singleton at each of $a,b$ chosen for retention and a fibre of
size $\kappa$ at every other point. The base is T₀, so it is the
Kolmogorov quotient. The fibre above $c$ has size $\kappa$, giving the
lower bound. A finite union of fibres of size at most $\kappa$ has
size at most $\kappa$ for infinite $\kappa$, and is finite otherwise.
The [endpoint](indiscrete-fibres-closed-isolated.md) and
[cut point](indiscrete-fibres-cut-point.md) criteria give the prescribed
points.

Two transpositions of the fibre at $c$ sharing one point extend to
noncommuting homeomorphisms. Each retained point is fixed by every
homeomorphism, since it is the only isolated point or the only closed
point. Without retained points all fibres admit
[fixed-point-free permutations](indiscrete-fibres-fixed-points.md).

At most one point is closed, proving
[collectionwise Hausdorffness](indiscrete-fibres-collectionwise-hausdorff.md).
Every nonempty closed set contains the whole fibre above some closed
point of $X$. With no retained closed point and $\kappa$ uncountable,
this rules out nonempty countable closed sets, giving pseudonormality.
Finally, if no isolated point was retained and $\kappa\geq\mathfrak c$,
the [local path criterion](indiscrete-fibres-local-injective-paths.md)
applies. $\blacksquare$
