---
name: Is the Franklin–Rajagopalan space completely normal?
origin: here
literature_search: "We have not found this question in the literature; we believe that work of Nyikos on hereditarily normal, locally compact, separable spaces may bear on it, but we have not checked."
status: open
axioms: [ch]
studies: [separation]
properties: [completely-normal]
cells:
  - {space: franklin-rajagopalan-space, property: completely-normal}
notes: [notes/separation-study/parcels/franklin-rajagopalan.md]
lean:
  - declaration: TopologyByExample.FranklinRajagopalan.instNormalSpace
    statement: "The Franklin–Rajagopalan space is normal."
  - declaration: TopologyByExample.FranklinRajagopalan.two_pow_towerNumber_le_continuum
    statement: "If the Franklin–Rajagopalan space is completely normal, then $2^{\\mathfrak{t}} \\le \\mathfrak{c}$."
  - declaration: TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_continuum_lt
    statement: "If $\\mathfrak{c} < 2^{\\mathfrak{t}}$, the Franklin–Rajagopalan space is not completely normal."
  - declaration: TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_towerNumber_eq_continuum
    statement: "If $\\mathfrak{t} = \\mathfrak{c}$, the Franklin–Rajagopalan space is not completely normal."
  - declaration: TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_continuum_eq_aleph_one
    statement: "Under the continuum hypothesis the Franklin–Rajagopalan space is not completely normal."
references:
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Example 7.1, pp. 133–134", note: "the space, and its normality"}
---
## Statement

Is the [Franklin–Rajagopalan space](../spaces/franklin-rajagopalan-space/index.md)
[completely normal](../properties/completely-normal.md)?

## What is known

Write $\mathfrak{t}$ for the [tower number](../axioms/tower-number-aleph-one.md);
always $\aleph_1 \le \mathfrak{t} \le \mathfrak{c}$, since
[the tower number is uncountable](../theorems/tower-number-uncountable.md) and
[the tower number is at most the continuum](../theorems/tower-number-at-most-continuum.md).

The space is [normal](../spaces/franklin-rajagopalan-space/normal.md), and
[not perfectly normal](../spaces/franklin-rajagopalan-space/perfectly-normal.md),
so the question is whether its normality is hereditary.

The successor indices form
[a discrete subspace](../spaces/franklin-rajagopalan-space/results/successor-indices-discrete.md)
of cardinality $\mathfrak{t}$ of a separable space. Hence
[if the space is completely normal, then $2^{\mathfrak{t}} \le \mathfrak{c}$](../spaces/franklin-rajagopalan-space/results/complete-normality-bound.md).
So the space is not completely normal whenever $\mathfrak{c} < 2^{\mathfrak{t}}$. This
happens if $\mathfrak{t} = \mathfrak{c}$, by Cantor's theorem, and in particular
under the [continuum hypothesis](../axioms/ch.md), since then
$\aleph_1 = \mathfrak{t} = \mathfrak{c}$. It also happens whenever
$\mathfrak{c} < 2^{\aleph_1}$, since $\aleph_1 \le \mathfrak{t}$. The question is
therefore open only for models of ZFC in which $2^{\mathfrak{t}} = \mathfrak{c}$.

## What we tried

The following reduction has been checked on paper only and is not proved on this
site. A family $\mathcal{A}$ of infinite subsets of $\mathbb{N}$ is *almost
disjoint* if any two of its members meet in a finite set; it gives a space
$\Psi(\mathcal{A}) = \mathbb{N} \cup \mathcal{A}$ in which every natural number is
isolated and the sets $\{A\} \cup (A \setminus F)$, $F$ finite, form a
neighbourhood base at $A \in \mathcal{A}$. In the notation of the space's page, the
sets $E_\beta = C_{\beta + 1} \setminus C_\beta$, $\beta < \tau$, form an almost
disjoint family $\mathcal{A}$: for $\beta < \beta'$, the set $E_\beta$ lies in
$C_{\beta + 1}$, which is almost contained in $C_{\beta'}$, and $C_{\beta'}$ misses
$E_{\beta'}$. The open subspace consisting of the natural numbers and the
successor indices is then a copy of $\Psi(\mathcal{A})$, with $\beta + 1$
corresponding to $E_\beta$. So if the space is completely normal, $\Psi(\mathcal{A})$
is normal, and any two disjoint subfamilies of $\mathcal{A}$ can be separated by
sets of natural numbers: there is $N \subseteq \mathbb{N}$ almost containing every
member of the first subfamily and almost disjoint from every member of the second.

In a model with $2^{\mathfrak{t}} = \mathfrak{c}$ we found no pair of subfamilies
that cannot be separated, and no other subspace that fails to be normal. The
neighbourhoods of a successor index carry only a finite set of natural numbers and
no smaller index, so the arguments by pressing down that work for ordinals do not
apply. In the other direction, a model in which the space is completely normal
would need every such pair to be separated while $2^{\mathfrak{t}} = \mathfrak{c}$,
and the natural ways of adding separating sets tend to increase $\mathfrak{t}$.

## Why it matters here

The answer decides no combination of the separation axioms: the space is normal
and not perfectly normal, and each of the two possible combinations, completely
normal or not, is realised by other examples. It settles only whether this space
is completely normal.
