---
name: Small retracts near a homotopy unit inherit a strict unit
kind: general
concerns:
  properties: [h-space, totally-path-disconnected]
status: lean
lean: TopologyByExample.KannanRamp.local_unit
---
## Statement

Let $X$ have an [H-space structure](../properties/h-space.md) with
homotopy unit $e$, and let $Y$ be
[totally path disconnected](../properties/totally-path-disconnected.md).
Suppose there is an open neighbourhood $U$ of $e$ such that for every
neighbourhood $V\subseteq U$ of $e$ there are continuous maps
$$
i:Y\longrightarrow V,\qquad r:U\longrightarrow Y,
\qquad e\in i(Y),\quad ri=\mathrm{id}_Y.
$$
Then $Y$ admits a continuous multiplication with a two-sided unit.

## Proof

Write $\mu$ for the multiplication on $X$. Since $\mu(e,e)=e$,
there is a neighbourhood $V\subseteq U$ of $e$ with $\mu(V\times V)\subseteq U$.
Both unit homotopies fix $e$ throughout. By compactness of the time
interval we may shrink $V$ so that both homotopies take $V$ into $U$
at every time.

Choose $i,r$ as in the hypothesis and $u$ with $i(u)=e$. Define
$m(a,b)=r(\mu(i(a),i(b)))$. For every $a\in Y$ the unit homotopies
at $i(a)$ project under $r$ to paths in $Y$ joining $m(u,a)$ and
$m(a,u)$ respectively to $a$. Both paths are constant, so both
products equal $a$. $\blacksquare$
