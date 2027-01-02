---
name: Countable traces in the Cohen model
lean: TopologyByExample.SetTheory.CohenRowTraces.Hypothesis
consistency: All three assertions hold after adding $\aleph_2$ Cohen reals over a model of GCH.
references:
  - source: juhasz-soukup-szentmiklossy-1996-cohen
    locator: '§3, the reduction lemma and its proof'
    note: 'consistency via the Cohen model and the reduction to isomorphic names on a Δ-system. The countable family of traces is obtained in the proof of Countable traces after adding Cohen reals.'
---
## Statement

The **Cohen trace hypothesis** consists of the following three assertions.

* For every sequence $(A_\xi)_{\xi<\omega_2}$ of subsets of $\mathbb N$
  there is a countable family $\mathcal L$ of subsets of $\mathbb N$
  with both of these properties.

  1. For every $E\in\mathcal L$, the set
     $\{\xi<\omega_2:A_\xi\subseteq E\}$ is cofinal in $\omega_2$.
  2. If $W_n\subseteq\mathbb N$ for $n\in\mathbb N$ and each $W_n$
     meets every member of $\mathcal L$, then some $A_\xi$ meets
     every $W_n$.

* The [continuum](continuum-aleph-two.md) is $\aleph_2$.
* The [covering number of the meagre ideal](meagre-covering-aleph-one.md)
  exceeds $\aleph_1$.

All three hold in the [Cohen extension](../theorems/cohen-row-traces-extension.md).
The second fails under [CH](ch.md). The hypothesis yields
[ω-Rothberger selection](../theorems/cohen-groupable-omega-rothberger.md)
for Rothberger ω-Menger spaces with groupable ω-subcovers.

The first clause has a [closed cover formulation](../theorems/cohen-closed-covers.md)
for sequences in second countable spaces. It suffices to
[test it on Cantor space](../theorems/cohen-traces-cantor.md).
It gives an [upper bound on second countable weak $\lambda$-spaces](../theorems/cohen-weak-lambda.md)
and [forces $\mathfrak b=\aleph_1$](../theorems/cohen-traces-bounding.md).

Together with the clauses on the [continuum](../theorems/cohen-row-traces-implies-continuum-aleph-two.md)
and the [covering number](../theorems/cohen-row-traces-implies-not-meagre-covering-aleph-one.md),
it gives [exactly ten joint profiles](../theorems/transversal-ten-profiles.md)
of the five $\alpha$-properties and the two transversal dichotomies.

There are restrictions even on a single array. The first two clauses
give [the bound $\operatorname{non}^*\le\aleph_1$ on positive restrictions](../theorems/alpha-row-traces.md).
All three give [positive selectors](../theorems/alpha-row-selectors.md).
They exclude both [maximal ideals](../theorems/alpha-triple-cohen.md)
and [a fixed tall $F_\sigma$ ideal](../theorems/alpha-row-blocks-cohen.md)
as cofinite row ideals.

The [same construction](../theorems/alpha-bounds-negative.md)
also gives $\operatorname{non}(\mathcal M)=\aleph_1$.
