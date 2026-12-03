---
name: "Nyikos's Problem 1: a separable, first countable, countably compact, noncompact Hausdorff space in ZFC"
origin: literature
status: open
axioms: [ch, tower-number-aleph-one]
studies: [s1, compactness, countability-and-compactness, metrizability-normality-compactness]
properties: [first-countable, separable, countably-compact, compact, weakly-locally-compact, t2, regular, normal]
combinations:
  - [first-countable, separable, countably-compact, t2, ~compact, weakly-locally-compact]
  - [first-countable, separable, countably-compact, t2, ~compact, ~weakly-locally-compact]
  - [first-countable, separable, countably-compact, regular, normal, ~compact]
notes: [notes/merged-study/plan.md]
lean:
  - declaration: TopologyByExample.FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq
    statement: "If $\\mathfrak{t} = \\aleph_1$, the Franklin–Rajagopalan space is first countable."
  - declaration: TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_of_towerNumber_ne
    statement: "If $\\mathfrak{t} \\ne \\aleph_1$, the Franklin–Rajagopalan space is not first countable."
  - declaration: TopologyByExample.Slices.S3.realises_franklinRajagopalan_rowB_of_towerNumber
    statement: "If $\\mathfrak{t} = \\aleph_1$, the Franklin–Rajagopalan space is first countable, separable, Hausdorff, countably compact, sequentially compact and weakly locally compact, and it is not second countable, Lindelöf, metrizable, compact or σ-compact."
  - declaration: TopologyByExample.Slices.S3.realises_pi_nat_franklinRajagopalan_rowA_of_towerNumber
    statement: "If $\\mathfrak{t} = \\aleph_1$, the countable power of the Franklin–Rajagopalan space is first countable, separable, Hausdorff, countably compact and sequentially compact, and it is not second countable, Lindelöf, metrizable, compact, σ-compact or weakly locally compact."
  - declaration: TopologyByExample.Slices.S3.exists_realises_rowA_of_rowB
    statement: "If some space is first countable, separable, Hausdorff, countably compact, sequentially compact and weakly locally compact, and not second countable, Lindelöf, metrizable, compact or σ-compact, then some space has the same properties except that it is not weakly locally compact."
  - declaration: TopologyByExample.Slices.S3.exists_realises_open_of_ch
    statement: "Under the continuum hypothesis, some space is first countable, separable, Hausdorff, countably compact, sequentially compact and weakly locally compact, and not second countable, Lindelöf, metrizable, compact or σ-compact; and some space has the same properties except that it is not weakly locally compact."
  - declaration: TopologyByExample.Slices.S5.exists_realises_open_iff_nyikos_t2
    statement: "Some space has one of the four combinations of properties left open in the study of metrizability, normality and compactness (those that are first countable, separable, countably compact and regular but not compact) if and only if some space is first countable, separable, countably compact and Hausdorff but not compact."
  - declaration: TopologyByExample.Slices.S5.nyikos_separationQuotient
    statement: "If $X$ is first countable, separable, countably compact and regular but not compact, then the quotient of $X$ that identifies points with the same neighbourhoods is first countable, separable, countably compact and Hausdorff, and not compact."
  - declaration: TopologyByExample.Slices.S5.realises_sum_withTopology_bool_top_rowC
    statement: "If a space is Hausdorff, regular, normal, first countable, separable, countably compact and sequentially compact, and is not second countable, Lindelöf, compact or metrizable, then its disjoint sum with the two-point indiscrete space has the same properties except that it is not Hausdorff."
  - declaration: TopologyByExample.Slices.S5.realises_franklinRajagopalan_rowA_of_towerNumber
    statement: "If $\\mathfrak{t} = \\aleph_1$, the Franklin–Rajagopalan space is Hausdorff, regular, normal, first countable, separable, countably compact and sequentially compact, and it is not second countable, Lindelöf, compact or metrizable."
  - declaration: TopologyByExample.Slices.S5.realises_sum_franklinRajagopalan_withTopology_bool_top_rowC_of_towerNumber
    statement: "If $\\mathfrak{t} = \\aleph_1$, the disjoint sum of the Franklin–Rajagopalan space and the two-point indiscrete space is regular, normal, first countable, separable, countably compact and sequentially compact, and it is not Hausdorff, second countable, Lindelöf, compact or metrizable."
