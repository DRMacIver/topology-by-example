---
name: Is the Franklin–Rajagopalan space completely normal?
origin: here
literature_search: "We have not found this question in the literature; the closest work we know concerns locally compact spaces with a countable dense set of isolated points and a copy of $\\omega_1$ as remainder, of which this space contains one, and it shows only that the space is not completely normal under the Open Colouring Axiom."
status: open
axioms: [ch]
studies: [separation]
properties: [completely-normal]
cells:
  - {space: franklin-rajagopalan-space, property: completely-normal}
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
references:
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Example 7.1, pp. 133–134", note: "the space, and its normality"}
  - {source: nyikos-soukup-velickovic-1995, locator: "p. 11", note: '$\gamma\mathbb{N}$-spaces, and their description by $\omega_1$-sequences; a sequence for which the subspace of the natural numbers and the successor ordinals is not normal'}
  - {source: nyikos-soukup-velickovic-1995, locator: "pp. 12–13", note: "the Open Colouring Axiom, its consistency, and that it follows from the Proper Forcing Axiom"}
  - {source: nyikos-soukup-velickovic-1995, locator: "Theorem 1.1, p. 13", note: 'under the Open Colouring Axiom no $\gamma\mathbb{N}$-space is completely normal'}
  - {source: nyikos-soukup-velickovic-1995, locator: "Theorem 0.6, p. 11, and section 2, pp. 15–18", note: "a model of Martin's axiom with continuum at least $\\aleph_2$ in which some $\\gamma\\mathbb{N}$-space is completely normal"}
  - {source: nyikos-soukup-velickovic-1995, locator: "Lemma 2.1, p. 15", note: "a criterion, under Martin's axiom for $\\aleph_1$ dense sets, for the complete normality of the space of a given sequence"}
  - {source: nyikos-soukup-velickovic-1995, locator: "p. 16", note: 'no model known with a completely normal $\gamma\mathbb{N}$-space and $\mathfrak{p} = \aleph_1$'}
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Theorem 3.1(a), p. 116", note: '$\mathfrak{p} \le \mathfrak{t}$'}
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), proof of Theorem 5.1, p. 127", note: "$\\mathfrak{p} = \\mathfrak{c}$ under Martin's axiom"}
---
## Statement

Is the [Franklin–Rajagopalan space](../spaces/franklin-rajagopalan-space/index.md)
[completely normal](../properties/completely-normal.md)?

## What is known

Write $\mathfrak{t}$ for the [tower number](../axioms/tower-number-aleph-one.md);
always $\aleph_1 \le \mathfrak{t} \le \mathfrak{c}$, since
[the tower number is uncountable](../theorems/tower-number-uncountable.md) and
[the tower number is at most the continuum](../theorems/tower-number-at-most-continuum.md).

The space is [normal](../spaces/franklin-rajagopalan-space/normal.md) and
[not perfectly normal](../spaces/franklin-rajagopalan-space/perfectly-normal.md).
Complete normality of a space is the same as normality of all its subspaces, so
the question is whether the normality of this space is inherited by its subspaces.

The indices of the form $\beta + 1$ form
[a discrete subspace](../spaces/franklin-rajagopalan-space/results/successor-indices-discrete.md)
of cardinality $\mathfrak{t}$ of a separable space. Hence
[if the space is completely normal, then $2^{\mathfrak{t}} \le \mathfrak{c}$](../spaces/franklin-rajagopalan-space/results/complete-normality-bound.md).
So the space is not completely normal whenever $\mathfrak{c} < 2^{\mathfrak{t}}$. This
happens if $\mathfrak{t} = \mathfrak{c}$, by Cantor's theorem, and in particular
under the [continuum hypothesis](../axioms/ch.md), since then
$\aleph_1 = \mathfrak{t} = \mathfrak{c}$. It also happens whenever
$\mathfrak{c} < 2^{\aleph_1}$, since $\aleph_1 \le \mathfrak{t}$.

A *$\gamma\mathbb{N}$-space* is a locally compact Hausdorff space with a countable
dense set of isolated points whose remaining points form a subspace homeomorphic
to $\omega_1$. Every such space can be described by a sequence
$(a_\alpha)_{\alpha < \omega_1}$ of infinite subsets of $\mathbb{N}$ with
$a_\alpha \setminus a_\beta$ finite and $a_\beta \setminus a_\alpha$ infinite for
$\alpha < \beta$, in the same way as the space is described by the sets
$C_\alpha$. The following is our own working, checked by hand but not formally
verified. The natural numbers together with the indices below $\omega_1$ form an
open subspace $X_1$ of the space $X$, since a basic set $B(\gamma, \alpha, F)$
contains no index greater than $\alpha$. It is Hausdorff and
[locally compact](../spaces/franklin-rajagopalan-space/results/locally-compact.md)
as an open subspace of $X$, its isolated points are the
[dense set of natural numbers](../spaces/franklin-rajagopalan-space/results/naturals-open-dense-discrete.md),
and its indices form a copy of $\omega_1$, an initial segment of the
[closed copy of $\tau$](../spaces/franklin-rajagopalan-space/results/indices-closed-copy-of-ordinal.md).
So $X_1$ is a $\gamma\mathbb{N}$-space, and $X_1 = X$ when $\mathfrak{t} = \aleph_1$.

