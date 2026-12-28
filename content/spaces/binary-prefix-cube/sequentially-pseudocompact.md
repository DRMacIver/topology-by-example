---
value: true
status: lean
lean: TopologyByExample.PrefixCube.sequentiallyPseudocompact
---
First observe that each nonempty open subset of $X$ contains a
nonempty cylinder on a finite level. Indeed, a basic neighbourhood
at level $\infty$ allows all sufficiently large levels and specifies
only finitely many entries. For all sufficiently large $n$, the
distinct strings $a$ in those entries $(b,a)$ have distinct
length-$n$ prefixes. Thus we may prescribe those entries freely in
$R_n$ and use the default values elsewhere.

Given nonempty open sets $U_k$, choose inside each one a nonempty
cylinder on a finite level $n_k$ and a point $(n_k,x_k)$ in that
cylinder. Let $C$ be the countable set of all blocks mentioned in
the cylinder restrictions. Pass to a subsequence along which $x_k$
converges on every block in $C$. To see that this is possible,
record the default bits $b(n_k)$ for $b\in C$ and also the entries
in these blocks which are exceptional for at least one term of the
sequence. This gives only countably many binary sequences. Thin
diagonally so that each is eventually constant. All unrecorded
entries in the blocks in $C$ follow the corresponding default bits.

Thin further so that the levels are constant or tend to infinity.
At a constant level, replace the blocks outside $C$ by their
default values. The resulting points remain in the chosen cylinders
and converge in the closed subspace $X$.

If the levels tend to infinity, take the point at level $\infty$
with the limiting entries on $C$ and zeros elsewhere. Fix a basic
neighbourhood of this point. All sufficiently late terms meet its
level restriction and agree with its prescribed entries on $C$.
In the remaining blocks we may now prescribe the finitely many
required zeros, using default values elsewhere, since the relevant
strings eventually have distinct prefixes. This leaves the chosen
cylinders' restrictions intact. Thus every neighbourhood of the
point meets all sufficiently late open sets on the subsequence.
$\blacksquare$
