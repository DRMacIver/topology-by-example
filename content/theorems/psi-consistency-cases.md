---
name: 'Two consistent hypotheses for pseudonormal Ψ-like spaces of size $\mathfrak d$'
kind: general
status: lean
lean: TopologyByExample.Forcing.PsiCohen.spectrum_cases
references:
  - source: hernandez-hernandez-hrusak-2005-q-sets
    locator: 'pp. 163–164'
    note: 'The negative answer in the Cohen model, from Miller’s bound on λ-sets.'
  - source: corral-rojas-rodrigues-ronchim-2026-weak-lambda
    locator: 'Corollary 6.6, p. 19 of the preprint'
    note: 'The preprint bounds the larger class of weak λ-sets in this Cohen model by a different argument.'
---
## Statement

Each of the following hypotheses is consistent relative to ZFC.
They give opposite answers to the existence of a pseudonormal
[Ψ-like space](psi-cardinal-spectrum.md) of cardinality
$\mathfrak d$.

* If $\mathfrak d=\aleph_1$, such a space exists.
* If all [$\lambda$-sets](psi-branches-pseudonormal.md) in the
  Cantor space have cardinality at most $\aleph_1$ and
  $\mathfrak d>\aleph_1$, no such space exists.

## Proof

*Existence.* The first hypothesis
[implies $\mathfrak b=\aleph_1$](dominating-number-aleph-one-implies-bounding-number-aleph-one.md).
Use the [example for $\mathfrak b=\mathfrak d$](psi-dominating-number.md).
The hypothesis follows from the
[continuum hypothesis](ch-implies-dominating-number-aleph-one.md),
which holds in the constructible universe.

*Nonexistence.* The [cardinality criterion](psi-cardinal-spectrum.md)
would give a $\lambda$-set of cardinality $\mathfrak d$, contradicting
the stated bound.

For consistency of the second hypothesis, add $\aleph_2$ Cohen
reals over a model of the continuum hypothesis. In this extension
the [obstruction to recognising countable sets](cohen-row-obstruction.md)
and the [recognition criterion](lambda-set-recognition.md) rule
out a $\lambda$-set of cardinality $\aleph_2$. Every subset of a
$\lambda$-set is again a $\lambda$-set, so the same holds at all
larger cardinalities.

Also [$\mathfrak d>\aleph_1$](../axioms/dominating-number-aleph-one.md)
in this extension. Each member of a list of $\aleph_1$ functions
in $\omega^\omega$ has a name of
[countable support](cohen-countable-support.md), so one Cohen
coordinate is free of all their supports. Use that coordinate to
form the function sending $n$ to the next position at or after $n$
where the bit is one. For each listed function $f$ and each bound
$k$ it is dense to choose a fresh $n>k$, decide $f(n)$ without
using this coordinate, and place enough zeros followed by a one
to make the next position exceed $f(n)$. The resulting function
is not eventually dominated by any listed function. $\blacksquare$

The first clause of the [Cohen trace hypothesis](../axioms/cohen-row-traces.md)
also [bounds every second countable weak $\lambda$-space by $\aleph_1$](cohen-weak-lambda.md).
