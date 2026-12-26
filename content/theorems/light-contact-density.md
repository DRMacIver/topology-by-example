---
name: Dense traces on continua in a contact set
kind: general
concerns:
  properties: [dim-at-most-one, t1, totally-disconnected, compact, connected]
status: lean
lean: TopologyByExample.MonotoneLight.dense_on_contact
---
## Statement

Let $f\colon Y\to X$ be a continuous map with
[totally disconnected](../properties/totally-disconnected.md) fibres.
Suppose $Y$ is Hausdorff, $X$ is $T_1$ and
[$\dim X\le 1$](../properties/dim-at-most-one.md).
For a closed set $B\subseteq X$ put
$$
P(B)=\bigcap\{\overline{f^{-1}(U)}:B\subseteq U,\ U\text{ open in }X\}.
$$
Call $P(B)$ the **contact set** of $B$ for $f$. The closures are taken
in $Y$. If $C\subseteq P(B)$ is compact and connected with at least
two points, then $f^{-1}(U)\cap C$ is dense in $C$ for every open $U$
containing $B$.

## Proof

Put $K=C\setminus f^{-1}(U)$. We first separate two points of $K$
with distinct images $a,b$. Shrink the open cover
$$
U,\qquad X\setminus(B\cup\{a\}),\qquad X\setminus(B\cup\{b\})
$$
to an open cover $U',V',W'$ with empty triple intersection. The set
$U'$ still contains $B$, so $C\subseteq\overline{f^{-1}(U')}$.
The last two inverse images cover $K$ and cannot meet there. Indeed,
if the open set $f^{-1}(V'\cap W')$ met $C$, it would meet $f^{-1}(U')$.
The two points must belong to different members of this disjoint cover
of $K$. Thus every nonempty connected subset of $K$ lies in a fibre,
and $K$ is totally disconnected.

If $K$ had nonempty interior in $C$, the compact Hausdorff space $K$
would have a nonempty clopen set $D$ inside that interior. Indeed, its
[quasi-components](compact-t2-component-quasi-component.md) are
singletons, and by compactness finitely many clopen neighbourhoods
of an interior point have intersection inside the interior. Now $D$
is closed in $C$ by compactness and open there because it is relatively
open in $K$ and lies in its interior. Connectedness gives $C=D$, impossible
since $K$ is totally disconnected and $C$ has at least two points.
$\blacksquare$
