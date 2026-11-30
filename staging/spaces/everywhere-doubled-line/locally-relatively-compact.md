---
value: false
status: lean
lean: TopologyByExample.EverywhereDoubledLine.not_locallyRelativelyCompactSpace
---
We show that no open set $U$ containing $(0, 0)$ has compact closure. Such a set contains the points
$(t, 0)$ with $0 < t < u$, for some $u > 0$. For $0 < t < u$, the point $(t, 1)$ lies in
$\overline{U}$: a neighbourhood of it contains the points $(s, 0)$ with $0 < |s - t| < \delta$ for
some $\delta > 0$, among them points with $0 < s < u$, which lie in $U$.

So $\overline{U} \cap B$ is infinite, where $B$ is the upper line. Since
[$B$ is closed and discrete](closed-discrete-continuum.md), if $\overline{U}$ were compact then
$\overline{U} \cap B$ would be a compact discrete space, hence finite. So $\overline{U}$ is not
compact. $\blacksquare$
