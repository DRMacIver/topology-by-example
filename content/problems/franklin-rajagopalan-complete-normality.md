---
name: Are the Franklin–Rajagopalan space and its initial part completely normal?
origin: here
literature_search: "We have not found this question in the literature; the closest work we know concerns locally compact spaces with a countable dense set of isolated points and a copy of $\\omega_1$ as remainder, of which the initial part is one, and it shows that under the Open Colouring Axiom none of them is completely normal, while in a certain model of Martin's axiom some of them are."
status: open
axioms: [ch]
studies: [separation]
properties: [completely-normal]
cells:
  - {space: franklin-rajagopalan-space, property: completely-normal}
  - {space: franklin-rajagopalan-initial, property: completely-normal}
  - {space: franklin-rajagopalan-initial-plus-naturals, property: completely-normal}
notes: [notes/separation-study/parcels/franklin-rajagopalan.md, notes/separation-study/gamma-n-paper.md]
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
  - declaration: TopologyByExample.FranklinRajagopalanInitial.instNormalSpace
    statement: "The initial part of the Franklin–Rajagopalan space is normal."
  - declaration: TopologyByExample.FranklinRajagopalanInitial.two_pow_aleph_one_le_continuum
    statement: "If the initial part of the Franklin–Rajagopalan space is completely normal, then $2^{\\aleph_1} \\le \\mathfrak{c}$."
  - declaration: TopologyByExample.FranklinRajagopalanInitial.not_completelyNormalSpace_of_continuum_lt
    statement: "If $\\mathfrak{c} < 2^{\\aleph_1}$, the initial part of the Franklin–Rajagopalan space is not completely normal."
  - declaration: TopologyByExample.FranklinRajagopalanInitial.not_completelyNormalSpace_of_continuum_eq_aleph_one
    statement: "Under the continuum hypothesis the initial part of the Franklin–Rajagopalan space is not completely normal."
  - declaration: TopologyByExample.FranklinRajagopalanInitial.completelyNormalSpace_of_completelyNormalSpace
    statement: "If the Franklin–Rajagopalan space is completely normal, so is its initial part."
  - declaration: TopologyByExample.FranklinRajagopalan.initialSet_eq_univ_iff
    statement: "The initial part of the Franklin–Rajagopalan space is the whole space if and only if $\\mathfrak{t} = \\aleph_1$."
  - declaration: TopologyByExample.FranklinRajagopalanInitial.completelyNormalSpace_sum_nat_iff
    statement: "The disjoint sum of the initial part of the Franklin–Rajagopalan space and the countably infinite discrete space is completely normal if and only if the initial part is."
references:
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Example 7.1, pp. 133–134", note: "the space, and its normality"}
  - {source: nyikos-soukup-velickovic-1995, locator: "p. 11", note: '$\gamma\mathbb{N}$-spaces, and their description by $\omega_1$-sequences; a sequence, found in ZFC by Baumgartner and by Nyikos, for which the subspace of the natural numbers and the successor ordinals is not normal'}
  - {source: nyikos-soukup-velickovic-1995, locator: "pp. 12–13", note: "the Open Colouring Axiom, its consistency, and that it follows from the Proper Forcing Axiom"}
  - {source: nyikos-soukup-velickovic-1995, locator: "Theorem 1.1, p. 13", note: 'under the Open Colouring Axiom no $\gamma\mathbb{N}$-space is completely normal'}
  - {source: nyikos-soukup-velickovic-1995, locator: "Theorem 0.6, p. 11, and section 2, pp. 15–18", note: "a model of Martin's axiom with continuum at least $\\aleph_2$ in which some $\\gamma\\mathbb{N}$-space is completely normal"}
  - {source: nyikos-soukup-velickovic-1995, locator: "Lemma 2.1, p. 15", note: "a criterion, under Martin's axiom for $\\aleph_1$ dense sets, for the complete normality of the space of a given sequence"}
  - {source: nyikos-soukup-velickovic-1995, locator: "p. 16", note: 'no model known with a completely normal $\gamma\mathbb{N}$-space and $\mathfrak{p} = \aleph_1$'}
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Theorem 3.1(a), p. 116", note: '$\mathfrak{p} \le \mathfrak{t}$'}
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), proof of Theorem 5.1, p. 127", note: "$\\mathfrak{p} = \\mathfrak{c}$ under Martin's axiom"}
---
## Statement

Are the [Franklin–Rajagopalan space](../spaces/franklin-rajagopalan-space/index.md) and its
[initial part](../spaces/franklin-rajagopalan-initial/index.md), the subspace of the natural
numbers and the countable indices, [completely normal](../properties/completely-normal.md)?

## What is known

