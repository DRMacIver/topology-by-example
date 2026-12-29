---
name: Separating a finite family of squares at equal parameters
kind: general
concerns:
  properties: [metrizable]
status: lean
lean: TopologyByExample.FixedPointIndex.Tracks.separate
---
## Statement

Let $D=[0,1]^2$, let $C\subseteq D$ be closed and let $X$ be a
metric space. For each index $i$ in a finite set, let
$e_i:\mathbb R^3\to X$ be an open embedding and
$F_i:D\to\mathbb R^3$ a continuous map. Suppose the points
$e_i(F_i(p))$ are pairwise distinct for each $p\in C$.

There are continuous maps $G_i:D\to\mathbb R^3$ agreeing with $F_i$
on $C$ such that the points $e_i(G_i(p))$ are pairwise distinct for
every $p\in D$.

## Proof

Every continuous $d:D\to\mathbb R^3$ admits arbitrarily close uniform
approximations avoiding zero. Embed $D$ into the boundary of
$[-1,1]^3$ by $(s,t)\mapsto(s,t,1)$. Projecting the first two
coordinates onto $[0,1]$ gives a retraction. Extend $d$ along the
retraction, then to all of $\mathbb R^3$ by Tietze's theorem.
Approximate this extension uniformly on the cube boundary by a smooth
map. The smooth map takes the boundary to a set of measure zero,
since it is locally Lipschitz. Choose a vector arbitrarily close
to zero in the complement of this image. Subtract the vector and
restrict back to $D$.

Now let $F:D\to\mathbb R^3$ be one square and let $H:D\to X$ be
a continuous map with $e(F(p))\ne H(p)$ on $C$, where $e$ is the
chart for $F$. Choose an open set $U$ containing $C$ on whose
closure the inequality still holds. It persists on $\overline U$
under all sufficiently small uniform changes of $F$, by compactness.
Choose a continuous $\lambda:D\to[0,1]$ zero on $C$ and one off $U$.

Let $K$ be the closed unit neighbourhood of $F(D)$. It is compact,
so the inverse coordinates on $e(K)$ extend by Tietze's theorem
to a continuous $w:X\to\mathbb R^3$. Put $d=F-wH$. For a
nonvanishing approximation $b$ to $d$, put
$$
 F'=F+\lambda(b-d).
$$
Choose the error below one and small enough to preserve the
inequality on $\overline U$. Then $F'(D)\subseteq K$. Off $U$ we
have $F'=b+wH$, so $e(F'(p))=H(p)$ would give $b(p)=0$ upon
applying $w$. This proves avoidance everywhere, with $F'=F$ on $C$.

Insert the squares one at a time. Perturb each new square to avoid
the previous ones successively, taking $H=e_jG_j$ for the earlier
indices. After each step compactness of $D$ permits all later
perturbations to be chosen small enough to preserve the inequalities
already obtained. $\blacksquare$
