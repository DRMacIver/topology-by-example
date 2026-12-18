---
value: true
status: lean
lean: TopologyByExample.TorontoRows.toronto
---
Let $Y\subseteq X$ have [cardinality $\aleph_\omega$](results/cardinality.md).
For each $k$ some row $D_m$ satisfies $|Y\cap D_m|>\aleph_k$,
since otherwise $|Y|\leq\aleph_0\cdot\aleph_k=\aleph_k$.
Necessarily $m>k$. Hence we can choose strictly increasing indices
$j(n)$ with $|Y\cap D_{j(n)}|\geq\aleph_n$.

Inject each $D_n$ into $Y\cap D_{j(n)}$. Apply the Schröder–Bernstein
construction to this injection and the inclusion $Y\hookrightarrow X$.
It gives a bijection $b:X\to Y$ sending each point either to its
chosen image or to itself. Thus $b(D_n)$ meets at most two rows.
Each row also receives points from at most two rows since $j$ is
injective.

Consequently $b$ and its inverse both send row-finite sets to
row-finite sets. The proper closed sets in $Y$ are exactly its
row-finite subsets, so $b$ is a homeomorphism. $\blacksquare$
