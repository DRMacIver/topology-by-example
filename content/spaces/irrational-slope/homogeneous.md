---
value: true
status: lean
lean: TopologyByExample.IrrationalSlope.homogeneous
---
Fix $a,b\in X$. We build a bijection $f$ carrying $a$ to $b$, matching
axis points with axis points and points off the axis with points off it
except possibly for this first pair.

Write $D$ for the countable set of all projections. Distinct points have
disjoint sets of projections. Moreover, given two nonempty open intervals,
there is a point off the axis with a projection in each, even if finitely
many points are forbidden. Indeed, shrink the intervals to disjoint
subintervals missing all the forbidden projections, with the left one
containing $u$ and the right one $v$. The real point
$((u+v)/2,\theta(v-u)/2)$ has projections $u,v$. A sufficiently close
rational point still has positive height and projections in the prescribed
intervals.

At every finite stage we have a partial bijection and two equally long
finite lists of open sets on the real line, one list for each side.
Each set has boundary disjoint from $D$, so the pattern of membership in
the list is locally constant at each projection. We require two conditions.

* The same patterns occur on $D$ on both sides.
* For each matched pair, the sets of patterns on its projections agree,
  ignoring multiplicities.

Start with the pair $(a,b)$ and empty lists. To match a new point on
either side, find intervals on the other side realizing the patterns
of its projections. For an axis point choose an unused rational in the
corresponding interval. For a point off the axis use the two-interval
observation above. This preserves both conditions.

We can also append sets to the lists for any matched pair $(p,q)$ and
any $\varepsilon>0$. On the first side take a union $U$ of small open
intervals around the projections of $p$. Choose each within distance
$\varepsilon$ of its centre, with endpoints outside $D$, and with the
old pattern constant throughout. Avoid the projections of all other
matched points. Also leave outside $U$ a representative in $D$ of each
old pattern. This is possible by reserving a fresh rational for each
pattern before choosing the intervals. Do the same on the second side
around the projections of $q$, obtaining $V$. All old patterns now occur
with a negative answer to the new membership test on each side. Those
with a positive answer are precisely the patterns at the projections
of the matched pair. Thus both conditions persist.

Since $X$ is countable, we can arrange to match every point on both sides
and to append such sets for every matched pair with arbitrarily small
$\varepsilon$. The resulting bijection is continuous at $p$. Indeed, take
$U,V$ as above for $(p,f(p))$. In a sufficiently small basic neighbourhood
of $p$, all points other than $p$ are axis points with coordinates in
$U$, and we may exclude $a$ if $a\ne p$. Each such point has image on the
axis with coordinate in $V$ by the matching condition, hence its image
lies in $N_\varepsilon(f(p))$. Interchanging the sides proves continuity
of the inverse. $\blacksquare$
