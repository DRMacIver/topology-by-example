---
name: Simultaneous approximation in the countable power
order: 2
status: lean
lean: TopologyByExample.Alpha.PowerMatrices.frechet_power
---
## Statement

Let $X$ be a [matrix space with the four test conditions](../index.md).
Its countable power $X^{\mathbb N}$ is
[Fréchet–Urysohn](../../../properties/frechet-urysohn.md).

## Proof

Let $x\in\overline A$ in $X^{\mathbb N}$. The space $X$ is countable,
so its [countable power has a countable network](../../../theorems/countable-power-countable-network.md).
In particular it has [countable tightness](../../../theorems/locally-countable-network-implies-countable-tightness.md).
Take a countable $S\subseteq A$ with $x\in\overline S$.

Each request in the [fourth condition](../index.md) describes a
neighbourhood of $x$. At an isolated coordinate it asks for equality.
At a corner coordinate it excludes a test set or singleton apart from
the corner, and each admissible set meets the excluded set only
finitely. Thus a point of $S$ meets any finite list of requests.

Choose the sequence in $S$ given by the fourth condition. In each
isolated coordinate the sequence is eventually constant at its target.
In a corner coordinate its range is admissible, so only finitely many
values of that range lie outside any given neighbourhood. Each such
value is eventually avoided by the corresponding singleton request.
Hence the sequence converges to $x$ in every coordinate, as required.
$\blacksquare$
