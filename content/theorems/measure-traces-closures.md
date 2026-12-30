---
name: 'Closures of unions of measurable traces'
kind: general
concerns:
  properties: [extremally-disconnected, zero-dimensional]
status: lean
lean: TopologyByExample.BooleanSierpinski.refinement_closures
references:
  - {source: tall-1976-density-topology, locator: "Theorem 2.10, p. 277", note: "reports Scheinberg's extremally disconnected enlargement of the density topology"}
---
## Statement

Let $S\subseteq\mathbb R$ have finite outer measure. Fix a
measurable hull $P\supseteq S$ with $\lambda(P)=\lambda^*(S)$
and the [point ultrafilters](measure-traces-density.md) $p_x$.
On
$$
X=\{x\in S:P\in p_x\}
$$
take the traces $U^*=\{x\in X:U\in p_x\}$ of measurable sets as a
base. We call this the *measure refinement* of $S$. A point $x$
*accepts* a set $U$ if $U\in p_x$.

For every family of measurable sets $(U_i)_{i\in I}$ some countable
$J\subseteq I$ satisfies
$$
\overline{\bigcup_{i\in I}U_i^*}
  = \left(\bigcup_{i\in J}(P\cap U_i)\right)^*.
$$
The space is [zero-dimensional](../properties/zero-dimensional.md) and
[extremally disconnected](../properties/extremally-disconnected.md).

## Proof

Traces preserve finite intersections and complements, so they are
clopen. Null changes do not affect a trace. Every measurable
$V\subseteq P$ of positive measure has nonempty trace. In fact
$\lambda^*(S\cap V)=\lambda(V)$ by splitting the hull along $V$.
Almost every point of $V$ accepts both $V$ and $P$, so some point
of $S\cap V$ does.

Choose countably many countable unions of the sets $P\cap U_i$
whose measures approach the supremum of the measures of all such
unions. Their union $W$ attains that supremum and uses a countable
set $J$ of indices. For each $i$, $(P\cap U_i)\setminus W$ is null,
since otherwise adjoining $P\cap U_i$ would increase the measure.
Thus $W^*$ is a closed set containing all $U_i^*$.

Conversely, any basic neighbourhood $V^*$ of a point of $W^*$ gives
$V\cap W$ positive measure. For some $i\in J$ the set $V\cap P\cap U_i$
then has positive measure. Its trace witnesses that $V^*$ meets
$U_i^*$.

Every open set is a union of traces, so its closure is a trace and
therefore open. $\blacksquare$

Almost every point of $P$ accepts $P$, so $X$ omits only a null
subset of $S$. In particular $\lambda^*(X)=\lambda^*(S)$, and $X$ is
empty when $S$ is null.
