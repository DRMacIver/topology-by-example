---
name: Menger productivity implies countable additivity of finite ω-selection
kind: general
concerns:
  properties: [menger, omega-menger, metrizable, separable]
  operators: [product]
status: lean
lean: TopologyByExample.CoverGames.MengerProductive.omega_iUnion
---
## Statement

Suppose the product of any two separable metrizable
[Menger](../properties/menger.md) spaces is Menger. In any metrizable
space, the union of countably many Menger subspaces is then
[$\omega$-Menger](../properties/omega-menger.md).

In particular, if products of Menger sets of reals are Menger, the
union of two sets of reals satisfying the
[selection principle](selection-principles.md)
$S_{\mathrm{fin}}(\Omega,\Omega)$ satisfies it as well.

## Proof

The empty union is $\omega$-Menger since the empty space has no
$\omega$-cover. For a nonempty family apply the
[countable union theorem](selection-countable-continuous-images.md)
to the inclusions of the subspaces into their union. The union is
Menger, and being metrizable it is
[$\omega$-Menger under the hypothesis](menger-productivity-omega.md).

For the last assertion use the
[product criterion for sets of reals](menger-productivity-real.md).
The property $S_{\mathrm{fin}}(\Omega,\Omega)$ is precisely the
$\omega$-Menger property, which [implies the Menger property](omega-menger-implies-menger.md)
for each of the two summands. $\blacksquare$
