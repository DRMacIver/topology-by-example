---
name: Are the Franklin–Rajagopalan space and its initial part completely normal?
origin: here
literature_search: "We have not found this question in the literature; the closest work we know concerns locally compact spaces with a countable dense set of isolated points and a copy of $\\omega_1$ as remainder, of which the initial part is one, and it shows that under the Open Colouring Axiom none of them is completely normal, while in a certain model of Martin's axiom some of them are."
status: open
axioms: [ch]
studies: [separation, connectedness-separation-covering, other-properties]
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
  - declaration: TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_oca
    statement: "Under the Open Colouring Axiom the Franklin–Rajagopalan space is not completely normal."
  - declaration: TopologyByExample.FranklinRajagopalanInitial.instNormalSpace
    statement: "The initial part of the Franklin–Rajagopalan space is normal."
  - declaration: TopologyByExample.FranklinRajagopalanInitial.two_pow_aleph_one_le_continuum
    statement: "If the initial part of the Franklin–Rajagopalan space is completely normal, then $2^{\\aleph_1} \\le \\mathfrak{c}$."
  - declaration: TopologyByExample.FranklinRajagopalanInitial.not_completelyNormalSpace_of_continuum_lt
    statement: "If $\\mathfrak{c} < 2^{\\aleph_1}$, the initial part of the Franklin–Rajagopalan space is not completely normal."
  - declaration: TopologyByExample.FranklinRajagopalanInitial.not_completelyNormalSpace_of_continuum_eq_aleph_one
    statement: "Under the continuum hypothesis the initial part of the Franklin–Rajagopalan space is not completely normal."
  - declaration: TopologyByExample.FranklinRajagopalanInitial.not_completelyNormalSpace_of_oca
    statement: "Under the Open Colouring Axiom the initial part of the Franklin–Rajagopalan space is not completely normal."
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
Complete normality of a space is equivalent to normality of all its subspaces.

*The two spaces.* Both are normal
([$X$](../spaces/franklin-rajagopalan-space/normal.md), [$X_1$](../spaces/franklin-rajagopalan-initial/normal.md))
and neither is perfectly normal
([$X$](../spaces/franklin-rajagopalan-space/perfectly-normal.md), [$X_1$](../spaces/franklin-rajagopalan-initial/perfectly-normal.md)).
Since
[subspaces of completely normal spaces are completely normal](../theorems/subspace-completely-normal.md),
if $X$ is completely normal then so is $X_1$. Moreover,
[$X_1 = X$ exactly when $\mathfrak{t} = \aleph_1$](../spaces/franklin-rajagopalan-initial/results/equals-whole-space-iff.md),
in which case the two questions coincide. The
[disjoint sum of $X_1$ and the countably infinite discrete space](../spaces/franklin-rajagopalan-initial-plus-naturals/index.md)
is completely normal if and only if $X_1$ is, since the
[countably infinite discrete space](../spaces/discrete-naturals/index.md) is completely normal
and [a disjoint sum is completely normal if and only if both summands are](../theorems/sum-completely-normal.md).

*Cardinal bounds.* The successor indices form a discrete subspace of a separable space, of
cardinality $\mathfrak{t}$ in $X$ and $\aleph_1$ in $X_1$. Hence
[if $X$ is completely normal then $2^{\mathfrak{t}} \le \mathfrak{c}$](../spaces/franklin-rajagopalan-space/results/complete-normality-bound.md),
and [if $X_1$ is completely normal then $2^{\aleph_1} \le \mathfrak{c}$](../spaces/franklin-rajagopalan-initial/results/complete-normality-bound.md).
So $X$ is not completely normal when $\mathfrak{c} < 2^{\mathfrak{t}}$, which happens if
$\mathfrak{t} = \mathfrak{c}$, by Cantor's theorem; and $X_1$ (and with it $X$) is not
completely normal when $\mathfrak{c} < 2^{\aleph_1}$. In particular neither is completely
normal under the [continuum hypothesis](../axioms/ch.md).

*$\gamma\mathbb{N}$-spaces.* A *$\gamma\mathbb{N}$-space* is a locally compact Hausdorff space
with a countable dense set of isolated points whose remaining points form a subspace
homeomorphic to $\omega_1$. In the literature, every such space is described by a sequence
$(a_\alpha)_{\alpha < \omega_1}$ of infinite subsets of $\mathbb{N}$ with
$a_\alpha \setminus a_\beta$ finite and $a_\beta \setminus a_\alpha$ infinite for
$\alpha < \beta$, in the same way as $X$ is described by the sets $C_\alpha$. The initial
part $X_1$ is a $\gamma\mathbb{N}$-space: it is Hausdorff and
[weakly locally compact](../spaces/franklin-rajagopalan-initial/weakly-locally-compact.md)
(hence locally compact), its natural numbers are isolated and dense, and
[its indices form a closed copy of $\omega_1$](../spaces/franklin-rajagopalan-initial/results/indices-closed-copy-of-omega-one.md).
Its defining sets $(C_\alpha)_{\alpha < \omega_1}$ satisfy $C_\alpha \setminus C_\beta$ finite
and $C_\beta \setminus C_\alpha$ infinite for $\alpha < \beta$, so $X_1$ is the
$\gamma\mathbb{N}$-space of this sequence.

