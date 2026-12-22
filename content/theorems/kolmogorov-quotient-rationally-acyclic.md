---
name: Rational acyclicity and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: rationally-acyclic
status: lean
lean: TopologyByExample.KolmogorovQuotient.rationallyAcyclicSpace_iff
---
## Statement

A space is [rationally acyclic](../properties/rationally-acyclic.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is.

## Proof

The [homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md)
given by the quotient projection preserves the number of path components.
It also induces isomorphisms on singular homology over $\mathbb Q$ in
every degree. In particular, rational homology vanishes in all positive
degrees on one side precisely when it does on the other. $\blacksquare$
