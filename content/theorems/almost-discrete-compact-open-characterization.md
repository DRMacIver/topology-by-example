---
name: 'Compact-open group operations at a single nonisolated point'
kind: general
concerns: {properties: [almost-discrete, compact-open-homeo-group, compact, anticompact, t1]}
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.compact_open_iff
---
## Statement

Let $p$ be the unique nonisolated point of an
[almost discrete space](../properties/almost-discrete.md) $X$.
Write $M$ for the intersection of all neighbourhoods of $p$.
The compact-open topology makes $\mathrm{Homeo}(X)$ a topological
group exactly when $X$ is compact or $K\setminus M$ is finite for
every compact $K\subseteq X$.

## Proof

*Sufficiency.* Every homeomorphism fixes $p$ and preserves $M$. The
[compact case](almost-discrete-compact-implies-compact-open-homeo-group.md)
is known. For the other sufficient condition, consider a compact
$K$ and open $U$ with $g[K]\subseteq U$. If $p\notin K$, then
$K$ is finite. Otherwise $p\in U$ and $M\subseteq U$, so it
suffices to prescribe $g$ on the finite set $K\setminus M$.
Apply the [finite agreement criterion](almost-discrete-compact-open-criterion.md).

*Necessity.* Suppose $X$ is noncompact and $K\setminus M$ is infinite
for some compact $K$. Choose distinct $y_n$ in $K\setminus M$.
They converge to $p$, since a neighbourhood of $p$ omits only
finitely many points of $K$. Some open neighbourhood $V$ of $p$
has infinite complement, since otherwise every open cover would
have a finite subcover. Choose distinct $e_n$ outside $V$.

Both sequences consist of clopen singletons. Each point outside $M$
is isolated and can be excluded by an open neighbourhood of $p$.
The sequence $(e_n)$ is locally finite, and each point other than
$p$ has a neighbourhood meeting only finitely many terms of $(y_n)$.
We can therefore use the
[shift argument](isolated-sequences-not-compact-open-homeo-group.md)
with clopen singletons even without Hausdorff separation. Discard a
finite initial part of $(y_n)$ so that it lies in $V$. For each $n$
fix $y_i$ for $i<n$, map $y_i$ to $y_{i+1}$ for $i\ge n$, map
$e_n$ to $y_n$ and map $e_{i+1}$ to $e_i$ for $i\ge n$.
Fix every remaining point. The maps and their inverses are
continuous at $p$ by convergence of the $y_i$ and local finiteness
of the $e_i$.

These homeomorphisms converge to the identity in the compact-open
topology. Indeed a compact set meets only finitely many $e_i$.
If it omits $p$ it is finite, and if it contains $p$, any open
set containing it contains a tail of $(y_i)$. But the inverses
send $y_n$ outside $V$, even though $V$ contains the compact set
$\{p\}\cup\{y_i:i\in\mathbb N\}$. Inversion is discontinuous. $\blacksquare$
