---
value: true
status: lean
lean: TopologyByExample.Alpha.Matrix.two_yes
lean_proof: TopologyByExample.Alpha.Matrix.two_yes required_pos_ch
---
Let $S_i$ be infinite. Within each row choose a set outside the
ultrafilter meeting every infinite trace of an $S_i$ in infinitely
many points. Indeed, list each infinite trace infinitely often and
choose two fresh points on each visit. The two resulting disjoint sets
cannot both belong to the ultrafilter. Where there are no infinite
traces choose the empty set.

Take the union of the chosen sets. For every $S_i$ having finite trace
on each row, add the points of $S_i$ on rows with index at least $i$.
This adds only finitely many points to each row and captures all but
finitely many points of each such $S_i$. The resulting set lies in the
ideal and meets every $S_i$ infinitely often.

Under the continuum hypothesis, the
[matrix separation theorem](../../families/alpha-matrices/results/separation.md)
gives a convergent amalgamation of the required kind. $\blacksquare$
