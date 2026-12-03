---
name: A nondegenerate continuum embedded in the line is an arc
kind: general
status: lean
lean: TopologyByExample.exists_homeomorph_unitInterval_of_injective_real
---
## Statement

If a compact connected space $X$ with at least two points admits a continuous
injection $f : X \to \mathbb{R}$, then $X$ is homeomorphic to $I = [0, 1]$.

## Proof

Because $X$ is nonempty, compact, and connected, its continuous image $f(X)$ is
a nonempty compact connected subset of $\mathbb{R}$, hence a closed bounded
interval $[a, b]$ with $a \le b$. Because $X$ has at least two points and $f$
is injective, $f(X)$ has at least two points, so $a < b$. The corestriction
$f : X \to [a, b]$ is a continuous bijection from a compact space onto a
Hausdorff space, hence a homeomorphism. Composing with the affine homeomorphism
$t \mapsto (t - a)/(b - a)$ from $[a, b]$ to $I$ gives a homeomorphism from $X$
to $I$. $\blacksquare$
