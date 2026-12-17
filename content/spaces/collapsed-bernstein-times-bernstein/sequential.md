---
value: false
status: lean
lean: TopologyByExample.CollapsedBernstein.not_sequential_prod
---
Write $B$ for Bernstein’s connected set, $D$ for the closed discrete
set and $q:B\to B/D$ for the collapse with tip $p$. We show that
$(B/D)\times Y$ is nonsequential whenever $Y$ is a second-countable
metric space that is not σ-compact. This applies to $Y=B$.

Choose $y\in Y$ with no compact neighbourhood. Otherwise a countable
subcover by interiors of compact neighbourhoods would give a countable
compact cover. In each member $V_n$ of a countable neighbourhood base
at $y$, choose a closed neighbourhood inside $V_n$. It is noncompact
and Lindelöf, so contains a countably infinite closed discrete set
$\{y_{nm}:m\in\mathbb N\}$, closed also in $Y$.

Choose distinct $d_n\in D$. Since $D$ has empty interior, we can
choose $x_{nm}\in B\setminus D$ tending to $d_n$ as $m\to\infty$,
all within $1/(n+1)$ of $d_n$. These balls are locally finite.
Indeed every point has a ball meeting at most one centre, and the
concentric ball of half that radius meets only finitely many of the
chosen balls since their radii tend to zero.

The set of pairs $(q(x_{nm}),y_{nm})$ misses $(p,y)$ but meets
every basic neighbourhood of it. Choose $n$ to fit the second
coordinate, then $m$ to fit the first.

For a convergent sequence of such pairs, the second coordinates
together with their limit form a compact set. They therefore use
only finitely many entries in each row. Every subset of the first
coordinates before collapse is closed by local finiteness. The map
$q$ is closed, so every subset of their images is closed too.
Thus the first coordinate is eventually constant. This value comes
from a single point outside $D$, which lies in just finitely many
rows. The pairs are therefore eventually in a finite set, and the
limit belongs to the set of pairs. This sequentially closed set is
not closed. $\blacksquare$
