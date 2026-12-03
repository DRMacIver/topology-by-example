---
name: The continuum exceeds $\aleph_2$
abbreviation: $\aleph_2<\mathfrak c$
negation: $\mathfrak c\leq\aleph_2$
consistency: The statement and its negation are each consistent relative to the consistency
  of ZFC.
lean: '(Cardinal.aleph 2 : Cardinal.{0}) < Cardinal.continuum'
references:
- source: friedman-honzik-2008
  locator: abstract, p. 1
  note: 'consistency: Easton’s theorem realizes $2^{\aleph_0}=\aleph_3$ in a cofinality-preserving
    extension of a model of GCH'
- source: godel-1940
  locator: the whole monograph
  note: 'consistency of the negation: the constructible universe satisfies GCH, hence
    CH; also supplies a GCH ground model for the positive consistency argument'
---
## Statement

The axiom **$\aleph_2 < \mathfrak{c}$** states that the real line has
cardinality strictly greater than $\aleph_2$: $\aleph_2 < \mathfrak{c}$, where
$\mathfrak{c} = 2^{\aleph_0} = |\mathbb{R}|$. Its negation is
$\mathfrak{c} \le \aleph_2$.

It implies that the [continuum hypothesis](ch.md) fails, since
[$\aleph_2 < \mathfrak{c}$ implies CH fails](../theorems/continuum-above-aleph-two-implies-not-ch.md),
and that [$\mathfrak{c} \ne \aleph_2$](../theorems/continuum-above-aleph-two-implies-not-continuum-aleph-two.md).
