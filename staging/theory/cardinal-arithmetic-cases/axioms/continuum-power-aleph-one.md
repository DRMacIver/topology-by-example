---
name: The power of $\aleph_1$ equals the continuum
abbreviation: $2^{\aleph_1}=\mathfrak c$
negation: $2^{\aleph_1}>\mathfrak c$
consistency: The statement and its negation are each consistent relative to the consistency
  of ZFC.
lean: '2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum'
references:
- source: friedman-honzik-2008
  locator: abstract, p. 1
  note: 'consistency: Easton’s theorem realizes $2^{\aleph_0}=2^{\aleph_1}=\aleph_2$
    in a cofinality-preserving extension of a model of GCH'
- source: godel-1940
  locator: the whole monograph
  note: 'consistency of the negation: the constructible universe satisfies GCH, hence
    CH; also supplies a GCH ground model for the positive consistency argument'
---
## Statement

The power set of a set of cardinality $\aleph_1$ has the same cardinality as the real line: $2^{\aleph_1}=\mathfrak c$.

Since $\aleph_0\leq\aleph_1$, one has $\mathfrak c=2^{\aleph_0}\leq 2^{\aleph_1}$. The negation of the equality therefore says that $2^{\aleph_1}>\mathfrak c$.

## Consistency

Assigning $2^{\aleph_0}=2^{\aleph_1}=\aleph_2$ in Easton’s theorem gives the equality. Under CH, Cantor’s theorem gives $\mathfrak c=\aleph_1<2^{\aleph_1}$. In the positive construction the prescribed values extend to a nondecreasing function on the regular cardinals whose value at each regular cardinal has strictly larger cofinality. Both consistency conclusions are relative to the consistency of ZFC.