Write $X$ for the Franklin–Rajagopalan space, $X_1$ for its initial part and $\mathfrak{t}$
for the [tower number](../axioms/tower-number-aleph-one.md); always
$\aleph_1 \le \mathfrak{t} \le \mathfrak{c}$, since
[the tower number is uncountable](../theorems/tower-number-uncountable.md) and
[the tower number is at most the continuum](../theorems/tower-number-at-most-continuum.md).
Complete normality of a space is the same as normality of all its subspaces.

*The two spaces.* Both are normal
([$X$](../spaces/franklin-rajagopalan-space/normal.md), [$X_1$](../spaces/franklin-rajagopalan-initial/normal.md))
and neither is perfectly normal. Since
[subspaces of completely normal spaces are completely normal](../theorems/subspace-completely-normal.md),
if $X$ is completely normal then so is $X_1$. And
[$X_1 = X$ exactly when $\mathfrak{t} = \aleph_1$](../spaces/franklin-rajagopalan-initial/results/equals-whole-space-iff.md),
so then the two questions coincide. The disjoint sum of $X_1$ with the
[countably infinite discrete space](../spaces/discrete-naturals/index.md) is completely
normal exactly when $X_1$ is, by the theorem on
[complete normality of sums](../theorems/sum-completely-normal.md); so its cell asks the
same question as that of $X_1$.

*Cardinal bounds.* The successor indices form a discrete subspace of a separable space, of
cardinality $\mathfrak{t}$ in $X$ and $\aleph_1$ in $X_1$. Hence
[if $X$ is completely normal then $2^{\mathfrak{t}} \le \mathfrak{c}$](../spaces/franklin-rajagopalan-space/results/complete-normality-bound.md),
and [if $X_1$ is completely normal then $2^{\aleph_1} \le \mathfrak{c}$](../spaces/franklin-rajagopalan-initial/results/complete-normality-bound.md).
So $X$ is not completely normal when $\mathfrak{c} < 2^{\mathfrak{t}}$, which happens if
$\mathfrak{t} = \mathfrak{c}$, by Cantor's theorem; and $X_1$ (and with it $X$) is not
completely normal when $\mathfrak{c} < 2^{\aleph_1}$. In particular neither is completely
normal under the [continuum hypothesis](../axioms/ch.md).

*$\gamma\mathbb{N}$-spaces.* A $\gamma\mathbb{N}$-space is a locally compact Hausdorff space
with a countable dense set of isolated points whose remaining points form a subspace
homeomorphic to $\omega_1$. It is reported in the literature, without proof, that every such
space can be described by a sequence
$(a_\alpha)_{\alpha < \omega_1}$ of infinite subsets of $\mathbb{N}$ with
$a_\alpha \setminus a_\beta$ finite and $a_\beta \setminus a_\alpha$ infinite for
$\alpha < \beta$, in the same way as $X$ is described by the sets $C_\alpha$. The initial
part $X_1$ is a $\gamma\mathbb{N}$-space: it is Hausdorff and
[weakly locally compact](../spaces/franklin-rajagopalan-initial/weakly-locally-compact.md),
its natural numbers are isolated and dense, and
[its indices form a closed copy of $\omega_1$](../spaces/franklin-rajagopalan-initial/results/indices-closed-copy-of-omega-one.md).
It is the space of the sequence $(C_\alpha)_{\alpha < \omega_1}$; this identification of the
two descriptions is our own working, checked by hand but not formally verified.

The *Open Colouring Axiom* states: for every separable metrizable space $S$ and every
partition of the set of two-element subsets of $S$ into classes $K_0$ and $K_1$ such that the
pairs $(x, y)$ with $\{x, y\} \in K_0$ form an open subset of $S \times S$, either some
uncountable subset of $S$ has all its two-element subsets in $K_0$, or $S$ is the union of
countably many sets each having all its two-element subsets in $K_1$. It is reported in the
literature, and has not been checked here, that the axiom follows from the Proper Forcing
Axiom, that it is consistent with ZFC together with Martin's axiom and
$\mathfrak{c} = \aleph_2$, and that under it no $\gamma\mathbb{N}$-space is completely
normal. So under the Open Colouring Axiom
neither $X_1$ nor $X$ is completely normal.

The following are also reported in the literature and have not been checked here. There is
a model of Martin's axiom with $\mathfrak{c} \ge \aleph_2$ in which some
$\gamma\mathbb{N}$-space is completely normal. On the other hand there is, in ZFC, a sequence
$(a_\alpha)$ whose $\gamma\mathbb{N}$-space has a subspace, the natural numbers together with
the successor ordinals, that is not normal. And under Martin's axiom for $\aleph_1$ dense sets,
whether the $\gamma\mathbb{N}$-space of a given sequence is completely normal is decided by a
chain condition on partial orders built from that sequence. So whether a
$\gamma\mathbb{N}$-space is completely normal can depend on the sequence it is built from.

## The dependence on the tower

