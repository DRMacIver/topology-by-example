---
name: 'Existence of a complementary pair'
order: 12
status: lean
lean: TopologyByExample.MichaelScale.exists_pair
axioms: [dominating-number-aleph-one]
---
## Statement

Assume the [dominating number is $\aleph_1$](../../../axioms/dominating-number-aleph-one.md).
There is a pair of families satisfying the defining conditions.

## Proof

Enumerate a dominating family as $(d_\alpha)_{\alpha<\omega_1}$.
At stage $\alpha$ choose a function $g_\alpha$ eventually bounding
all $d_\beta$ for $\beta\leq\alpha$. There are just countably many,
so the pointwise maximum of increasingly long finite lists suffices.

Build two sequences of infinite sets decreasing modulo finite sets.
At each stage let $P,Q$ be infinite pseudointersections of the two
preceding sequences. These exist by a diagonal choice, since the
sequences so far are countable and every finite intersection is
infinite. Use [alternating blocks](blocks.md) with $g_\alpha$ to
obtain $a_\alpha,b_\alpha$. The two infinite subsets witnessing
the inequalities become the next terms of the two sequences.

Extend each sequence together with the cofinite sets to an
ultrafilter. For any $g$ choose $\beta$ with $g\leq^*d_\beta$.
Every $\alpha\geq\beta$ then gives both required strict inequalities
on sets belonging to the respective ultrafilters. Only countably
many earlier ranges can be exceptions.

Neither family of ranges can be countable. Otherwise a diagonal
bound for its enumerations would contradict the strict inequality
at every sufficiently late stage. $\blacksquare$
