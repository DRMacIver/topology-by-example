---
name: Local networks and π-bases
properties:
- dense-isolated-points
- locally-ccc
- locally-lindelof
- locally-separable
- countable-pi-character
- sigma-locally-finite-network
- sigma-locally-finite-pi-base
- locally-countable-network
- locally-countable-k-network
- sigma-locally-finite-k-network
order: 23
sparse:
  witnesses: certificates/local-networks/witnesses.json
---
How much of a network survives on a small neighbourhood? Only
countably many members of a locally finite family can meet a given
[Lindelöf neighbourhood](../properties/locally-lindelof.md). Hence
a σ-locally finite network gives
[a countable network locally](../theorems/locally-lindelof-sigma-locally-finite-network-imply-locally-countable-network.md).
The same argument works for
[$k$-networks](../theorems/locally-lindelof-sigma-locally-finite-k-network-imply-locally-countable-k-network.md).
For a σ-locally finite $\pi$-base it gives
[local separability](../theorems/locally-lindelof-sigma-locally-finite-pi-base-imply-locally-separable.md).

Three examples illustrate the limits of these conclusions.

* In the [particular point layers](../spaces/particular-point-layers/index.md)
  the isolated points form a countable dense set. There is a σ-locally
  finite $k$-network, yet the limit of the layers has no Lindelöf
  neighbourhood.
* In the [space of finite labels](../spaces/labelled-cones/index.md)
  the countable chain condition and countable $\pi$-character coexist
  with a σ-locally finite $k$-network. No neighbourhood is separable.
* The [ultrafilter columns](../spaces/refined-rational-columns/index.md)
  have countable neighbourhoods, countable $\pi$-character and a
  σ-locally finite $k$-network. Any choice of nonempty open sets
  inside infinitely many distinct columns fails to be locally finite
  at some apex. There is no σ-locally finite $\pi$-base.

## The remaining implications

A $k$-network is a network, both
[locally](../theorems/locally-countable-k-network-implies-locally-countable-network.md)
and [globally](../theorems/sigma-locally-finite-k-network-implies-sigma-locally-finite-network.md).
A countable network locally gives both
[local Lindelöfness](../theorems/locally-countable-network-implies-locally-lindelof.md)
and [local separability](../theorems/locally-countable-network-implies-locally-separable.md).
In turn local separability gives the
[local countable chain condition](../theorems/locally-separable-implies-locally-ccc.md).

In a locally ccc space, a σ-locally finite $\pi$-base gives
[local separability](../theorems/locally-ccc-sigma-locally-finite-pi-base-imply-locally-separable.md)
and [countable $\pi$-character](../theorems/locally-ccc-sigma-locally-finite-pi-base-imply-countable-pi-character.md).
Dense isolated points give
[local separability](../theorems/dense-isolated-points-locally-ccc-imply-locally-separable.md)
and [countable $\pi$-character](../theorems/dense-isolated-points-locally-ccc-imply-countable-pi-character.md)
under the same local chain condition. Moreover, if the isolated points
are dense, a σ-locally finite network yields a
[σ-locally finite $\pi$-base](../theorems/dense-isolated-points-sigma-locally-finite-network-imply-sigma-locally-finite-pi-base.md)
by retaining just the open singletons.

Exactly $72$ of the $1{,}024$ combinations satisfy these thirteen
implications, and all occur. Sixteen spaces suffice to realise them
using [disjoint sums](../operators/sum.md) of at most three summands.
Each property holds on a sum precisely when it holds on every summand.
