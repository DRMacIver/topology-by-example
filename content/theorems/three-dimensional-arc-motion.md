---
name: Realising an ambient isotopy of an image subarc in dimension three
kind: general
concerns: {properties: [compact, locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.PanelContact.Ready.move
---
## Statement

Let $f$ be a homeomorphism of a [compact](../properties/compact.md)
metric space $X$, and $O$ an open subset containing no fixed point
of $f$. Call an open embedding $\mathbb R^3\to X$ a *chart*.
Let $C$ be a compact subset of a coordinate line in a chart, and
suppose
$$
 f(C)=\beta([0,1])\cup B,\qquad B\cap O=\varnothing,
$$
where $B$ is compact and $\beta(s)=e(s,0,0)$ in a possibly
different chart $e$.

Let $G_t$ be an isotopy from the identity, fixing an open
neighbourhood $W$ of both endpoints of $\beta$ pointwise.
Assume $G_t(\beta(s))\in O$ whenever $\beta(s)\notin W$.
Suppose both $\beta$ and $\gamma=G_1\circ\beta$ miss $C$.
Intermediate arcs may intersect $C$.

There are isotopies $P_t,Q_t$ from the identity supported in
compact subsets of $O$, with $P_1$ fixing $C$ pointwise and
$Q_1$ fixing $B$ pointwise, such that
$$
 Q_1(\beta(s))=\gamma(s)\quad(0\le s\le1),\qquad
 \operatorname{Fix}(Q_1 f P_1)=\operatorname{Fix}(f).
$$
Thus the new map agrees with $f$ on a neighbourhood of its fixed
set, and has the prescribed values on all of $C$. For every
isotopy the maps and their inverses are jointly continuous in
time and position.

## Proof

[Factor the isotopy into panel moves](three-dimensional-arc-panels.md)
with all panels in $O$. We proceed by induction on their number,
the empty sequence requiring no change.

*Clearing the next arc.* Suppose the current arc misses $C$.
The upper edge of the next panel lies on a coordinate line in
a chart. Indeed, extend its height function constantly past its
two endpoints and shear the height coordinate by that function.
By [separation of chart lines](three-dimensional-chart-lines.md)
we can move this edge off $C$ by a homeomorphism fixing everything
outside $O$ and fixing the current and final arcs pointwise.
The allowed open set contains every contact, since both arcs
miss $C$. Apply this homeomorphism to the current panel and all
subsequent ones. They are still panels in $O$, the destination
is unchanged, and the entire next arc now misses $C$.

*Realising the move.* Add to $B$ the two closed portions of the
current arc outside the open parameter interval being replaced.
This enlarged compact set misses every nondegenerate segment
of the current panel by the definition of a panel move. Apply
[the panel crossing theorem](three-dimensional-panel-crossing.md)
to realise this move by isotopies with endpoints $P,Q$. The map
$QfP$ has the same fixed points as $f$ and sends $C$ onto the
union of the next arc and the original $B$.

Continue with $QfP$ and the shortened sequence. At this stage
the current arc need only be continuous, since we already have
the remaining panels. If the later corrections have endpoints
$P',Q'$, the combined endpoints are $PP'$ and $Q'Q$.
They have the required supports and preserve the indicated sets
pointwise. Each step remembers the parametrisation.
$\blacksquare$
