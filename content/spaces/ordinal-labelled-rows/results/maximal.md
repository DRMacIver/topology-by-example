---
name: 'An infinite trace away from the endpoint'
status: lean
lean: TopologyByExample.Alpha.NoethTower.maximal
---
## Statement

Every infinite subset of $D$ meets some block in an infinite set.

## Proof

Let $S\subseteq D$ be infinite. The graph of an injective sequence
in $S$ has a convergent subsequence in $E$. Indeed the ordinal
coordinates are bounded by a countable ordinal, so the sequence lies
in a compact first-countable subspace of $E$. Write $p=(\delta,u)$
for its limit.

The initial segment $[0,\delta]$ is open in $\Omega$, so after
discarding finitely many terms the nodes lie in $D_\delta$. Discard
also the possible node with graph point $p$. The shell numbers now
tend to infinity. The images of these nodes under $f_p$ form an
infinite set of integers. It meets each reserved $B_j$ finitely since
the matrix rows of index greater than $j$ avoid $B_j$.

Maximality of $\mathcal M$ gives a member $A$ meeting that image
infinitely. It must be unreserved, and $S\cap F(p,A)$ is infinite.
$\blacksquare$
