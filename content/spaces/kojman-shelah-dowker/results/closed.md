---
name: Closedness in Rudin’s space
status: lean
lean: TopologyByExample.KojmanShelah.Scale.isClosed_carrier
references:
- {source: kojman-shelah-dowker, locator: "§3, Claims 8–16 and Theorem 3"}
---
## Statement

For every normalized scale the resulting subspace $X$ is closed in
[Rudin’s Dowker space](../../rudin-dowker-space/index.md).

## Proof

First consider the larger set $Y$ obtained by allowing the coordinates
off $S$ to vary. Suppose $t\in\overline Y\setminus Y$. For $y\in Y$ with
$y\le t$ pointwise we claim that $y(k)<t(k)$ eventually on $S$. Indeed,
they differ infinitely often on $S$. Take a box ending at $t$ with lower
bound $y(k)$ where $y(k)<t(k)$ and zero elsewhere. Any $z\in Y$ in the box
exceeds $y$ infinitely often on $S$, so its rank is strictly greater.
Hence $y(k)<z(k)\le t(k)$ eventually on $S$.

There is a single cutoff $N$ such that every box ending at $t$ contains
a point of $Y$ strictly below $t$ on $S$ beyond $N$. Otherwise intersect
one contrary box for each cutoff. This is a neighbourhood since $R$ is a
[P-space](../../rudin-dowker-space/p-space.md), and any member of $Y$
in the intersection contradicts the preceding paragraph.

Let $\kappa$ be the least cofinality occurring infinitely often among
the $t(k)$ for $k\in S$. There are only finitely many possibilities by
the definition of $R$. Enlarge $N$ so that $\operatorname{cf}t(k)\ge\kappa$
and $\aleph_k>\kappa$ on the selected tail. At the coordinates of
cofinality $\kappa$ choose increasing cofinal sequences of length $\kappa$.
Recursively take $y_i\in Y$ below $t$ pointwise for $i<\kappa$, strictly
below $t$ on this tail, there exceeding every earlier $y_j$ and, where
applicable, the $i$th cofinal-sequence term. At each such coordinate the
supremum of the lower requirements is still below $t(k)$, so the common
cutoff property allows these choices.

On this tail put $z(k)=\sup_{i<\kappa}y_i(k)$, taking $t(k)$ elsewhere.
The new values have cofinality $\kappa$ by strict increase and regularity,
so they lie below $\omega_k$ and $z\in R$. The ranks increase strictly
to a limit $\delta<\lambda$. The tail supremum, extended by zero on the
other selected coordinates, is a least upper bound of all scale functions
of rank below $\delta$. It bounds them since the ranks are cofinal there.
For any other upper bound, uncountable regularity of $\kappa$ gives a
cofinal set of $i$ with a common cutoff beyond which it exceeds $y_i$.
It is therefore eventually at least the supremum. By
[normalization](../../../theorems/kojman-shelah-scale.md), $z$ has rank
$\delta$. Yet $z$ agrees with $t$ on infinitely many selected coordinates,
contradicting the first paragraph. Thus $Y$ is closed. Fixing the remaining
coordinates at $\omega_1$ is a closed condition, since coordinate projections
are continuous into the ordinal intervals with their order topologies. $\blacksquare$
