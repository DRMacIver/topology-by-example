---
value: true
status: lean
lean: TopologyByExample.CompactTests.reals_k2h
---
Every compact subset $C$ has closed real trace. Indeed, suppose real
points of $C$ converge to $x$ in the line. The range together with
$x$ is countable and closed in the line, hence closed in the extended
space. Its intersection with $C$ is compact, so it is closed in the
line and contains $x$.

Let $f,g$ be continuous maps from a compact Hausdorff space and suppose
$f(z)\ne g(z)$. Interchange the maps if necessary so $f(z)$ is real.
Take a compact neighbourhood $B$ of $z$ on which $g$ avoids $f(z)$.
The real trace of $g(B)$ is closed, so some real open interval about
$f(z)$ misses $g(B)$. Its preimage under $f$, intersected with $B$,
is a neighbourhood on which the maps differ. $\blacksquare$
