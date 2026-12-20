---
value: false
status: lean
lean: TopologyByExample.PairedMoore.not_omegaLindelof
---
Call $p^0_\beta,p^1_\beta$ a matching pair. Take all open subsets of
the sum containing at most countably many matching pairs. Each such
set is proper.

Given a finite set of points, take $\alpha<\omega_1$ at least as
large as each of their indices. Choose disjoint open neighbourhoods
$V$ of $z_\alpha$ and $W$ of $0$ in the circle. Take the open set
consisting of the points $p^0_\beta$ with
$p^0_\beta(\alpha)+z_\alpha\in V$ and the points $p^1_\beta$ with
$p^1_\beta(\alpha)\in W$.

This set contains both points for every $\beta\le\alpha$.
For $\beta>\alpha$ the two expressions tested for membership
are equal, so at most one point of that pair belongs to the set.
Thus the set contains the given finite set and only countably many
matching pairs.

The family is therefore an [ω-cover](../../properties/omega-lindelof.md).
Any countable subfamily leaves uncountably many matching pairs
contained in no single member, so it cannot be an $\omega$-cover.
$\blacksquare$
