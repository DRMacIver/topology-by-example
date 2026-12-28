---
value: true
status: lean
lean: TopologyByExample.FinitePrefixBounds.sigmaLocallyCountable
---
Group the cylinders $B(y,n)$ by depth and the isolated singletons
by height. The singletons of height $m$ form a locally finite family,
since every branch has a neighbourhood of depth $m+1$.

Fix a depth $n$. At an isolated point $(b,m)$ only cylinders with
$y_i\le b_i$ for $i<n$ can meet its singleton. At a branch $x$
consider the neighbourhood $B(x,n+1)$. If $B(y,n)$ meets it at a
branch, then $y_i=x_i$ for $i<n$. If the intersection contains
a point $(b,m)$, then
$$
y_i\le b_i\le x_{i+1}\qquad(i<n).
$$
In either case each of the first $n$ coordinates of $y$ is bounded
by a countable ordinal. There are only countably many possible
prefixes of this length and each determines one cylinder.
$\blacksquare$
