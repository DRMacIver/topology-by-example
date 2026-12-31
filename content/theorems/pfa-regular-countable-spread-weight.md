---
name: Cardinality of regular T₀ spaces of countable spread under PFA
kind: implication
hypotheses: [regular, t0, countable-spread, weight-at-most-c]
conclusion: cardinality-at-most-c
axioms: [pfa]
status: lean
lean: TopologyByExample.CompactHausdorff.pfa_regular_spread_weight
lean_proof: "TopologyByExample.CompactHausdorff.pfa_regular_spread_weight (TopologyByExample.SetTheory.PFAFor.base a1)"
references:
- source: dow-juhasz-2023
  locator: Theorem 3.3 in the arXiv version
  note: The cardinal bound for regular spaces with no uncountable free sequence.
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Every [regular](../properties/regular.md) [T₀](../properties/t0.md)
space of [countable spread](../properties/countable-spread.md) and
[weight at most the continuum](../properties/weight-at-most-c.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

A sequence $(x_\alpha)_{\alpha<\omega_1}$ is *free* if for every
$\beta<\omega_1$ the closures of the initial segment before $\beta$
and of the tail starting at $\beta$ are disjoint. For each $\alpha$,
the open set
$$
X\setminus\left(
\overline{\{x_\xi:\xi<\alpha\}} \cup
\overline{\{x_\xi:\xi>\alpha\}}
\right)
$$
contains $x_\alpha$ by freeness at $\alpha$ and $\alpha+1$.
It contains no other term. Thus the terms are distinct and form
an uncountable discrete subspace, contradicting countable spread.

A regular T₀ space is Hausdorff. The
[Dow–Juhász bound for regular Hausdorff spaces with no uncountable free sequence](pfa-compact-t2-countably-tight-weight-at-most-c-implies-card-at-most-c.md)
now gives
$|X|\leq\max\{\aleph_0,w(X)\}^{\aleph_0}
\leq\mathfrak c^{\aleph_0}=\mathfrak c$. $\blacksquare$
