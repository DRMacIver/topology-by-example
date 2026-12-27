---
name: 'Detecting unboundedness by an ultrafilter'
order: 14
status: lean
lean: TopologyByExample.MichaelScale.capture
axioms: [dominating-number-aleph-one]
---
## Statement

Assume $\mathfrak d=\aleph_1$. A family of increasing enumerations
with no common eventual upper bound has no upper bound modulo some
free ultrafilter $U$. Here $f\leq_U g$ means
$\{n:f(n)\leq g(n)\}\in U$.

## Proof

Unboundedness persists on every infinite $P\subseteq\mathbb N$.
Otherwise compose a bound on $P$ with a map taking $n$ to a point
of $P$ above $n$. Monotonicity gives an eventual bound everywhere.

As in the [pair construction](existence.md), enumerate a dominating
family and build an almost decreasing sequence. Given an infinite
pseudointersection of the previous terms, some enumeration exceeds
$d_\alpha$ infinitely often there. Use that infinite subset for
the next term. Any free ultrafilter containing the sequence measures
these inequalities. A proposed upper bound is eventually below
some $d_\alpha$ and thus fails at that stage. $\blacksquare$
