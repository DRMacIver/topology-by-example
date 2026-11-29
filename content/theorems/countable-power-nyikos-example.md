---
name: The countable power of a separable, first countable, countably compact, noncompact Hausdorff space is again one, and is not weakly locally compact
kind: general
status: lean
lean: TopologyByExample.nyikos_pi_nat
concerns:
  properties: [first-countable, separable, t2, countably-compact, compact, weakly-locally-compact]
  operators: [countable-power]
---
## Statement

Let $Y$ be a [first countable](../properties/first-countable.md),
[separable](../properties/separable.md),
[countably compact](../properties/countably-compact.md) Hausdorff space that is
not compact. Then its countable power $Y^{\mathbb{N}}$ is first countable,
separable, countably compact and Hausdorff, it is not compact, and it is not
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

The space $Y^{\mathbb{N}}$ is
[first countable](countable-power-first-countable.md),
[separable](countable-power-separable.md) and
[Hausdorff](countable-power-t2.md), since a countable power has each of these
properties exactly when the space does. The space $Y$ is sequentially compact,
since [first countable spaces are Fréchet–Urysohn](first-countable-implies-frechet-urysohn.md),
[Fréchet–Urysohn spaces are sequential](frechet-urysohn-implies-sequential.md) and
[sequential countably compact spaces are sequentially compact](sequential-countably-compact-implies-sequentially-compact.md).
So $Y^{\mathbb{N}}$ is [sequentially compact](countable-power-sequentially-compact.md),
hence countably compact, since
[sequentially compact spaces are countably compact](sequentially-compact-implies-countably-compact.md).
Since $Y$ is not compact, $Y^{\mathbb{N}}$ is
[not compact](countable-power-compact.md) and
[not weakly locally compact](countable-power-weakly-locally-compact.md).
$\blacksquare$
