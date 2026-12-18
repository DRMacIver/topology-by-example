---
value: false
status: lean
lean: TopologyByExample.ConnectedBabelCube.not_semiSimple
---
For $n \ge 1$ let $L_n$ be the chain $1 < \dots < n$ whose open sets are the upper sets
$\{j, \dots, n\}$ and $\emptyset$, and let $P_n = P \times L_n$, the product of the
[pseudocircle](../pseudocircle/index.md) $P$ with $L_n$. The chain is connected, since every
nonempty open set contains $n$, and T₀; so $P_n$ is a connected T₀ space, as a product of
connected T₀ spaces, with $4n$ points. The spaces $P_n$ are therefore pairwise non-homeomorphic,
and each is homeomorphic to its own factor of $\mathcal{C}$. Each $P_n$ is path connected, since
[finite spaces are Alexandrov](../../theorems/finite-implies-alexandrov.md),
[Alexandrov spaces are locally path connected](../../theorems/alexandrov-implies-locally-path-connected.md)
and [connected locally path connected spaces are path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md).

*$P_n$ is not simply connected.* The maps $s : P \to P_n$, $s(z) = (z, 1)$, and
$r : P_n \to P$, $r(z, c) = z$, are continuous with $r \circ s = \mathrm{id}_P$. Let $p$ and $q$
be paths in $P$ with the same endpoints. If $P_n$ were simply connected, the paths $s \circ p$ and
$s \circ q$ would be homotopic relative to their endpoints, and composing such a homotopy with $r$
would give a homotopy relative to the endpoints from $p$ to $q$. The pseudocircle is path
connected, by the same three theorems, so it would be simply connected, which
[it is not](../pseudocircle/simply-connected.md). In a path connected space that is not simply
connected, some point carries a loop that is not nullhomotopic.

*No neighbourhood of a suitable point has only trivial loops.* Choose $x \in \mathcal{C}$ so that,
for each factor $X$ that is not simply connected, $x_X$ is a point of $X$ carrying a loop
$\ell_X$ in $X$ that is not nullhomotopic. Let $W$ be any neighbourhood of $x$. It contains a
basic open set that restricts only a finite set $E$ of coordinates, so some $P_n$ is homeomorphic
to a factor $X \notin E$. Let $\ell$ be the loop in $\mathcal{C}$ at $x$ whose $X$-coordinate is
$\ell_X$ and whose other coordinates are constant. It lies in the basic open set, so in $W$. If it
were nullhomotopic in $\mathcal{C}$ relative to its base point, composing the homotopy with the
projection onto $X$ would make $\ell_X$ nullhomotopic in $X$. So no neighbourhood of $x$ has all
its loops at $x$ nullhomotopic in $\mathcal{C}$. $\blacksquare$
