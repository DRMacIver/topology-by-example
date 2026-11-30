---
value: true
status: lean
lean: instance
---
We show that every basic neighbourhood $U_\varepsilon(p)$ is path connected; they form
neighbourhood bases, so the space is locally path connected. As subsets of the plane, the sets
$U_\varepsilon(p)$ are star-shaped about $p$:

- $U_\varepsilon(L)$ is $L = (0, 0)$ together with the points of $S$ with $x < \tfrac12$ and
  $y < \varepsilon$, and with any such point $q$ it contains the points $tq$, $0 < t \le 1$;
- $U_\varepsilon(R)$ is $R = (1, 0)$ together with the points of $S$ with $x > \tfrac12$ and
  $y < \varepsilon$, and with any such point $q$ it contains the points $(1 - t)R + tq$,
  $0 < t \le 1$;
- for $p \in S$, $U_\varepsilon(p)$ is the intersection of $S$ with an open square around $p$,
  which is convex.

So each $U_\varepsilon(p)$ is path connected in the Euclidean topology, and the identity map from
the Euclidean topology on $X$ to the space $X$ is continuous (see the definition), so it maps
these paths to paths in $U_\varepsilon(p)$. $\blacksquare$
