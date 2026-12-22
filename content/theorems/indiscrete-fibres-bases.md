---
name: Bases of spaces with indiscrete fibres
kind: general
concerns: {properties: [alexandrov, t0, finitely-many-open-sets, second-countable, weight-at-most-c]}
status: lean
lean: TopologyByExample.IndiscreteFibres.bases
---
## Statement

Let $p:Y\to X$ exhibit $Y$ as a space with
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md)
over a [T₀](../properties/t0.md)
[Alexandrov space](../properties/alexandrov.md) $X$.

* $Y$ has [finitely many open sets](../properties/finitely-many-open-sets.md)
  exactly when $X$ is finite.
* $Y$ is [second countable](../properties/second-countable.md)
  exactly when $X$ is countable.
* $Y$ has [weight at most the continuum](../properties/weight-at-most-c.md)
  exactly when $|X|\leq\mathfrak c$.

## Proof

Pull back the least open neighbourhood of each point of $X$. These
sets are the least open neighbourhoods of the points of $Y$, so they
form a base and must belong to every base. Distinct points of $X$
give distinct members, because $X$ is T₀ and $p$ is onto. This gives
both bounds on the size of a base. In the finite case the collection
of all unions of these basic sets is itself finite. $\blacksquare$
