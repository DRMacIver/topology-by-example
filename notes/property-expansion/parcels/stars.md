# Two sizes of star selections

For an open cover fix a maximal subset meeting each cover member
at most once. Its star is the whole space by maximality. The set
is discrete and, for a T₁ space, closed. It has cardinality bounded
by the size of any subcover. These arguments give upper bounds on
weak extent by spread, extent in the T₁ case, and Lindelöf degree.
The choice of a dense set also bounds weak extent by density.

One cover member per chosen point converts a point selection to a
subfamily selection. A subfamily with dense union suffices for the
latter problem. The two star degrees therefore satisfy
$\operatorname{stL}(X)\leq\min(\operatorname{we}(X),wL(X))$.

For products cover the second factor by compact pieces. Fixing such
a piece, choose a finite set of rectangles covering the piece over
each point in the first factor, with a common horizontal neighbourhood.
A point selection for those horizontal neighbourhoods, crossed with
a dense set in the second factor, has a star covering the piece.
For a subfamily selection, take the finite sets of cover members
associated with the selected horizontal neighbourhoods. At a point
of intersection in the first factor they cover the whole vertical
piece. Union over all the pieces. The resulting bounds use the compact
covering number and, only for the point version, the density of the
second factor.

The [selection bounds](../../../lean/TopologyByExample/Cardinals/StarInequalities.lean)
and [product estimates](../../../lean/TopologyByExample/Cardinals/StarProducts.lean)
apply to arbitrary spaces except where the argument requires closed points.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
