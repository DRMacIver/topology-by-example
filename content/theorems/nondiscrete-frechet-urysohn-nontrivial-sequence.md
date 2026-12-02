---
name: A nondiscrete Fréchet–Urysohn space has a nontrivial convergent sequence
kind: general
status: lean
lean: TopologyByExample.exists_tendsto_ne_of_not_discreteTopology
concerns:
  properties: [discrete, frechet-urysohn]
---
## Statement

If $Y$ is a nondiscrete [Fréchet–Urysohn](../properties/frechet-urysohn.md)
space, there are a sequence $(y_n)$ in $Y$ and a point $y_\infty\in Y$ such that
$y_n\to y_\infty$ and $y_n\ne y_\infty$ for every $n$.

## Proof

Since $Y$ is not discrete, some point $y_\infty$ has a singleton that is not open.
Every neighbourhood of $y_\infty$ therefore meets $Y\setminus\{y_\infty\}$, so
$y_\infty\in\overline{Y\setminus\{y_\infty\}}$. The Fréchet–Urysohn property gives
a sequence in $Y\setminus\{y_\infty\}$ converging to $y_\infty$. $\blacksquare$
