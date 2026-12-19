---
value: true
status: lean
lean: instance
---
The space is [locally connected](../../theorems/regular-strongly-locally-homogeneous-open-components-implies-locally-connected.md)
by [metrizability](metrizable.md), [connectedness](connected.md) and
[strong local homogeneity](strongly-locally-homogeneous.md).
Every [basic square](second-countable.md) has compact frontier in $S$,
since its entire boundary lies in the rational grid.

We show that $(h,x)\mapsto h^{-1}(x)$ is continuous. For an open
neighbourhood $W$ of $h^{-1}(x)$ take a basic square $V$ about that
point in $W$. Inside $h[V]$ choose a closed neighbourhood $N$ of $x$
containing a connected open neighbourhood $C$ of $x$. Impose the
compact-open conditions
$$
k[\partial V]\cap N=\varnothing,\qquad k(h^{-1}(x))\in C.
$$
Both hold for $k=h$. Then $k^{-1}[C]$ is connected, meets $V$ and
misses its frontier, so it lies in $V$. Thus $k^{-1}(z)\in W$ for
every $z\in C$.

Joint continuity implies continuity of $h\mapsto h^{-1}$ in the
compact-open topology by the tube lemma applied on each compact test
set. Substituting $h^{-1}$ for $h$ gives joint continuity of ordinary
evaluation. Applying this twice gives continuity of $(f,g,x)\mapsto
g(f(x))$, so the same tube lemma gives continuity of composition.
$\blacksquare$
