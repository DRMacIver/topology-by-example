---
name: The nested angles form a $G_\delta$ subset of the plane
status: lean
lean: TopologyByExample.NestedAngles.isGδ_nestedAngles
order: 2
---
## Statement

The set $X$ is a $G_\delta$ subset of the plane.

## Proof

Let $T = \{0\} \cup \{1/(n + 1) : n \ge 1\}$, a sequence converging to $0$ together with its limit,
so a compact subset of $\mathbb{R}$. Let
$$P = \{(x, y) : \text{there is } s \in T \text{ with } x \ge 0,\ y = 1 - xs,\ xs + s \le 1\},
\qquad Q = \{(x, y) : y \in T,\ xy + y \le 1\}.$$

*$P$ and $Q$ are closed.* The set $Q$ is defined by closed conditions on continuous functions of
$(x, y)$. The set $F$ of triples $(x, y, s)$ in $\mathbb{R}^2 \times T$ with $x \ge 0$,
$y = 1 - xs$ and $xs + s \le 1$ is closed in $\mathbb{R}^2 \times T$, and $P$ is its image under the
projection to $\mathbb{R}^2$. Since $T$ is compact, this projection maps closed sets to closed sets:
if $p \notin P$, then for each $s \in T$ the point $(p, s)$ has a product neighbourhood
$U_s \times V_s$ missing $F$; finitely many $V_s$ cover $T$, and the intersection of the
corresponding $U_s$ is a neighbourhood of $p$ missing $P$. So $P$ is closed.

*What they contain.* For $s = 1/(n + 1)$ the conditions defining $P$ say that $y = 1 - x/(n + 1)$
and $0 \le x \le n$, since $xs + s = (x + 1)/(n + 1)$: these are the points of $S_n$. For $s = 0$
they give the ray $\{(x, 1) : x \ge 0\}$. In the same way the points of $Q$ with $y = 1/(n + 1)$
are those of $H_n$, and those with $y = 0$ are the points of the axis. So $P \cup Q$ is $X$
together with the ray, and the points of $X$ on the line $y = 1$ are just $a$ (the segments meet
that line only at $a$, the half-lines and the axis not at all). Hence
$$X = (P \cup Q) \cap \bigl(\{(x, y) : x \le 0\} \cup \{(x, y) : y \ne 1\}\bigr).$$
The first set is closed and the second is the union of a closed set and an open set; closed and
open subsets of the plane are $G_\delta$ sets, and finite unions and intersections of $G_\delta$
sets are $G_\delta$ sets. $\blacksquare$
