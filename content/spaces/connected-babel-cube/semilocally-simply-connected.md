---
value: false
status: lean
lean: TopologyByExample.ConnectedBabelCube.not_semiSimple
---
For $n \ge 1$ let $L_n = P \times N_n$, the product of the [pseudocircle](../pseudocircle/index.md)
$P$ with the indiscrete space $N_n$ on $n$ points. It is connected, as a product of connected
spaces, with $4n$ points, so the spaces $L_n$ are pairwise non-homeomorphic and each is homeomorphic to its own factor of $\mathcal{C}$.
Each $L_n$ is path connected, as is every factor (see the
[path-connectedness page](path-connected.md)), and not simply connected: the maps $y \mapsto (y, c)$ for a fixed $c \in N_n$ and
$(y, c') \mapsto y$ show that $P$ is a retract of $L_n$, and the argument of the
[simple-connectedness page](simply-connected.md) applies. In a path connected space that is not
simply connected, some point carries a loop that is not nullhomotopic.

Choose $x \in \mathcal{C}$ so that, for each factor $X$ that is not simply connected, $x_X$ is a
point of $X$ carrying a loop $\ell_X$ in $X$ that is not nullhomotopic. Let $W$ be any
neighbourhood of $x$. It contains a basic open set that restricts only a finite set $E$ of
coordinates, so some $L_n$ is homeomorphic to a factor $X \notin E$. Let $\ell$ be the loop in
$\mathcal{C}$ at $x$ whose $X$-coordinate is $\ell_X$ and whose other coordinates are constant. It
lies in the basic open set, so in $W$. If it were nullhomotopic in $\mathcal{C}$ relative to its
base point, composing the homotopy with the projection onto $X$ would make $\ell_X$
nullhomotopic in $X$. So no neighbourhood of $x$ has all its loops at $x$ nullhomotopic in
$\mathcal{C}$. $\blacksquare$
