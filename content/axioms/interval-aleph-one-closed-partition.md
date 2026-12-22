---
name: 'The unit interval is a union of $\aleph_1$ disjoint nonempty closed sets'
abbreviation: '$[0,1]$ splits into $\aleph_1$ closed sets'
negation: '$[0,1]$ does not split into $\aleph_1$ closed sets'
consistency: 'The statement follows from CH, and it holds after adding any number of random reals to a model of CH. Its negation holds under $\mathsf{MA}+\neg\mathrm{CH}$. Both are consistent relative to ZFC.'
lean: TopologyByExample.IntervalAlephOnePartition
references:
- source: miller-1980-disjoint-closed-sets
  locator: abstract
  note: 'consistency of the statement with the failure of CH; the statement does not follow from a covering of $2^\omega$ by $\aleph_1$ meagre sets'
- source: blass-2003-combinatorial-cardinal
  locator: §11
  note: the random real model
- source: kunen-1980-independence-proofs
  locator: Chapter II, §2 and Chapter VIII, §6
  note: 'consistency of the negation, which follows from $\mathsf{MA}+\neg\mathrm{CH}$'
---
## Statement

There is a partition of $[0, 1]$ into $\aleph_1$ nonempty closed sets.

It follows from the [continuum hypothesis](ch.md), since
[the one-point sets form such a partition](../theorems/ch-implies-interval-aleph-one-closed-partition.md). It implies that
[every uncountable cofinite space has a nonconstant path](../theorems/interval-partition-cofinite-uncountable-implies-nonconstant-path.md).
On the other hand, [Martin’s axiom for $\sigma$-centred posets](martins-axiom-sigma-centred.md) implies that
[cofinite spaces with fewer than $\mathfrak c$ points have only constant paths](../theorems/ma-sigma-centred-cofinite-less-than-c-implies-totally-path-disconnected.md).
So the statement fails under this axiom if $\mathfrak c > \aleph_1$.

## Consistency with a large continuum

Let $M$ be a model of ZFC and CH, and add any number of random reals to $M$ with a measure algebra. We show that the
statement holds in the extension.

Work in $M$. By CH there are $\aleph_1$ Borel probability measures on $[0, 1]$. List them as $(\mu_\alpha)_{\alpha < \omega_1}$. We
construct increasing countable families $\mathcal F_\alpha$, $\alpha < \omega_1$, of pairwise disjoint nonempty closed nowhere dense
subsets of $[0, 1]$, taking unions at limits. Given $\mathcal F_\alpha$, let $U$ be the complement of $\bigcup \mathcal F_\alpha$. By the Baire
category theorem $U$ is nonempty. The measure $\mu_\alpha$ has only countably many atoms, so there is a countable dense set
$D \subseteq [0, 1]$ with $\mu_\alpha(D) = 0$. By inner regularity there are countably many pairwise disjoint closed sets
contained in $U \setminus D$ whose union has the same $\mu_\alpha$-measure as $U$. They are nowhere dense, because they miss $D$.
Add the nonempty ones to $\mathcal F_\alpha$ to obtain $\mathcal F_{\alpha+1}$, and if there are none, add a one-point subset of $U$. Then
$\mu_\alpha(\bigcup \mathcal F_{\alpha+1}) = 1$. Let $\mathcal F$ be the union of all the families $\mathcal F_\alpha$. It has $\aleph_1$ members.

In the extension, replace each member of $\mathcal F$ by the closed set with the same code. These sets are pairwise disjoint,
since disjointness of closed subsets of $[0, 1]$ is absolute. Let $x \in [0, 1]$ be a point of the extension. A name for $x$ and the
measure on the algebra determine a Borel probability measure on $[0, 1]$ in $M$, the distribution of $x$, and $x$ lies in every
Borel set coded in $M$ which has full measure for this distribution. The distribution is $\mu_\alpha$ for some $\alpha$, so $x$ belongs to
a member of $\mathcal F_{\alpha+1}$. Hence $\mathcal F$ gives a partition of $[0, 1]$ in the extension. The forcing has the countable
chain condition, so $\aleph_1$ is preserved.
