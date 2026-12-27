---
value: false
status: lean
lean: TopologyByExample.NonUrysohn.not_compactOpenHomeoGroup
---
For the [compact-open topology](../../properties/compact-open-homeo-group.md), inversion
fails to be continuous at the identity. Write $[K,U]$ for the homeomorphisms sending
$K$ into $U$. Let $L=\{a\}\cup\{x_{n,0}:n\in\mathbb N\}$, which is compact since
$x_{n,0}\to a$. Then $[L,A_0]$ is a neighbourhood of the identity.

Take any finite family of compact sets $K_i$ and open supersets $U_i$.
Each $K_i$ contains only finitely many of the points $c_n$, since these points form
a closed discrete set. For each $i$ with $a\notin K_i$, the term $x_{n,0}$ is
eventually outside $K_i$ by closedness. If $a\in K_i$, then $U_i$ contains
every $x_{n,m}$ for all sufficiently large $n$.

Choose $n$ large enough for these conditions and with $c_n$ outside every $K_i$.
Both sequences in that column converge to $c_n$, so we can choose $m>0$ with
$x_{n,m},y_{n,m}$ outside every $K_i$. Cycle the three isolated points
$$
x_{n,0}\longmapsto x_{n,m}\longmapsto y_{n,m}\longmapsto x_{n,0}
$$
and fix all other points. The resulting map is a homeomorphism since the three
singletons are clopen. It lies in every $[K_i,U_i]$, but its inverse takes
$x_{n,0}$ outside $A_0$. $\blacksquare$
