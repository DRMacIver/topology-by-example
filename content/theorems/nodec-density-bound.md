---
name: 'Cellularity and tightness bound density in nodec spaces'
kind: general
concerns:
  properties: [nodec, countable-chain-condition, countable-tightness, separable]
status: lean
lean: TopologyByExample.NodecDensity.density_bound
---
## Statement

For every [nodec](../properties/nodec.md) space $X$,
$$
d(X)\leq\max\{c(X),t(X)\}.
$$
Here $d$ is density, $c$ cellularity and $t$ tightness, all taken
to be at least $\aleph_0$. No separation assumption is needed.

## Proof

Every nonempty open $U$ contains a nonempty open $V$ lying in
the closure of at most $t(X)$ points. To see this, take $x\in U$.
If $x$ is isolated we can take $V=\{x\}$. Otherwise
$x\in\overline{U\setminus\{x\}}$. By tightness there is a set
$D\subseteq U\setminus\{x\}$ of size at most $t(X)$ with
$x\in\overline D$. Hence $D$ is not closed. The nodec condition
gives $\operatorname{int}\overline D\ne\varnothing$. This interior
meets $D$ and hence meets $U$, so take its intersection with $U$
as $V$.

By Zorn's lemma choose a maximal disjoint family of such open
sets $V$, using the union as an upper bound of a chain. Their
union is dense by the preceding observation. There are at most
$c(X)$ members. The union of their witnessing sets $D$ is dense
and has size at most $c(X)t(X)=\max\{c(X),t(X)\}$. $\blacksquare$
