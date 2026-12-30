---
name: 'Zero covering dimension on the centres gives an upper bound of two'
kind: general
concerns:
  properties: [finite-dimensional, dim-at-most-one]
status: lean
lean: TopologyByExample.HalfLineBridges.Layers.upper
---
## Statement

Use the [two-circle construction](two-circle-real-charts.md) with
the [numbered intervals](two-circle-regular-points.md). If the centre
space $X$ is $T_1$ and has covering dimension at most zero, then the
resulting space $Y$ has covering dimension at most two.

## Proof

Given a finite open cover $(U_i)$ of $Y$, we construct three families
of open sets indexed by the same finite set, each subordinate to
$(U_i)$ and pairwise disjoint within the family.

*The centres.* On $X$ take a disjoint open shrinking $(V_i)$ of the
restricted cover. Enlarge each $V_i$ by adjoining all points assigned
to its members in the construction. Take the interior in $Y$ and
intersect with $U_i$. The resulting sets are disjoint because points
are assigned to at most one centre. They cover $X$ since the curves
through centres of $V_i$ can be taken inside the enlargement of $V_i$.

*The two circles.* Choose a dense set $D$ of noncentres with closed
neighbourhood bases in $Y$. This is possible by
[the countable exception bound](two-circle-regular-points.md),
since the circles are open and their union is dense. On each open
circle take a finite cover by short open intervals with endpoints in
$D$, each interval inside some $U_i$. Such intervals are available
around each point, and the circle is compact.

Group the intervals according to the chosen $U_i$, giving open
sets $W_i$. Put the indices in order and remove from each $W_i$ the
closures in $Y$ of all earlier sets in this family. The resulting
sets are disjoint and open. They cover the circle except possibly
at the finitely many endpoints. Indeed, any missed point belongs
to a first $W_i$ but lies in the closure of an earlier one. Inside
the circle only interval endpoints can have been added by closure.
Do this separately on the two circles.

*Filling the gaps.* The remaining points form a finite subset
$E$ of $D$. Add them one at a time to the family covering the centres.
For $y\in E$ choose $i$ with $y\in U_i$ and an open neighbourhood
of $y$ whose closure stays in $U_i$ and misses both $X$ and the
other points of $E$. Remove this closure from all current members,
then add the open neighbourhood to the $i$th member. This retains
disjointness and covers $y$ without losing any centre or previously
added point.

Finally unite the three sets with each index $i$. This is an open
shrinking covering $Y$ with multiplicity at most three, as required.
$\blacksquare$
