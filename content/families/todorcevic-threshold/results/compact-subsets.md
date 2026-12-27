---
name: 'Compact subsets are countable'
order: 16
status: lean
lean: TopologyByExample.TodorcevicPairs.Threshold.countable_of_isCompact
---
## Statement

For each $n\geq0$ every compact subset of $X_n$ is countable.

## Proof

Let $K\subseteq X_n$ be compact. The map $(i,\alpha)\mapsto f_\alpha$ is continuous into $\mathbb N^{\mathbb N}$ with its product topology, since all its coordinates are continuous. Write $P$ for the compact image of $K$.

*Bounding the ranks.* Each coordinate of $P$ takes only finitely many values, by compactness and discreteness of $\mathbb N$. Choose $g(k)\in\mathbb N$ bounding the $k$th coordinates, taking $0$ for the empty image. By [unboundedness of the scale](../../../theorems/bounding-scales.md) there is an $\alpha<\Gamma$ for which $f_\alpha(k)>g(k)$ infinitely often. No $f_\beta$ with $\beta\geq\alpha$ belongs to $P$, since for $\beta>\alpha$ we have $f_\beta(k)>f_\alpha(k)$ eventually. Thus
$$
 |P|\leq|\alpha|<\mathfrak b\leq\mathfrak c,
$$
using the [upper bound for the bounding number](../../../theorems/bounding-number-bounds.md).

*Counting the image.* If $P$ were uncountable, some two disjoint basic cylinders given by finite initial segments would each meet $P$ in uncountably many points. Indeed the countably many cylinders with countable intersection together meet $P$ in only countably many points. Choose two remaining points and separate them by sufficiently long initial segments.

Repeat inside each chosen cylinder, extending the initial segments strictly at every step. Along any infinite binary branch the intersections of $P$ with the selected cylinders are nested nonempty compact sets, so have a common point. Distinct branches give distinct points. This would give $|P|\geq\mathfrak c$, a contradiction. Hence $P$ is countable. Since the scale functions distinguish ranks, each fibre has at most $n+1$ points. Thus $K$ is countable. $\blacksquare$
