---
name: Core compactness
order: 13
when: [closed]
status: lean
lean: TopologyByExample.InfiniteChain.coreCompact_iff
---
## Statement

Suppose compact residuals are closed. Then $E$ is
[core-compact](../../../properties/core-compact.md) if and only if $Z$ is.

## Proof

*From $Z$ to $E$.* Suppose $Z$ is core-compact. Given a
[basic neighbourhood](neighbourhoods.md) $W_y\cap\pi^{-1}U$ of $y$,
take $V$ open with $\pi(y)\in V\ll U$. Select the least point of
each fibre in $W_y$. Off $o$ there is no choice, and over $o$ take
$o$ if $y$ is old or $p_n$ if $y=p_n$. This gives a
[continuous section](sections.md).

Pull an open cover of $W_y\cap\pi^{-1}U$ back along this section.
Finitely many members of the resulting cover of $U$ cover $V$.
The corresponding original opens cover $W_y\cap\pi^{-1}V$, since
an open containing the least available point of a fibre contains
all higher points. Thus $W_y\cap\pi^{-1}V\ll W_y\cap\pi^{-1}U$.

*From $E$ to $Z$.* Suppose $E$ is core-compact. Given $z\in U$ open in $Z$,
choose $B$ open in $E$ with $z\in B\ll\pi^{-1}U$. Pull an open
cover of $U$ back by $\pi$ and take finitely many members covering
$B$. The corresponding opens cover $\pi[B]$, so
$z\in\pi[B]\ll U$ with $\pi[B]$ [open](open-projection.md). $\blacksquare$
