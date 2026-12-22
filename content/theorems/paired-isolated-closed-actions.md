---
name: Pairing isolated and closed points to preserve homeomorphisms
kind: general
concerns:
  properties: [has-isolated-point, has-closed-point, rigid,
    nontrivial-point-stabilizers, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.TipPair.actions
---
## Statement

Let $X$ have at least two isolated points. For each isolated point
$i$ adjoin points $u_i,t_i$ to form $C(X)$. An open set has open
trace on $X$ and satisfies the following two conditions.

* If it contains $u_i$, it contains $i$.
* If it contains $t_i$, it contains $u_i$ and all of $X$.

Each homeomorphism $f$ of $X$ extends uniquely to $C(X)$, taking
$u_i,t_i$ to $u_{f(i)},t_{f(i)}$, respectively. These extensions
give a group isomorphism onto the homeomorphism group of $C(X)$.
The stabilisers of $u_i$ and $t_i$ correspond to that of $i$.

## Proof

Write $x\le y$ for $y\in\overline{\{x\}}$. The new relations are
$i\le u_i\le t_i$ and $x\le t_i$ for every $x\in X$. In particular
each $t_i$ is closed and these are all the closed points. An original
point lies below at least two closed points, while a new point lies
below just one. Thus every homeomorphism preserves $X$ and permutes
the two families of new points separately. The unique original
point below $u_i$ is $i$, and the only closed point above $u_i$
is $t_i$. This forces the extension formula. Conversely the formula
and its inverse preserve open sets, so all extensions exist and the
stabiliser assertion follows. $\blacksquare$