The spaces $X$ and $X_1$ are built from one tower of least length, chosen arbitrarily, and
$X_1$ depends only on its first $\omega_1$ members. Complete normality of a
$\gamma\mathbb{N}$-space can depend on the sequence it is built from, so each of the two
spaces gives two well-posed questions:

1. Is the space completely normal *for some* tower of least length?
2. Is the space completely normal *for every* tower of least length?

A negative answer to the first gives a negative answer to the second, and a positive answer
to the second a positive answer to the first. The question in the statement of this page, for
a tower chosen arbitrarily, has a definite answer only when the two agree.

*For $X_1$.* Both questions have the answer no when $\mathfrak{c} < 2^{\aleph_1}$, and
under the Open Colouring Axiom, whatever the tower. Our own working, checked by hand but not
formally verified, suggests that the two questions have different answers in the model of
Martin's axiom above. There Martin's axiom gives $\mathfrak{t} = \mathfrak{c}$, and we expect
that every sequence $(a_\alpha)$ as above can be extended to a tower of least length whose
first $\omega_1$ members give back that sequence. Then $X_1$ built from an extension of a
sequence with a completely normal space would be completely normal, and $X_1$ built from an
extension of a sequence with a non-normal subspace would not be. If so, the first question is
independent of ZFC, and the second has the answer no in that model, as under the Open
Colouring Axiom and when $\mathfrak{c} < 2^{\aleph_1}$. Whether the answer to the second is
no in ZFC is not known.

*For $X$.* No model is known to us in which $X$ is completely normal for some tower. Write
$\mathfrak{p}$ for the least size of a family of infinite subsets of $\mathbb{N}$ whose
finite subfamilies have infinite intersections but which has no infinite pseudo-intersection.
A tower is such a family, so $\mathfrak{p} \le \mathfrak{t}$. Martin's axiom gives
$\mathfrak{p} = \mathfrak{c}$, so in the model above $\mathfrak{t} = \mathfrak{c}$ and $X$ is
not completely normal, by the bound $2^{\mathfrak{t}} \le \mathfrak{c}$. No model containing a
completely normal $\gamma\mathbb{N}$-space is reported in the literature in which
$\mathfrak{p} = \aleph_1$. If
$\mathfrak{t} = \aleph_1$ then $\mathfrak{p} = \aleph_1$ and $X = X_1$ is a
$\gamma\mathbb{N}$-space, so a model in which $X$ is completely normal and
$\mathfrak{t} = \aleph_1$ would be such a model. A model in which $X$ is completely normal for
some tower needs $2^{\mathfrak{t}} = \mathfrak{c}$, the failure of the Open Colouring Axiom,
and a completely normal $\gamma\mathbb{N}$-space $X_1$.

## What we tried

The following reduction is our own working, checked by hand but not formally verified. A
family $\mathcal{A}$ of infinite subsets of $\mathbb{N}$ is *almost disjoint* if any two of its
members meet in a finite set; it gives a space $\Psi(\mathcal{A}) = \mathbb{N} \cup \mathcal{A}$
in which every natural number is isolated and the sets $\{A\} \cup (A \setminus F)$, $F$
finite, form a neighbourhood base at $A \in \mathcal{A}$. In the notation of the space's page,
the sets $E_\beta = C_{\beta + 1} \setminus C_\beta$, $\beta < \tau$, form an almost disjoint
family $\mathcal{A}$: for $\beta < \beta'$, the set $E_\beta$ lies in $C_{\beta + 1}$, which is
almost contained in $C_{\beta'}$, and $C_{\beta'}$ misses $E_{\beta'}$. The subspace consisting
of the natural numbers and the indices $\beta + 1$ is then a copy of $\Psi(\mathcal{A})$, with
$\beta + 1$ corresponding to $E_\beta$. So if the space is completely normal,
$\Psi(\mathcal{A})$ is normal, and any two disjoint subfamilies of $\mathcal{A}$ can be
separated by a set of natural numbers: there is $N \subseteq \mathbb{N}$ almost containing
every member of the first subfamily and almost disjoint from every member of the second.

This reduction gave no contradiction. Assuming $2^{\mathfrak{t}} = \mathfrak{c}$, no
pair of subfamilies that cannot be separated and no other subspace that fails to be normal
was found. The index $\beta + 1$ has a neighbourhood base of sets $B(\beta, \beta + 1, F)$,
each consisting of $\beta + 1$ and all but finitely many points of $E_\beta$; these contain no
smaller index, and the arguments by pressing down that work for ordinals do not apply.
Conversely, no construction has been found of a model in which every such pair is separated while
$2^{\mathfrak{t}} = \mathfrak{c}$.

## Why it matters here

The answer decides no combination of properties in any study: the spaces are normal and not
perfectly normal, and each of the two possible combinations, completely normal or not, is
realised by other examples. It settles only whether these spaces are completely normal.
