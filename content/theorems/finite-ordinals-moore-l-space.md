---
name: Isolated points at finite ordinals in Moore’s L-space
kind: general
concerns:
  properties: [has-isolated-point]
status: lean
lean: TopologyByExample.CountableDeletion.Moore.countable_open
---
## Statement

[Moore's $L$-space](../spaces/moore-zfc-l-space/index.md) has a
countably infinite open set consisting of isolated points.

## Proof

Write $p_\beta$ for the point indexed by $\beta$. For any positive
finite ordinal $n$, the lower trace $L(n,\beta)$ lies below $n$.
Counting oscillations along this trace gives at most $n$ oscillations.
Hence the possible values of $p_\beta(n)$ for $\beta>n$ lie in the
finite set
$$
\{(k+1)z_n:0\le k\le n\}.
$$
The independence of the generators excludes $0$ from this set.
For $\beta\le n$ the coordinate is $0$. Taking the inverse image of
the complement of the displayed set under the $n$th projection shows
that $\{p_\beta:\beta\le n\}$ is open.

Every point of this finite open set is isolated since the space is
[Hausdorff](../spaces/moore-zfc-l-space/t2.md). The union over $n$
has the desired properties. $\blacksquare$
