---
name: 'Two $F_\sigma$ bounds and a converging neighbourhood'
kind: general
concerns:
  properties: [countable, frechet-urysohn, alpha-4]
status: lean
lean: TopologyByExample.Alpha.Transversal.fSigma_iff_neighbourhood
---
## Statement

Take a surjective enumeration $f\colon\mathbb N\to X$ of a
[Fréchet–Urysohn space](../properties/frechet-urysohn.md)
whose [open codes](transversal-analytic-open-codes.md) form an
[$F_\sigma$ set](../glossary/g-delta-and-f-sigma-sets.md). For a fixed $x\in X$ the following are equivalent.

1. The sets of indices $I$ for which $f[I]$ converges to $x$ form an
   $F_\sigma$ subset of Cantor space.
2. Some neighbourhood of $x$ converges to $x$ as a set.

## Proof

The [compact cover argument](transversal-low-base.md) gives
[$\alpha_4$](../properties/alpha-4.md) at $x$ from the two
hypotheses on the space. Apply the
[one-test criterion](alpha-four-fsigma-neighbourhood.md)
on $f[\mathbb N]=X$. In the reverse direction the one test is the
complement of the given neighbourhood. Finiteness of the set of
selected values in that complement is a countable union of closed
conditions, one for each finite list of allowed values. $\blacksquare$
