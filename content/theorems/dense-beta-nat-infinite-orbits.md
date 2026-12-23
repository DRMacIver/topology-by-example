---
name: A dense copy of βℕ forces infinitely many homeomorphism orbits
kind: general
concerns:
  properties: [countable-pi-weight, finitely-many-orbits, open-orbits, semi-hausdorff, contains-beta-nat]
status: lean
lean: TopologyByExample.RegularOpenOrbitCodes.dense_betaNat
---
## Statement

If $X$ contains a dense [copy of $\beta\mathbb N$](../properties/contains-beta-nat.md),
then $X$ has infinitely many [homeomorphism orbits](../properties/finitely-many-orbits.md)
and at least one of them [fails to be open](../properties/open-orbits.md).
No separation assumption on $X$ is needed.

## Proof

Write $K$ for the copy. Its principal ultrafilters form a countable dense
subset of $X$. For each principal ultrafilter $n$, choose an open $B_n$ with
$B_n\cap K=\{n\}$. Every nonempty open $U$ contains some $n$ and then
$B_n\subseteq\overline U$, since every open set meeting $B_n$ contains $n$.

Distinct points of $K$ have disjoint relative open neighbourhoods.
Any two open sets inducing those neighbourhoods are disjoint by density.
The interior of the closure of the first separates the two points by a
regular open set in $X$. If there were finitely many orbits or every orbit were open, the
[regular open count](regular-open-orbit-codes.md) would give
$|K|\leq\mathfrak c$, whereas $|K|=2^{\mathfrak c}$. $\blacksquare$