references:
  - {source: nyikos-2007, locator: "Problem 1", note: "statement of the problem"}
  - {source: nyikos-2007, locator: "§0", note: "first countable countably compact Hausdorff spaces are regular"}
  - {source: nyikos-2007, locator: "§4", note: 'examples exist whenever the continuum is at most $\aleph_2$; a model without them would need $\mathfrak{t} > \omega_1$ and $\mathfrak{b} < \mathfrak{c}$'}
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Theorem 3.1, p. 116", note: '$\aleph_1 \le \mathfrak{t} \le \mathfrak{b} \le \mathfrak{c}$'}
  - {source: handbook-set-theoretic-topology, locator: "ch. 12 (Vaughan), Example 2.11, pp. 574–575", note: 'the Franklin–Rajagopalan space, and the example under $\mathfrak{t} = \omega_1$; the problem listed as open'}
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), §13, Example 13.1, pp. 159–161", note: 'the example under $\mathfrak{b} = \mathfrak{c}$'}
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Example 7.1, p. 133", note: "spaces built from towers"}
  - {source: bardyla-nyikos-zdomskyy-2025, locator: "Introduction", note: "the problem still open"}
  - {source: vaughan-1979, locator: "p. 339", note: "the question for non-normal spaces, of which a positive answer would also answer this problem"}
---
## Statement

Is there, provably in ZFC, a [separable](../properties/separable.md),
[first countable](../properties/first-countable.md),
[countably compact](../properties/countably-compact.md)
[Hausdorff](../properties/t2.md) space that is not compact?

## What is known

*Reformulations.* Such a space is regular, since
[first countable, countably compact Hausdorff spaces are regular](../theorems/first-countable-t2-countably-compact-implies-regular.md).
Asking for a regular Hausdorff space, or for a regular T₁ space (which is Hausdorff,
since [regular T₀ spaces are Urysohn](../theorems/t0-regular-implies-urysohn.md) and
[Urysohn spaces are Hausdorff](../theorems/urysohn-implies-t2.md)), therefore gives
the same problem. Asking for a regular space without the Hausdorff assumption also
gives the same problem: if $X$ is first countable, separable, countably compact and
regular but not compact, then identifying the points of $X$ that have the same
neighbourhoods (its Kolmogorov quotient) gives a first countable, separable, countably
compact Hausdorff space that is not compact, and that is normal if and only if $X$ is,
since [a space is normal if and only if its Kolmogorov quotient is](../theorems/kolmogorov-quotient-normal.md).
Conversely, the disjoint sum of a Hausdorff example with the
[two-point indiscrete space](../spaces/indiscrete-pair/index.md) is an example that is
regular but not Hausdorff. Every example also gives one that is not
[weakly locally compact](../properties/weakly-locally-compact.md):
[the countable power of a separable, first countable, countably compact, noncompact Hausdorff space is again one, and is not weakly locally compact](../theorems/countable-power-nyikos-example.md).

*Examples under additional axioms.* Write $\mathfrak{b}$ for the
[bounding number](../axioms/bounding-number-aleph-one.md) (the least cardinality of a
family $F$ of functions $\mathbb{N} \to \mathbb{N}$ such that no single
$g : \mathbb{N} \to \mathbb{N}$ satisfies, for every $f \in F$, $f(n) \le g(n)$ for all
but finitely many $n$), and $\mathfrak{t}$ for the
[tower number](../axioms/tower-number-aleph-one.md). Always
$\aleph_1 \le \mathfrak{t} \le \mathfrak{b} \le \mathfrak{c}$ (with
[$\aleph_1 \le \mathfrak{t}$](../theorems/tower-number-uncountable.md),
[$\mathfrak{t} \le \mathfrak{c}$](../theorems/tower-number-at-most-continuum.md),
[$\aleph_1 \le \mathfrak{b} \le \mathfrak{c}$](../theorems/bounding-number-bounds.md),
and $\mathfrak{t} \le \mathfrak{b}$ from the literature).

