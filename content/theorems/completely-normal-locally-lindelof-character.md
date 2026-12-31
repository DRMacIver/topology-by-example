---
name: 'Countable local bases by separating incomparable points'
kind: general
concerns:
  properties: [completely-normal, locally-compact, hereditarily-lindelof, first-countable]
status: lean
lean: TopologyByExample.Alpha.NormalLimits.first_of_local
---
## Statement

Let $X$ be [completely normal](../properties/completely-normal.md) and
[locally compact](../properties/locally-compact.md). Suppose the generic points of each singleton closure, that is, the points with
the same closure as the singleton, form a relative $G_\delta$,
and each point has a [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
neighbourhood. Then $X$ is [first countable](../properties/first-countable.md).

## Proof

Fix $x$ and a hereditarily Lindelöf neighbourhood $D$. Take open
neighbourhoods $V_n$ of $x$ whose traces on $\overline{\{x\}}$
[form a base at $x$ there](completely-normal-specialization-chains.md).
By local compactness choose compact neighbourhoods $K_n$ of $x$ with
$K_0\subseteq D\cap V_0$ and $K_{n+1}\subseteq K_n\cap V_{n+1}$.
For each $y\in D$ incomparable with $x$ in the
specialization preorder, complete normality gives disjoint open neighbourhoods $O_y$ of $x$ and $W_y$ of $y$. Countably many $W_y$ cover all the
incomparable points in $D$.

For each open neighbourhood $U$ of $x$, choose $n$ with
$K_n\cap\overline{\{x\}}\subseteq U$. Every point above $x$ belongs
to $U$, so $K_n\setminus U$ consists entirely of incomparable points.
It is compact, hence covered by finitely many of the chosen $W_y$.
Intersecting $K_n$ with the corresponding $O_y$ gives a neighbourhood
of $x$ inside $U$. All such finite intersections form a countable
local base. $\blacksquare$
