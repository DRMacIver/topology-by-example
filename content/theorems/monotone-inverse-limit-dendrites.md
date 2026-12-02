---
name: Monotone inverse limits of dendrites
kind: general
status: lean
lean: TopologyByExample.SequentialInverseLimit.dendriteSpace
references:
- source: nadler-continuum-theory
  locator: 10.36, pp. 180–181
---
## Statement

A sequential inverse limit of [dendrites](dendrite-hereditary-unicoherence.md)
with [monotone](monotone-inverse-limit-locally-connected.md) bonding maps
is a dendrite. The bonding maps may fail to be surjective.

## Proof

Let $L$ be the inverse limit and $\pi_n:L\to X_n$ its projections. It is
[nonempty](sequential-inverse-limit-nonempty.md),
[compact](sequential-inverse-limit-compact.md),
[connected](sequential-inverse-limit-connected.md) and metrizable as a
subspace of a countable product of metrizable spaces. Its factors are
[hereditarily unicoherent](dendrite-hereditary-unicoherence.md), so
$L$ is [hereditarily unicoherent](hereditary-unicoherence-inverse-limits.md)
as well.

Put $Y_n=\pi_n(L)$. Each $Y_n$ is a nonempty compact connected subset of
$X_n$, hence a [dendrite](dendrite-subcontinua.md). The bonding maps restrict
to surjections $Y_{n+1}\to Y_n$. For $y\in Y_n$, the restricted fibre is
$Y_{n+1}\cap f_n^{-1}(y)$. Both sets are compact and connected in the
hereditarily unicoherent space $X_{n+1}$, so their intersection is connected.
The restricted bonding maps are therefore monotone. Their inverse limit
is the same space $L$, and the
[onto monotone inverse-limit theorem](monotone-inverse-limit-locally-connected.md)
makes it locally connected. The
[characterization of dendrites](dendrite-hereditary-unicoherence.md) now
finishes the proof. $\blacksquare$
