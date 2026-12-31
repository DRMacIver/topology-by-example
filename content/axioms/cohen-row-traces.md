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
