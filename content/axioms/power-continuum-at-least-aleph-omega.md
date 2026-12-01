---
name: The power set of the continuum is at least $\aleph_\omega$
abbreviation: $\aleph_\omega\leq2^{\mathfrak c}$
negation: $2^{\mathfrak c}<\aleph_\omega$
consistency: 'Both this comparison and its negation are consistent relative to ZFC: Easton forcing gives a continuum of size $\aleph_{\omega+1}$, while GCH gives $\mathfrak c=\aleph_1$ and $2^{\mathfrak c}=\aleph_2$.'
lean: Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum
references:
- source: friedman-honzik-2008
  locator: Definition 3.1 and Theorem 3.8
  note: 'consistency: realize an Easton function with $F(\aleph_0)=\aleph_{\omega+1}$ over a GCH model'
- source: godel-1940
  locator: consistency of GCH
  note: 'consistency of the negation: GCH gives the two relevant powers as the first and second uncountable cardinals'
---
## Statement

The **large-power-continuum comparison** states that $\aleph_\omega\leq2^{\mathfrak c}$, where $\aleph_\omega=\sup_{n<\omega}\aleph_n$ and $\mathfrak c=2^{\aleph_0}$.
