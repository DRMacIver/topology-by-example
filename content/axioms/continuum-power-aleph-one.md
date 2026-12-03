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

The axiom **$2^{\aleph_1} = \mathfrak{c}$** states that the power set of a set
of cardinality $\aleph_1$ has the same cardinality as the real line:
$2^{\aleph_1} = \mathfrak{c}$, where
$\mathfrak{c} = 2^{\aleph_0} = |\mathbb{R}|$.

Since $\aleph_0 \le \aleph_1$, the inequality
$\mathfrak{c} = 2^{\aleph_0} \le 2^{\aleph_1}$ always holds. The negation of
the equality is therefore $2^{\aleph_1} > \mathfrak{c}$. The equality implies
that the [continuum hypothesis](ch.md) fails, since
[$2^{\aleph_1} = \mathfrak{c}$ implies CH fails](../theorems/continuum-power-aleph-one-implies-not-ch.md).
