---
value: false
status: lean
lean: TopologyByExample.SplitOrdinal.not_compactOpenHomeoGroup
---
Let $L$ consist of $p_0$ and its row $(0,\omega_1,r)$. This set is
compact since every neighbourhood of $p_0$ contains all but finitely
many leaves in the row. Choose disjoint open sets $W$ and $W'$ around
$L$ and $p_1$, using [Hausdorffness](h-closed.md).

In every neighbourhood of either pole there are leaves outside any
given compact set. Otherwise the compact set, being closed, would
contain a [tail of the countable ordinals](urysohn.md). Its trace
on the [closed copy of $\omega_1$](van-douwen-d-space.md) would be
compact and together with a compact initial segment would cover
the noncompact $\omega_1$.

Take a basic compact-open neighbourhood of the identity specified by
finitely many conditions $f(K_j)\subseteq U_j$, with $K_j$ compact,
$U_j$ open and $K_j\subseteq U_j$. Choose a leaf $a$ of $L$ close
enough to $p_0$ to miss every $K_j$ omitting $p_0$. Choose a leaf
$b$ in every $U_j$ with $p_0\in K_j$, outside $L$ and all the
$K_j$. Choose a third leaf $c$ in $W'$ outside all the $K_j$ and
distinct from $b$. The cycle $a\mapsto b\mapsto c\mapsto a$, fixing
all other points, is a homeomorphism in the given neighbourhood.
Its inverse sends $a\in L$ outside $W$, so inversion is discontinuous. $\blacksquare$
