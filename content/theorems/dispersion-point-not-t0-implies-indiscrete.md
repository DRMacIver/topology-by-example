---
name: A space with a dispersion point that is not T₀ is indiscrete
kind: implication
hypotheses: [has-dispersion-point, ~t0]
conclusion: indiscrete
status: lean
lean: TopologyByExample.indiscreteTopology_of_hasDispersionPoint_not_t0
references:
  - {source: patrickr-dispersion-t0, locator: "answer of 9 April 2024"}
---
## Statement

If $X$ has a [dispersion point](../properties/has-dispersion-point.md) and
is not [T₀](../properties/t0.md), then $X$ is
[indiscrete](../properties/indiscrete.md).

## Proof

Let $p \in X$ be a dispersion point. Since $X$ is not T₀, there are distinct
points $a, b \in X$ belonging to the same open sets. Every open set meeting
$\{a, b\}$ contains both points, so $\{a, b\}$ is connected. Since
$X \setminus \{p\}$ is [totally disconnected](../properties/totally-disconnected.md),
$a$ and $b$ cannot both lie in $X \setminus \{p\}$. Thus $p$ is one of them;
call the other point $q$.

Define $f : X \to X$ by $f(p) = q$ and $f(x) = x$ for $x \ne p$. Because $p$
and $q$ belong to the same open sets, we have $f^{-1}(U) = U$ for every open
set $U \subseteq X$, so $f$ is continuous. Its image $X \setminus \{p\}$ is
connected because $X$ is connected; being also totally disconnected,
$X \setminus \{p\}$ has at most one point. Since $q \in X \setminus \{p\}$, it
follows that $X = \{p, q\}$. As $p$ and $q$ belong to the same open sets, only
$\emptyset$ and $X$ are open, so $X$ is indiscrete. $\blacksquare$
