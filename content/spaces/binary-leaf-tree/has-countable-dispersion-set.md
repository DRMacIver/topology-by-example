---
value: true
status: lean
lean: instance
---
Let $D$ consist of the points of rational height below one. Each such
height admits only finitely many bits and hence finitely many points,
so $D$ is countable.

The height function is continuous, since every point with height in
an open interval has a box with that height interval. If a connected
subset of the complement of $D$ met two different heights, it would
meet a rational height strictly between them. Thus the height is
constant on each nonempty connected subset of the complement.

At a fixed height $t$, any two distinct points differ in some bit $n$
with $r_n<t$. The two values of this bit separate the points by
complementary relatively open sets, since a box with lower bound
$r_n$ fixes the bit. Hence each connected subset has at most one
point. $\blacksquare$
