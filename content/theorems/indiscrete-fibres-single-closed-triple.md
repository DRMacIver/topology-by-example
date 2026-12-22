---
name: Doubling the third point of a closed triple
kind: general
concerns: {properties: [artinian, t0, connected, finite, has-closed-point, has-isolated-point, has-cut-point, collectionwise-hausdorff, pseudonormal, van-douwen-d-space, locally-injectively-path-connected, abelian-homeomorphism-group, finite-homeomorphism-group, torsion-homeomorphism-group, nontrivial-point-stabilizers, homeomorphism-fixed-point-property, finitely-many-open-sets, second-countable, weight-at-most-c, locally-countable, locally-finite, rigid]}
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.double_third
---
## Statement

Let $X$ be an infinite connected [rigid](../properties/rigid.md)
Artinian T₀ space with a [closed triple](closed-triple-embedding.md).
There is a non-T₀ Artinian space $Y$ with Kolmogorov quotient
homeomorphic to $X$ and the same size, basis, local, separation and
cut point conclusions as in the
[finite construction](indiscrete-fibres-finite-closed-triple.md)
with isolated points retained. In particular $Y$ has isolated and
closed points and fails collectionwise Hausdorffness, pseudonormality
and the D-space condition.

Its homeomorphism group is finite and abelian. Every homeomorphism
has a fixed point and some point has trivial stabilizer.

## Proof

Of the three closed points $b,c,d$, let $b,c$ have a common
generisation. Give $d$ a doubleton fibre and use singletons
elsewhere. The [single doubleton calculation](single-doubleton-indiscrete-fibres.md)
applies. In particular rigidity leaves just the identity and the
exchange of the two points above $d$, which proves the assertions
about the group. A closed point of $X$ cannot be isolated, by
connectedness. Thus all isolated points are retained. As in the
[finite construction](indiscrete-fibres-finite-closed-triple.md),
the pair $b,c$ obstructs separation and the doubleton at $d$
prevents a closed discrete kernel. $\blacksquare$
