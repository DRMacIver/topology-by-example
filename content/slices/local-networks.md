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
Only countably many members of a locally finite family can meet a
given Lindelöf subspace. Hence in a
[locally Lindelöf](../properties/locally-lindelof.md) space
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

Exactly $72$ combinations satisfy these thirteen implications, and
all occur. Each property holds on a [disjoint sum](../operators/sum.md)
precisely when it holds on every summand. Sums of at most three of the
following sixteen spaces realise every combination.

* The [discrete natural numbers](../spaces/discrete-naturals/index.md) have all ten properties.
* The [rationals](../spaces/rationals/index.md) lack only a dense set of isolated points.
* The [MAD Ψ-space](../spaces/mad-psi-space/index.md) lacks only a σ-locally finite $k$-network.
* The [countably branching fan](../spaces/branch-fan/index.md) lacks only the two $k$-network conditions.
* The [scale partition with column limits](../spaces/column-gap-scale/index.md) lacks only a σ-locally finite network and a σ-locally finite $k$-network.
* The [ultrafilter space from changes of single coordinates](../spaces/cofinal-flips/index.md) lacks only the four network and $k$-network conditions.
* The [first uncountable ordinal](../spaces/omega-one/index.md) lacks only the three σ-locally finite families.
* The [particular point layers](../spaces/particular-point-layers/index.md) lack only local Lindelöfness and the two local network conditions.
* The [ultrafilter columns](../spaces/refined-rational-columns/index.md) lack only a dense set of isolated points and a σ-locally finite $\pi$-base.
* The [countable direct sum of real lines](../spaces/real-direct-sum/index.md) lacks only these two properties and countable $\pi$-character.
* The [initial chains of an Aronszajn tree](../spaces/initial-chains/index.md) have only the local countable chain condition, local Lindelöfness and countable $\pi$-character.
* The [space of finite labels](../spaces/labelled-cones/index.md) has only the local countable chain condition, countable $\pi$-character, a σ-locally finite network and a σ-locally finite $k$-network.
* The [fan of fences](../spaces/fence-fan/index.md) has only a dense set of isolated points, countable $\pi$-character and the three σ-locally finite families.
* The [Fortissimo space with row deletions](../spaces/fortissimo-rows/index.md) has only a dense set of isolated points and the three σ-locally finite families.
* The [cross fan](../spaces/cross-fan/index.md) has only a dense set of isolated points, local Lindelöfness and countable $\pi$-character.
* The [Dieudonné plank](../spaces/dieudonne-plank/index.md) has only a dense set of isolated points and local Lindelöfness.
