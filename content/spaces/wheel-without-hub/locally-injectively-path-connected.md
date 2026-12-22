---
value: true
status: lean
lean: instance
---
At an interior point $r_0 u$ ($0 < r_0 < 1$), the open radial intervals
$\{ru : a < r < b\}$ containing it form a neighbourhood base, and each such
interval is homeomorphic to $(a, b)$ and therefore injectively path connected.

At a rim point $v$ ($|v| = 1$), call a set of the form
$$C(A, a) = \{ru : u \in A,\ a < r \le 1\},$$
where $A$ is a connected open arc on the rim containing $v$ and $0 < a < 1$,
a *collar* around $v$. Every collar $C(A, a)$ is Euclidean open in $X$ and
hence open in the wheel topology. Because open radial intervals contain no
rim point, the neighbourhoods of $v$ in $X$ are the same as in the Euclidean
subspace topology. Using $|ru - v| \le (1 - r) + |u - v|$, choosing $A$
small enough around $v$ and $1 - a$ small enough places $C(A, a)$ inside any
given Euclidean ball around $v$, so the collars form a neighbourhood base at
$v$.

Every collar $C(A, a)$ is injectively path connected. Two distinct points of $C(A, a)$ on
the same radius are joined by the straight radial segment between them,
which stays inside $C(A, a)$. Otherwise, join each point radially outward to
its rim point in $A$ (omitting a radial piece if the point already lies on
the rim) and connect those two rim points by the injective subarc of $A$.
The resulting path stays inside $C(A, a)$ and is a continuous injection from
the compact interval $I$ into the Hausdorff space $X$, hence an arc.
$\blacksquare$