The *Open Colouring Axiom* states that for every separable metrizable space $S$ and every
partition of the set of two-element subsets of $S$ into classes $K_0$ and $K_1$ such that the
pairs $(x, y)$ with $\{x, y\} \in K_0$ form an open subset of $S \times S$, either some
uncountable subset of $S$ has all its two-element subsets in $K_0$, or $S$ is the union of
countably many sets each having all its two-element subsets in $K_1$. *Martin's axiom* states
that for every partial order with the countable chain condition and every family of fewer than
$\mathfrak{c}$ dense subsets, there is a filter meeting every set in the family; *Martin's axiom
for $\aleph_1$ dense sets* makes the same assertion for families of $\aleph_1$ dense subsets.
Results in the literature show that the Open Colouring Axiom is consistent with ZFC together
with Martin's axiom and $\mathfrak{c} = \aleph_2$, and
[under the Open Colouring Axiom no $\gamma\mathbb{N}$-space is completely normal](../theorems/oca-no-completely-normal-gamma-n.md).
So under this axiom neither
[$X_1$](../theorems/oca-franklin-rajagopalan-initial-not-completely-normal.md) nor
[$X$](../theorems/oca-franklin-rajagopalan-not-completely-normal.md) is completely normal.

Further results in the literature show that there is a model of Martin's axiom with
$\mathfrak{c} \ge \aleph_2$ in which some $\gamma\mathbb{N}$-space is completely normal. On the
other hand, there is in ZFC a sequence $(a_\alpha)_{\alpha < \omega_1}$ whose
$\gamma\mathbb{N}$-space has a non-normal subspace consisting of the natural numbers together
with the successor ordinals. Under Martin's axiom for $\aleph_1$ dense sets, whether the
$\gamma\mathbb{N}$-space of a given sequence is completely normal is decided by a chain
condition on partial orders built from that sequence. Thus complete normality of a
$\gamma\mathbb{N}$-space can depend on the sequence from which it is built.

## The dependence on the tower

The spaces $X$ and $X_1$ are built from one tower of least length, chosen arbitrarily, and
$X_1$ depends only on its first $\omega_1$ members. Since complete normality of a
$\gamma\mathbb{N}$-space can depend on the sequence it is built from, each of the two
spaces gives two well-posed questions:

1. Is the space completely normal *for some* tower of least length?
2. Is the space completely normal *for every* tower of least length?

A negative answer to the first gives a negative answer to the second, and a positive answer
to the second gives a positive answer to the first. The question in the statement of this page,
for an arbitrary tower, has a definite answer only when the two agree.

*For $X_1$.* Given a tower, complete normality of the initial part
is equivalent to an [interval separation test](../theorems/gamma-tower-initial-test.md).
It [requires an uncountable $Q$-set](../spaces/franklin-rajagopalan-initial/results/q-set.md).

The first question for $X_1$ has
[opposite answers under two consistent hypotheses](../theorems/gamma-tower-initial-cases.md),
both giving $2^{\aleph_1}=\mathfrak c$. When there is no uncountable
$Q$-set in Cantor space, no choice works. Under Martin’s axiom for
$\aleph_1$ dense sets and the NSV ccc tower principle,
[some choices work and some fail](../theorems/gamma-tower-nsv-choices.md).
Indeed $\mathfrak t>\aleph_1$ then, so
[every increasing chain as above extends](../families/gamma-towers/results/realisable.md)
to give the shifted complements of a tower of least length.
A [second pair of choices](../theorems/gamma-tower-centred-choices.md)
uses principles for $\sigma$-centred orders.

For the second question the
[obstruction from the successor subspace](../theorems/gamma-tower-realisable-obstruction.md)
gives a negative answer unless $\mathfrak b=\mathfrak t=\aleph_1$
and there is an uncountable $Q$-set in Cantor space. Here
[$\mathfrak b$](../axioms/bounding-number-aleph-one.md) is the bounding number.
Whether every choice can work remains open.

