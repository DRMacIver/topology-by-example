---
name: Two-column principle with coded initial families
abbreviation: '$\mathsf{D}_2$ with coding'
negation: '$\mathsf{D}_2$ with coding fails'
lean: TopologyByExample.CompactHausdorff.Cohen.Hypothesis
consistency: 'Adding $\aleph_2$ Cohen reals over a model of GCH gives the two-column principle and the coding bound; its negation follows from $\diamondsuit$ via Fedorchuk’s compactum.'
references:
  - {source: juhasz-soukup-szentmiklossy-1996-cohen, locator: 'Definition 2.6, Theorems 2.7 and 3.9, and §4', note: 'consistency of the matrix principle in Cohen extensions and its use with the cardinal arithmetic of this model'}
  - {source: jensen-1972-fine-structure, locator: 'Lemma 6.5, pp. 293–294', note: 'consistency of the negation: diamond holds in the constructible universe and refutes the principle via Fedorchuk’s compactum'}
---
## Statement

There are a linearly ordered set $I$ and families
$C_i\subseteq\mathcal P(\mathbb N)$ for $i\in I$ with the following
properties.

* Every subset of $\mathbb N$ belongs to all sufficiently late $C_i$.
* The set of pairs $(i,S)$ with $i\in I$ and $S\subseteq C_i$ admits
  an injection into $\mathcal P(\mathbb N)$.
* Suppose $A_i,B_i\subseteq\mathbb N$ for $i\in I$ and there is a
  proper filter $\mathcal L$ on $\mathbb N$ containing every set $E$
  for which
  $$
  \forall i\in I\;\exists j\ge i\quad
    (A_j\subseteq E\ \text{or}\ B_j\subseteq E).
  $$
  Then there is a map $u:\mathcal P(\mathbb N)\to I$ such that for
  all disjoint finite families $F,G\subseteq\mathcal P(\mathbb N)$,
  $$
  \bigcap_{S\in F} A_{u(S)}\ \cap\
  \bigcap_{S\in G} B_{u(S)}\ne\varnothing.
  $$

In the [Cohen extension](../theorems/cohen-two-columns-extension.md) one can take $I=\omega_2$ and let $C_i$ consist
of the first $i$ entries of an enumeration of $\mathcal P(\mathbb N)$.
Here $2^{\aleph_1}=\mathfrak c=\aleph_2$, so there are at most
$\aleph_2$ pairs to code. For the last condition, apply the
[independent rows theorem](../theorems/cohen-independent-submatrix.md)
to the two columns and index the selected rows by subsets of $\mathbb N$.
