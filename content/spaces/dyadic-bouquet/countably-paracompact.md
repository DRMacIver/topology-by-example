---
value: false
status: lean
lean: TopologyByExample.DyadicBouquet.not_countablyParacompact
---
Choose $b\in\overline B\setminus B$, possible since the
[tree is connected](../../families/dyadic-trees/values/has-dispersion-point.md)
and $B$ is nonempty, open and proper. Write $b_i$ for its copy in
$D_i$. The complements of the tails $\{b_i:i\ge n\}$ form a countable
open cover. Indeed each trace is open by [closedness of singletons](t1.md),
and every cover member contains all $B_i$.

Every member of a refinement contains only finitely many $b_i$.
Yet any open neighbourhood of $p$ contains almost all $B_i$ and
therefore meets every open set containing $b_i$ for those indices.
It must meet infinitely many members of any open refinement covering
the bouquet. $\blacksquare$
