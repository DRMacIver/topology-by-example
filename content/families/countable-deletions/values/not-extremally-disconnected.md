---
property: extremally-disconnected
value: false
when: [hausdorff, frechet, large-region]
status: lean
lean: TopologyByExample.CountableDeletion.not_extremallyDisconnected
---
Let $W$ be a nonempty open subspace of $X$ all of whose nonempty
open subsets are uncountable. Suppose $X'$ is extremally disconnected.

*Extremal disconnection on $W$.* If $U$ is open in $W$ and $x$ belongs
to its closure in $W$, each neighbourhood of $x$ in $X$ meets $U$ in
uncountably many points. Thus $x$ belongs to the closure of $U$ in $X'$.
Any two disjoint open subsets of $W$ are open in $X'$, so their closures
in $X'$ are disjoint. Their closures in $W$ must then be disjoint too.
Applying this to $U$ and $W\setminus\overline U$, with closure in $W$,
shows that $\overline U$ is open in $W$.

*The obstruction.* The extremally disconnected Hausdorff space $W$ would
be [sequentially discrete](../../../theorems/extremally-disconnected-t2-implies-sequentially-discrete.md).
As a subspace of a Fréchet–Urysohn space it is sequential, so it would be
[discrete](../../../theorems/sequential-sequentially-discrete-implies-discrete.md).
This contradicts the absence of countable nonempty open sets in $W$. $\blacksquare$
