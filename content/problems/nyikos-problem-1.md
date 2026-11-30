---
name: "Nyikos's Problem 1: a separable, first countable, countably compact, noncompact Hausdorff space in ZFC"
origin: literature
status: open
axioms: [ch, tower-number-aleph-one]
studies: [s1, compactness, countability-and-compactness]
properties: [first-countable, separable, countably-compact, compact, weakly-locally-compact, t2]
combinations:
  - [first-countable, separable, countably-compact, t2, ~compact, weakly-locally-compact]
  - [first-countable, separable, countably-compact, t2, ~compact, ~weakly-locally-compact]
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
references:
  - {source: nyikos-2007, locator: "Problem 1", note: "statement of the problem"}
  - {source: nyikos-2007, locator: "§0", note: "first countable countably compact Hausdorff spaces are regular"}
  - {source: nyikos-2007, locator: "§4", note: 'examples exist whenever the continuum is at most $\aleph_2$; a model without them would need $\mathfrak{t} > \omega_1$ and $\mathfrak{b} < \mathfrak{c}$'}
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Theorem 3.1, p. 116", note: '$\aleph_1 \le \mathfrak{t} \le \mathfrak{b} \le \mathfrak{c}$'}
  - {source: handbook-set-theoretic-topology, locator: "ch. 12 (Vaughan), Example 2.11, pp. 574–575", note: 'the Franklin–Rajagopalan space, and the example under $\mathfrak{t} = \omega_1$; the problem listed as open'}
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), §13, Example 13.1, pp. 159–161", note: 'the example under $\mathfrak{b} = \mathfrak{c}$'}
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Example 7.1, p. 133", note: "spaces built from towers"}
  - {source: bardyla-nyikos-zdomskyy-2025, locator: "Introduction", note: "the problem still open"}
---
## Statement

Is there, provably in ZFC, a [separable](../properties/separable.md),
[first countable](../properties/first-countable.md),
[countably compact](../properties/countably-compact.md)
[Hausdorff](../properties/t2.md) space that is not compact?

## What is known

Such a space is regular, since a first countable, countably compact Hausdorff
space is always regular. Asking for a regular space, or for a regular T₁ space,
therefore gives the same problem.

Examples exist under additional axioms. Write $\mathfrak{b}$ for the least
cardinality of a family $F$ of functions $\mathbb{N} \to \mathbb{N}$ such that
no single $g : \mathbb{N} \to \mathbb{N}$ satisfies, for every $f \in F$,
$f(n) \le g(n)$ for all but finitely many $n$, and $\mathfrak{t}$ for the
[tower number](../axioms/tower-number-aleph-one.md). Always
$\aleph_1 \le \mathfrak{t} \le \mathfrak{b} \le \mathfrak{c}$.

- The [Franklin–Rajagopalan space](../spaces/franklin-rajagopalan-space/index.md),
  built from a tower indexed by the least possible ordinal, is separable,
  Hausdorff, sequentially compact (so countably compact) and weakly locally
  compact, but not compact, and it is first countable exactly when
  $\mathfrak{t} = \aleph_1$. So if $\mathfrak{t} = \aleph_1$ it is an example.
  Its [countable power](../spaces/franklin-rajagopalan-power/index.md) is then an
  example that is not weakly locally compact.
- If $\mathfrak{b} = \mathfrak{c}$, a construction of van Douwen gives an
  example.

Under the [continuum hypothesis](../axioms/ch.md) both conditions hold, since
then $\mathfrak{t} = \mathfrak{b} = \mathfrak{c} = \aleph_1$. In particular
[the continuum hypothesis implies $\mathfrak{t} = \aleph_1$](../theorems/ch-implies-tower-number-aleph-one.md),
so the continuum hypothesis gives examples. Examples also exist whenever
$\mathfrak{c} \le \aleph_2$: then
$\aleph_1 \le \mathfrak{t} \le \mathfrak{b} \le \mathfrak{c}$ forces
$\mathfrak{t} = \aleph_1$ or $\mathfrak{b} = \mathfrak{c}$. No model of ZFC
without an example is known. Such a model would need $\mathfrak{t} > \aleph_1$
and $\mathfrak{b} < \mathfrak{c}$, and so $\mathfrak{c} \ge \aleph_3$.

Every example gives one that is not weakly locally compact: by the theorem that
[the countable power of a separable, first countable, countably compact, noncompact Hausdorff space is again one, and is not weakly locally compact](../theorems/countable-power-nyikos-example.md),
the countable power of an example is an example that is not weakly locally compact.

## Why it matters here

The problem concerns the combinations of the properties first countable,
separable, Hausdorff, countably compact, compact and weakly locally compact.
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
