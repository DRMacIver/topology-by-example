---
name: Cardinality and local size of an ordinal with indiscrete fibres
kind: general
concerns: {properties: [artinian, hereditarily-connected, finite, locally-finite, locally-countable]}
status: lean
lean: TopologyByExample.OrdinalFibres.sizes
---
## Statement

Let $X$ be an [ordinal with nonempty indiscrete fibres](ordinal-indiscrete-fibres.md)
$F_\xi$ for $\xi<\alpha$. Then $|X|=\sum_{\xi<\alpha}|F_\xi|$.
For an infinite cardinal $\kappa$, the inequality $|X|\leq\kappa$ holds
exactly when $|\alpha|\leq\kappa$ and every $|F_\xi|\leq\kappa$.

- $X$ is [finite](../properties/finite.md) exactly when $\alpha$ and
  all the fibres are finite.
- $X$ is [locally finite](../properties/locally-finite.md) exactly when
  $\alpha\leq\omega$ and all the fibres are finite.
- $X$ is [locally countable](../properties/locally-countable.md) exactly
  when $\alpha\leq\omega_1$ and all the fibres are countable.

## Proof

The cardinal sum counts the points in the disjoint union. Each fibre
embeds as a subset, and choosing one point per fibre gives a subset of
size $|\alpha|$. Conversely $\kappa$ sets of size at most $\kappa$ have
union of size at most $\kappa\cdot\kappa=\kappa$ for infinite $\kappa$.
The corresponding finiteness criterion follows by taking a finite union
of finite sets.

For a point of $F_\xi$ the least neighbourhood is
$\bigcup_{\eta\leq\xi} F_\eta$. This is finite exactly when $\xi$ and
all the fibres through $F_\xi$ are finite. Every $\xi<\alpha$ is finite
exactly when $\alpha\leq\omega$. The same reasoning with countable
unions gives the criterion for local countability, since all
$\xi<\alpha$ are countable exactly when $\alpha\leq\omega_1$.
$\blacksquare$