- The [Franklin–Rajagopalan space](../spaces/franklin-rajagopalan-space/index.md),
  built from a tower indexed by the least possible ordinal, is separable,
  Hausdorff, sequentially compact (hence countably compact, since
  [sequentially compact spaces are countably compact](../theorems/sequentially-compact-implies-countably-compact.md))
  and weakly locally compact, but not compact, and it is first countable if and only if
  $\mathfrak{t} = \aleph_1$. So if $\mathfrak{t} = \aleph_1$ it is an example, and its
  [countable power](../spaces/franklin-rajagopalan-power/index.md) is then an
  example that is not weakly locally compact.
- If $\mathfrak{b} = \mathfrak{c}$, a construction of van Douwen in the literature
  gives an example.

Under the [continuum hypothesis](../axioms/ch.md) both conditions hold, since
then $\mathfrak{t} = \mathfrak{b} = \mathfrak{c} = \aleph_1$. In particular
[the continuum hypothesis implies $\mathfrak{t} = \aleph_1$](../theorems/ch-implies-tower-number-aleph-one.md),
so the continuum hypothesis gives examples. Examples also exist whenever
$\mathfrak{c} \le \aleph_2$: then
$\aleph_1 \le \mathfrak{t} \le \mathfrak{b} \le \mathfrak{c}$ forces
$\mathfrak{t} = \aleph_1$ or $\mathfrak{b} = \mathfrak{c}$.

*Not known.* Whether an example exists in ZFC alone is open; in particular no model of
ZFC without an example is known. Such a model would need $\mathfrak{t} > \aleph_1$ and
$\mathfrak{b} < \mathfrak{c}$, and so $\mathfrak{c} \ge \aleph_3$.

*Normality.* The Franklin–Rajagopalan space is [normal](../spaces/franklin-rajagopalan-space/normal.md).
Whether there is, in ZFC, an example that is not normal is a separate question from the
literature, [Vaughan's question](separable-countably-compact-non-normal.md); a positive
answer to it would answer this problem positively too.

## Why it matters here

The problem concerns the combinations of the properties first countable,
separable, Hausdorff, countably compact, compact and weakly locally compact in the
study of [countability, metrizability and compactness](../slices/countability-and-compactness.md).
Two combinations are affected: first countable, separable, Hausdorff and
countably compact but not compact, either with or without weak local
compactness. A space with either combination is an example for the problem,
and every example has one of them. So whether ZFC alone realises at least one of
the two combinations is exactly this problem, and, since the countable power of
an example is an example without weak local compactness, it is enough to ask
about the combination without weak local compactness. If $\mathfrak{t} = \aleph_1$,
and in particular under the continuum hypothesis, both combinations occur: the
Franklin–Rajagopalan space realises the one with weak local compactness, and its
countable power the one without.

The problem also concerns the combinations of the properties first countable,
separable, countably compact, regular, normal and compact. One combination is
affected: first countable, separable, countably compact, regular and normal but not
compact. In the study of
[metrizability, normality and compactness](../slices/metrizability-normality-compactness.md)
it consists of two combinations of the eleven properties there, with and without the
Hausdorff property; both are then sequentially compact, and neither second countable,
Lindelöf nor metrizable. A space with either of them gives an example for the problem,
by the Kolmogorov quotient described above. Every example for the problem is regular,
so it has this combination or the combination first countable, separable, countably
compact and regular but neither normal nor compact, which is the subject of
[Vaughan's question](separable-countably-compact-non-normal.md). If
$\mathfrak{t} = \aleph_1$, and in particular under the continuum hypothesis, both normal
combinations occur: the Franklin–Rajagopalan space has the one with the Hausdorff property,
and its disjoint sum with the two-point indiscrete space the one without.
