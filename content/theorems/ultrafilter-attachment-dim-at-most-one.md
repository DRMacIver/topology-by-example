---
name: Covering dimension of an attachment with a single core point
kind: general
concerns:
  properties: [t1, dim-at-most-one]
status: lean
lean: TopologyByExample.UltrafilterAttachment.coveringDimLe_singleton
---
## Statement

Let $D$ be a [$T_1$ space](../properties/t1.md) of
[covering dimension](../properties/dim-at-most-one.md) at most $n$.
If $K\subseteq D$ has between one and $n+1$ points, then the
[ultrafilter attachment](../operators/ultrafilter-attachment.md) to $D$
with marks $K$ and a single core point $r$ has dimension at most $n$.

## Proof

Given a finite open cover $(U_i)_{i<m}$ of the attachment, choose for
each $d\in K$ an index $j(d)$ with $d\in U_{j(d)}$. On $D$ form the cover
$$
W_i=(U_i\cap D)\setminus\{d\in K:j(d)\ne i\}.
$$
The deleted sets are finite and closed. Shrink this open cover to an open
cover $(V_i)_{i<m}$ of order at most $n+1$.

Adjoin $r$ to each $V_i$ meeting $K$. The resulting sets are open and
still lie in the respective $U_i$, since every open set meeting $K$
contains $r$. They cover $r$ because $K$ is nonempty. Only indices in
$j[K]$ can occur at $r$, so the order there is at most $n+1$, as it
already was on $D$. $\blacksquare$
