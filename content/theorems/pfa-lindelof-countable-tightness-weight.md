---
name: Cardinality of countably tight Lindelöf spaces under PFA
kind: implication
hypotheses: [regular, t2, lindelof, countable-tightness, weight-at-most-c]
conclusion: cardinality-at-most-c
axioms: [pfa]
status: lean
lean: TopologyByExample.CompactHausdorff.pfa_lindelof_tight_weight
lean_proof: "TopologyByExample.CompactHausdorff.pfa_lindelof_tight_weight (TopologyByExample.SetTheory.PFAFor.base a1)"
references:
- source: dow-juhasz-2023
  locator: Theorem 3.3 in the arXiv version
  note: Under PFA the countable power of the weight bounds the cardinality of a regular space of countable free set number.
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Every regular Hausdorff Lindelöf space of countable tightness and
weight at most $\mathfrak c$ has cardinality at most $\mathfrak c$.
In particular this bound holds when the weight hypothesis is replaced
by [separability](separable-regular-implies-weight-at-most-c.md).

## Proof

A sequence $(x_\alpha)_{\alpha<\omega_1}$ is *free* if at every
$\beta<\omega_1$ the closures of the initial segment
$\{x_\alpha:\alpha<\beta\}$ and of the tail $\{x_\alpha:\alpha\ge\beta\}$
are disjoint.

In a Lindelöf space the closed tails have a common point. Otherwise
their complements would cover, yet any countably many of these
complements miss $x_\beta$ for $\beta$ larger than all the chosen
indices. By countable tightness the common point lies in the closure
of a countable subset of the sequence, hence in the closure of some
initial segment. This rules out free sequences of length $\omega_1$.

Under the Proper Forcing Axiom the Dow–Juhász bound for regular
spaces with no such sequence now gives
$|X|\le\max\{w(X),\aleph_0\}^{\aleph_0}\le\mathfrak c^{\aleph_0}
=\mathfrak c$. $\blacksquare$
