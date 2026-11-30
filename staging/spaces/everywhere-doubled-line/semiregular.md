---
value: false
status: lean
lean: TopologyByExample.EverywhereDoubledLine.not_semiregularSpace
---
The points $(0, 0)$ and $(0, 1)$ have the same punctured neighbourhoods: for a set $S$, each of
$S \cup \{(0, 0)\}$ and $S \cup \{(0, 1)\}$ is a neighbourhood of its point exactly when $S$ contains
the points $(t, 0)$ with $0 < |t| < \varepsilon$ for some $\varepsilon > 0$. And $(0, 0)$ is not
isolated. So, by the theorem on [points with the same punctured neighbourhoods](../../theorems/twin-points.md),
the closure of every neighbourhood of $(0, 0)$ is a neighbourhood of $(0, 1)$. The set
$X \setminus \{(0, 1)\}$ is open, since [$X$ is T₁](t1.md), and contains $(0, 0)$ but not $(0, 1)$, so
$X$ is not semiregular by [the theorem on such pairs of points](../../theorems/closure-neighbourhood-regular-open.md).
$\blacksquare$
