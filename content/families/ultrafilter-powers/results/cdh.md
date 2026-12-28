---
name: 'Countable dense homogeneity detects $P$-points'
order: 18
status: lean
lean: TopologyByExample.Canjar.cdh_iff
references:
  - source: kunen-medini-zdomskyy-2015-p-filters
    locator: 'Theorem 10 and Corollary 11, pp. 7–8'
    note: 'Countable dense homogeneity of ultrafilters, including the use of the cofinite sets.'
---
## Statement

The power $p^J$ is countable dense homogeneous if and only if $p$
is a $P$-point.

## Proof

*A $P$-point gives countable dense homogeneity.* For any two
countable dense sets the rows of their points form a countable
family in $p$. Take a pseudointersection in $p$ and apply the
[matching theorem](matching.md).

*Countable dense homogeneity gives a $P$-point.* Let $E$ be the
countable dense set of arrays with only finitely many zeros. If
$p$ is not a $P$-point, take the [closed countable non-Baire subspace](diagrams.md) $Q$. A homeomorphism carrying $E\cup Q$ onto
$E$ takes $Q$ to a closed subspace whose rows have $\mathbb N$ as
a common pseudointersection. That image is
[Baire](baire-subspaces.md), a contradiction. $\blacksquare$