The *Open Colouring Axiom* states: for every separable metrizable space $S$ and
every partition of the set of two-element subsets of $S$ into classes $K_0$ and
$K_1$ such that the pairs $(x, y)$ with $\{x, y\} \in K_0$ form an open subset of
$S \times S$, either some uncountable subset of $S$ has all its two-element subsets
in $K_0$, or $S$ is the union of countably many sets each having all its
two-element subsets in $K_1$. It follows from the Proper Forcing Axiom and is
consistent with ZFC together with Martin's axiom and $\mathfrak{c} = \aleph_2$.
Under the Open Colouring Axiom no $\gamma\mathbb{N}$-space is completely normal.
Since [subspaces of completely normal spaces are completely normal](../theorems/subspace-completely-normal.md),
the space $X$ is then not completely normal either.

There is a model of Martin's axiom with $\mathfrak{c} \ge \aleph_2$ (indeed with
$\mathfrak{c}$ any regular cardinal at least $\aleph_2$, starting from a model of
the generalised continuum hypothesis) in which some $\gamma\mathbb{N}$-space is
completely normal. This does not bear on $X$. Write $\mathfrak{p}$ for the least
size of a family of infinite subsets of $\mathbb{N}$ whose finite subfamilies
have infinite intersections but which has no infinite pseudo-intersection. A
tower is such a family, so $\mathfrak{p} \le \mathfrak{t}$. Martin's axiom gives
$\mathfrak{p} = \mathfrak{c}$, so in that model $\mathfrak{t} = \mathfrak{c}$, and
$X$ is [not completely normal](../spaces/franklin-rajagopalan-space/results/complete-normality-bound.md).
No model containing a completely normal $\gamma\mathbb{N}$-space is known in which
$\mathfrak{p} = \aleph_1$. If $\mathfrak{t} = \aleph_1$ then $\mathfrak{p} = \aleph_1$
and $X$ is itself a $\gamma\mathbb{N}$-space, so a model in which $X$ is completely
normal and $\mathfrak{t} = \aleph_1$ would be such a model.

The question is therefore open only for models of ZFC in which
$2^{\mathfrak{t}} = \mathfrak{c}$ and the Open Colouring Axiom fails, and in which
the $\gamma\mathbb{N}$-space $X_1$ is completely normal.

The definition of $X$ fixes one tower of least length. Under Martin's axiom for
$\aleph_1$ dense sets, whether the $\gamma\mathbb{N}$-space of a given sequence
$(a_\alpha)$ is completely normal is decided by a chain condition on partial
orders built from that sequence. Different sequences can give different answers:
in ZFC there is a sequence whose space has a subspace, the natural numbers
together with the successor ordinals, that is not normal, while in the model
above another sequence gives a completely normal space. So in a model in which
$X$ is completely normal for some tower, the answer might depend on the tower.
No such model is known.

## What we tried

The following reduction is our own working, checked by hand but not formally verified. A family $\mathcal{A}$ of infinite subsets of $\mathbb{N}$ is *almost
disjoint* if any two of its members meet in a finite set; it gives a space
$\Psi(\mathcal{A}) = \mathbb{N} \cup \mathcal{A}$ in which every natural number is
isolated and the sets $\{A\} \cup (A \setminus F)$, $F$ finite, form a
neighbourhood base at $A \in \mathcal{A}$. In the notation of the space's page, the
sets $E_\beta = C_{\beta + 1} \setminus C_\beta$, $\beta < \tau$, form an almost
disjoint family $\mathcal{A}$: for $\beta < \beta'$, the set $E_\beta$ lies in
$C_{\beta + 1}$, which is almost contained in $C_{\beta'}$, and $C_{\beta'}$ misses
$E_{\beta'}$. The subspace consisting of the natural numbers and the
indices $\beta + 1$ is then a copy of $\Psi(\mathcal{A})$, with $\beta + 1$
corresponding to $E_\beta$. So if the space is completely normal, $\Psi(\mathcal{A})$
is normal, and any two disjoint subfamilies of $\mathcal{A}$ can be separated by
a set of natural numbers: there is $N \subseteq \mathbb{N}$ almost containing every
member of the first subfamily and almost disjoint from every member of the second.

This gives no contradiction that we could find. Assuming
$2^{\mathfrak{t}} = \mathfrak{c}$, we found neither a pair of subfamilies that
cannot be separated nor any other subspace that fails to be normal. The index
$\beta + 1$ has a neighbourhood base of sets $B(\beta, \beta + 1, F)$, each
consisting of $\beta + 1$ and all but finitely many points of $E_\beta$; these
contain no smaller index, and the arguments by pressing down that work for
ordinals do not apply. Conversely, we know of no construction of a model
in which every such pair is separated while $2^{\mathfrak{t}} = \mathfrak{c}$.

## Why it matters here

The answer decides no combination of the separation axioms: the space is normal
and not perfectly normal, and each of the two possible combinations, completely
normal or not, is realised by other examples. It settles only whether this space
is completely normal.
