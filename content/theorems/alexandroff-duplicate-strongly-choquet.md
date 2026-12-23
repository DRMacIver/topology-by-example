---
name: An Alexandroff duplicate is strongly Choquet iff the space is
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.strongly-choquet, arg1.strongly-choquet]
  - [result.strongly-choquet, ~arg1.strongly-choquet]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.stronglyChoquet_lift
lean_proof: >-
  ⟨TopologyByExample.AlexandroffDuplicate.stronglyChoquet_reflect,
  TopologyByExample.AlexandroffDuplicate.stronglyChoquet_lift⟩
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[strongly Choquet](../properties/strongly-choquet.md) if and only if $X$ is strongly Choquet.

## Proof

Let $\pi:D(X)\to X$ be the projection and $i(x)=(x,0)$. Both maps are continuous and $\pi\circ i$ is the identity.

*From $D(X)$ to $X$.* The second player on $X$ simulates a play on $D(X)$. Let $V$ be the last reply in the simulated play,
with $V=D(X)$ at the start. When the first player marks $x$ in the open set $U$, the simulated move is the point $i(x)$ in
$\pi^{-1}(U)\cap V$. If the winning strategy on $D(X)$ answers with $V'$, the reply on $X$ is $i^{-1}(V')$. It contains
$x$ and is contained in $U$. The next marked point $x'$ belongs to $i^{-1}(V')$, so $i(x')\in V'$ and the simulated play can
continue. Some point $z$ belongs to all the sets played on $D(X)$, and $\pi(z)$ belongs to all the sets played on $X$.

*From $X$ to $D(X)$.* If the first player marks an isolated point $(x,1)$, reply with $\{(x,1)\}$. From then on this is the
only point that can be marked, so it belongs to all the sets played. If the first player marks $(x,0)$ in an open
set $U$, choose an open neighbourhood $W$ of $x$ and a finite set $F$ with
$\pi^{-1}(W)\setminus(F\times\{1\})\subseteq U$. Let the winning strategy on $X$ answer the point $x$ in $W$ with $W'$, and
reply with $\pi^{-1}(W')\setminus(F\times\{1\})$. The next set played, if its marked point has the form $(x',0)$, gives in
the same way an open set contained in $W'$. So if no isolated point is ever marked, the simulated play on $X$ is legal, and
some $z\in X$ belongs to all the sets $W$. Then $(z,0)$ belongs to all the sets played on $D(X)$. $\blacksquare$
