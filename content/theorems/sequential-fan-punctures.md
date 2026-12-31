---
name: 'Fréchet selection using realcompact punctured spaces'
kind: general
concerns:
  properties: [countable-fan-tightness, sequential, frechet-urysohn, t2, realcompact]
status: lean
lean: TopologyByExample.FanTightness.frechet_of_punctures
---
## Statement

Let $X$ be [Hausdorff](../properties/t2.md) and
[sequential](../properties/sequential.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
If each $X\setminus\{x\}$ is [realcompact](../properties/realcompact.md),
then $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Take $x\in\overline A\setminus A$ and an ultrafilter $p$ containing
$A$ and converging to $x$. Its trace on $Y=X\setminus\{x\}$ has no
limit in $Y$ by Hausdorffness. There is a continuous $f:Y\to\mathbb R$
with $\{y:|f(y)|\ge n\}\in p$ for each $n$. Indeed, if every
coordinate were bounded on some member of $p$, compact intervals
would supply limits for all coordinates. The image ultrafilter under
real evaluation would converge, with limit in the closed image of
$Y$, giving a limit in $Y$.

Set $V_n=\{x\}\cup\{y\in Y:|f(y)|\ge n\}$. These sets are closed
in $X$ since $Y$ is open, and decrease to $\{x\}$. As $A\cap V_n\in p$,
each such intersection has $x$ in its closure. The
[finite selection argument](sequential-fan-selection.md) now applies.
$\blacksquare$
