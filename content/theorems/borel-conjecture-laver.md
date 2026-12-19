---
name: Borel’s conjecture in the Laver model
kind: general
status: lean
lean: TopologyByExample.Forcing.borelIn_laver
references:
  - {source: laver-1976-consistency-borel-conjecture, locator: 'pp. 152–168', note: 'iteration of Laver forcing and the proof of consistency'}
---
## Statement

Let $M$ be a countable transitive model of ZFC and the
[continuum hypothesis](../axioms/ch.md). Iterate Laver forcing over
$M$ with countable supports for $\omega_2^M$ stages. The resulting
generic extension satisfies [Borel’s conjecture](../axioms/borel-conjecture.md).

## Proof

Use the [nested partition formulation](borel-conjecture-partitions.md).
Suppose there are $\aleph_1$ distinct sequences satisfying its hypotheses.
Once two sequences differ at some coordinate, the two whole classes
containing them there have disjoint sets of labels at every later
coordinate. Thus the [sparse agreement theorem](laver-sparse-agreement.md)
applies. It gives a sequence of levels $f(n)$ at which any one sequence
of guesses catches only countably many of our sequences infinitely often.

For each member of the family, at least one of the two guesses provided
by the hypothesis must catch it infinitely often. Two countable sets
cannot cover the family. $\blacksquare$
