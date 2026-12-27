---
name: 'Finite common incidence with uncountable capture'
kind: general
axioms: [martins-axiom-aleph-one, continuum-aleph-two]
status: lean
lean: TopologyByExample.TransversalFans.Data.martin_data
---
## Statement

Assume [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md)
and [$\mathfrak c=\aleph_2$](../axioms/continuum-aleph-two.md).
On any alphabet $K$ of size $\aleph_1$ there is a
[full transversal fan](../families/transversal-fans/index.md)
in which distinct nodes have only finitely many common tips
and every uncountable partial transversal is captured in an
uncountable set.

## Proof

Work separately at each level $n$. By the
[enumeration bound](transversal-fan-enumeration.md) and
[$2^{\aleph_1}=\aleph_2$](transversal-fan-arithmetic.md),
list all partial transversals as $(B_\alpha)_{\alpha<\omega_2}$,
allowing repetitions. Recursively choose
$A_\alpha\subseteq B_\alpha$ meeting each earlier choice
in only finitely many points.

For a finite target take $A_\alpha=B_\alpha$. For a countably
infinite target take $A_\alpha=\varnothing$. Also take the
empty set for an uncountable target already meeting some
earlier choice in an uncountable set. In the remaining case
$B_\alpha$ is uncountable, and the sets
$B_\alpha\cap A_\beta$ for $\beta<\alpha$ are countable with
pairwise finite intersections. There are at most $\aleph_1$
of them. The [thinning lemma](transversal-fan-thinning.md)
gives an uncountable subset $A_\alpha$ of $B_\alpha$ meeting
each in a finite set.

Use the chosen sets as $\mathcal A_n$. All two-point
transversals occur, giving fullness. Each uncountable target
has been captured by its own stage. Two nodes at different
levels have at most one common tip since distinct branches
have just one splitting level. $\blacksquare$
