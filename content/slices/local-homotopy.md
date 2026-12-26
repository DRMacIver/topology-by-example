---
name: Local homotopy and paths
properties:
- locally-contractible
- lc
- locally-simply-connected
- lc-one
- weakly-locally-contractible
- weakly-locally-simply-connected
- semilocally-contractible
- semilocally-simply-connected
- locally-connected
- locally-path-connected
- locally-injectively-path-connected
- open-path-components
- compact
- locally-compact
- first-countable
- t0
- separable
- paracompact
- sigma-compact
- sequential
order: 18
sparse:
  witnesses: certificates/local-homotopy/witnesses.json
---
A neighbourhood may contract inside a slightly larger one even when it
cannot contract in itself. In the
[descending two-spheres](../spaces/descending-spheres/index.md) every
neighbourhood of a distinguished point $p$ contains a smaller one that
[contracts in it](../spaces/descending-spheres/lc.md).
There is even a [basis of simply connected open sets](../spaces/descending-spheres/locally-simply-connected.md).
Yet $p$ has [no contractible neighbourhood](../spaces/descending-spheres/weakly-locally-contractible.md).
Each neighbourhood, open or otherwise, has a
[six-point retract](../spaces/descending-spheres/results/retracts.md)
with [nonzero homology in positive degree](../spaces/mccord-six-point-two-sphere/acyclic.md).

Taking the [product with the right order interval](../spaces/descending-spheres-times-right-interval/index.md)
gives [injective paths in small neighbourhoods](../theorems/product-locally-path-connected-injectively-path-connected.md)
while [preserving the obstruction](../theorems/lifting-neighbourhood-retracts.md).
Starting with the [descending circles](../spaces/descending-circles/index.md)
gives a [product](../spaces/descending-circles-times-right-interval/index.md)
that is still [$LC$](../theorems/product-lc.md) but in which one point has
[no simply connected neighbourhood](../spaces/descending-circles-times-right-interval/weakly-locally-simply-connected.md).
In either example an [open extension](../operators/open-extension.md)
makes the whole space [contractible](../theorems/open-extension-contractible.md)
while leaving the original space [open](../theorems/open-extension-open-subspace.md).
This separates the existence of one good neighbourhood from the existence
of a basis of them.

The first twelve properties are
[locally contractible](../properties/locally-contractible.md),
[$LC$](../properties/lc.md),
[locally simply connected](../properties/locally-simply-connected.md),
[$LC^1$](../properties/lc-one.md),
[weakly locally contractible](../properties/weakly-locally-contractible.md),
[weakly locally simply connected](../properties/weakly-locally-simply-connected.md),
[semilocally contractible](../properties/semilocally-contractible.md),
[semilocally simply connected](../properties/semilocally-simply-connected.md),
[locally connected](../properties/locally-connected.md),
[locally path connected](../properties/locally-path-connected.md),
[locally injectively path connected](../properties/locally-injectively-path-connected.md)
and having [open path components](../properties/open-path-components.md).
The last eight are [compact](../properties/compact.md),
[locally compact](../properties/locally-compact.md),
[first countable](../properties/first-countable.md),
[$T_0$](../properties/t0.md), [separable](../properties/separable.md),
[paracompact](../properties/paracompact.md),
[σ-compact](../properties/sigma-compact.md) and
[sequential](../properties/sequential.md).

There are 56 possible combinations of the first twelve properties and
114 of the last eight. Every pair occurs, giving $56\cdot114=6{,}384$
possibilities in all. The key is that each of the twenty properties holds
on a finite [disjoint sum](../operators/sum.md) precisely when it holds
on every summand. For each property required to fail, extend the desired
positive properties to a maximal set allowed by the implications and
still omitting that property. There are just 22 such maximal sets.
Each has an example, so the sum of the chosen examples has
exactly the prescribed properties. The
[one-point space](../spaces/one-point-space/index.md) has all twenty.