*For $X$.* No model is known in which $X$ is completely normal for some tower. Write
$\mathfrak{p}$ for the *pseudo-intersection number*, the least cardinality of a family of
infinite subsets of $\mathbb{N}$ whose finite subfamilies have infinite intersections but which
has no infinite pseudo-intersection (an infinite subset of $\mathbb{N}$ almost contained in
every member of the family). Every countable such family has an infinite pseudo-intersection by
choosing one new element from each finite intersection, and a tower is such a family, so
$\aleph_1 \le \mathfrak{p} \le \mathfrak{t}$. Under Martin's axiom $\mathfrak{p} = \mathfrak{c}$,
so in the model above $\mathfrak{t} = \mathfrak{c}$ and $X$ is not completely normal, by the
bound $2^{\mathfrak{t}} \le \mathfrak{c}$. No model with $\mathfrak{p} = \aleph_1$ is known
to contain a completely normal $\gamma\mathbb{N}$-space. If $\mathfrak{t} = \aleph_1$ then
$\mathfrak{p} = \aleph_1$ (since $\aleph_1 \le \mathfrak{p} \le \mathfrak{t}$) and $X = X_1$
is a $\gamma\mathbb{N}$-space, so a model in which $X$ is completely normal and
$\mathfrak{t} = \aleph_1$ would be such a model. A model in which $X$ is completely normal for
some tower needs $2^{\mathfrak{t}} = \mathfrak{c}$, the failure of the Open Colouring Axiom,
and a completely normal $\gamma\mathbb{N}$-space $X_1$.

## Reduction to an almost disjoint family

A family $\mathcal{A}$ of infinite subsets of $\mathbb{N}$ is *almost disjoint* if any two
distinct members meet in a finite set; it gives a space $\Psi(\mathcal{A}) = \mathbb{N} \cup \mathcal{A}$
in which every natural number is isolated and the sets $\{A\} \cup (A \setminus F)$, for $F$
finite, form a neighbourhood base at $A \in \mathcal{A}$. In the notation of the
[Franklin–Rajagopalan space](../spaces/franklin-rajagopalan-space/index.md), the sets
$E_\beta = C_{\beta + 1} \setminus C_\beta$, $\beta < \tau$, form an almost disjoint family
$\mathcal{A}$: for $\beta < \beta'$, the set $E_\beta$ lies in $C_{\beta + 1}$, which is
almost contained in $C_{\beta'}$, and $C_{\beta'}$ is disjoint from $E_{\beta'}$. Each
successor index $\beta + 1$ has a neighbourhood base of sets
$B(\beta, \beta + 1, F) = \{\beta + 1\} \cup (E_\beta \setminus F)$, which contain no other
indices. The subspace consisting of the natural numbers and the successor indices $\beta + 1$
is therefore homeomorphic to $\Psi(\mathcal{A})$, with $\beta + 1$ corresponding to $E_\beta$.
Consequently, if $X$ is completely normal, then $\Psi(\mathcal{A})$ is normal, and any two
disjoint subfamilies of $\mathcal{A}$ can be separated by a subset of $\mathbb{N}$: there is
$N \subseteq \mathbb{N}$ almost containing every member of the first subfamily and almost
disjoint from every member of the second.

Because the basic neighbourhoods $B(\beta, \beta + 1, F)$ contain no smaller indices,
pressing-down arguments on the ordinals do not apply directly to this subspace.

For the initial part, the analogous
[successor subspace](../families/gamma-towers/results/successors.md)
can be normal for some tower
[exactly when there is an uncountable $Q$-set](../theorems/gamma-tower-realisable-successors.md).
This test can miss failure of complete normality. For instance, if
$\mathfrak t>\aleph_1$ then [such a $Q$-set exists](../theorems/large-tower-uncountable-q.md).
We can [stretch a chain](../theorems/gamma-tower-successor-gap.md)
to give normal successors without complete normality, and in this case
[every chain is realisable](../families/gamma-towers/results/realisable.md).

For the full space, [it is consistent](../theorems/equal-powers-without-q.md)
that $2^{\aleph_1}=\mathfrak c$ and no uncountable $Q$-set exists
in Cantor space. Then [$\mathfrak t=\aleph_1$](../theorems/large-tower-uncountable-q.md),
so $X=X_1$ and $2^{\mathfrak t}=\mathfrak c$. Even with this equality
there are disjoint subfamilies admitting no separator for every choice of tower,
by the [successor criterion](../families/gamma-towers/results/successor-q.md)
and the [partition test for normality](../families/psi-spaces/results/normality.md).

## Why it matters here

The answer decides no combination of separation properties in
[connectedness under separation and covering conditions](../slices/connectedness-separation-covering.md):
the spaces are normal and not perfectly
normal, and both combinations with complete normality or its failure are already realised by
other examples. It settles whether the
[Franklin–Rajagopalan space](../spaces/franklin-rajagopalan-space/index.md), its
[initial part](../spaces/franklin-rajagopalan-initial/index.md), and the
[disjoint sum of the initial part with the countably infinite discrete space](../spaces/franklin-rajagopalan-initial-plus-naturals/index.md)
are completely normal.
