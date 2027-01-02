---
name: The full transversal dichotomy passes to the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: all-implies
property: full-transversal-dichotomy
status: lean
lean: TopologyByExample.Alpha.FullTransversalDichotomy.quotient
lean_proof: TopologyByExample.Alpha.FullTransversalDichotomy.quotient h1
---
## Statement

If $X$ satisfies the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md),
so does its [Kolmogorov quotient](../operators/kolmogorov-quotient.md).

## Proof

Write $q:X\to X_0$ for the quotient map. Every open set of $X$ is
a union of indistinguishability classes, hence has the form $q^{-1}(V)$
for an open $V\subseteq X_0$. Choose one representative of each
class. The traces of these open sets on the representatives correspond
exactly to the open sets $V$ of $X_0$, giving an embedding into $X$.
The dichotomy [passes to subspaces](subspace-full-transversal.md).
$\blacksquare$

The converse holds if some finite bound on class size applies to all
but finitely many classes. Indeed $q$ induces the topology of $X$, so
the [criterion for exceptional fibres](transversal-full-exceptions.md)
applies. Under
[$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md)
there is a [compact counterexample with finite classes of unbounded size](transversal-compact-copies.md).
