# The descriptive-set argument for Mauldin’s question

A. W. Miller, [On relatively analytic and Borel subsets](https://arxiv.org/abs/math/0305036),
Theorem 8 and the final paragraph of its proof, gives a consistency
argument. The following isolates the topological part of that argument
for TBE-OP-3016. There are two model-dependent inputs.

1. Some subset S of Cantor space of size at most ℵ₁ carries an analytic
   trace that is not a coanalytic trace. This means that the complement
   in S of the trace of some analytic A cannot be cut out by any ambient
   analytic set.
2. On each subset of Cantor space of size at most ℵ₁, one fixed universal
   Π⁰₃ set has the same trace as some Σ⁰₃ set. The approximating set can
   depend on the subset.

No model or consistency certificate is asserted here.

The [universal reduction](borel-traces.md) gives the relative rank
bound under the second hypothesis. At any cardinal κ the first
hypothesis needs κ ≥ ℵ₁, since every countable subset of Cantor
space is Borel. The second needs κ < 𝔠.

## Passing to the line

An inducing map realizes the Borel σ-algebra of its domain as the
inverse images of ambient Borel sets. Consequently the analytic
trace in the first hypothesis cannot be relatively Borel. Otherwise
its complement in S would be the trace of a Borel set, which is
analytic in Cantor space. This part needs no rank bound.

Embed Cantor space in the real line via the middle-thirds Cantor set.
The image of A is analytic. The restriction to S is a homeomorphism
onto its image, so the trace there remains non-Borel. Pullback by
the inverse of this homeomorphism also preserves the third additive
class. At the bound ℵ₁ the resulting subspace has size exactly ℵ₁.

In the catalogue convention, where opens are at rank zero, a countable
union of closed sets is at additive rank one. A countable union of Gδ
sets is at additive rank two. Hence the one ordinal 2 works for every
relative Borel set in the example.

[The catalogue implication](../../lean/TopologyByExample/OpenProblems/Resolved/MauldinTraces.lean)
uses those two explicit hypotheses. The consistency question still
requires a model in which both hold.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
