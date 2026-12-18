---
value: true
status: lean
lean: instance
---
Let $K$ be compact. Adjoin both limits to obtain a compact set $D$.
Only finitely many branches have infinitely many initial segments in $D$.

To see this, fix a branch $b$. For some $k$, every word in $D$ of length
at least $k$ agreeing with $b$ for its first $k$ bits is an initial
segment of $b$. Otherwise choose a counterexample $w_k$ for each $k$.
The lengths are unbounded, yet each branch contains only finitely many
of these words. Indeed, $b$ contains none and any other branch differs
from $b$ at some fixed position. Thus the chosen words form an infinite
closed discrete subset of $D$, a contradiction.

The cylinders determined by these initial segments of length $k$ cover
Cantor space. Take a finite subcover. In each selected cylinder only
the branch used to define it can have infinitely many initial segments
in $D$. This proves the finiteness assertion.

Put $p_0$ and all words of $D$ on the finitely many such
eventually zero branches on one side, and put the rest of $D$ on the
other. These sides are relatively open. Indeed, each branch assigned
to $p_0$ eventually avoids the second side, and each branch assigned
to $p_1$ eventually avoids the first, since distinct branches
share only finitely many initial segments.

Thus $D$ is Hausdorff, since every word is also a clopen singleton.
Its complement consists of isolated points, so $D$ is closed. Hence
$K$ is Hausdorff and closed in $D$, and therefore closed in the whole
space. The [compact subspace criterion](../../properties/kc-square.md)
gives the result. $\blacksquare$
