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

The set of real numbers has cardinality strictly greater than $\aleph_2$.

## Consistency

Easton’s theorem realizes $2^{\aleph_0}=\aleph_3$, giving the strict inequality. CH gives its negation. In the positive construction the prescribed values extend to a nondecreasing function on the regular cardinals whose value at each regular cardinal has strictly larger cofinality. Both consistency conclusions are relative to the consistency of ZFC.
