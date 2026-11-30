---
value: false
status: lean
lean: TopologyByExample.Telophase.not_semiregularSpace
---
The endpoints $1$ and $1^*$ have the same punctured neighbourhoods: for a set $S$, each of
$S \cup \{1\}$ and $S \cup \{1^*\}$ is a neighbourhood of its endpoint exactly when $S$ contains an
interval $(a, 1)$ with $a < 1$. And $1$ is not isolated. So, by the theorem on
[points with the same punctured neighbourhoods](../../theorems/twin-points.md), the closure of every
neighbourhood of $1$ is a neighbourhood of $1^*$. The open set $X \setminus \{1^*\}$, open since
[$X$ is T₁](t1.md), contains $1$ but not $1^*$, so $X$ is not semiregular by
[the theorem on such pairs of points](../../theorems/closure-neighbourhood-regular-open.md).
$\blacksquare$
