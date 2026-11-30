---
value: true
status: lean
lean: TopologyByExample.DeletedTychonoffPlank.pseudocompactSpace
---
Let $f : D \to \mathbb{R}$ be continuous. By the result that
[continuous maps on $D$ are constant along the rows beyond some countable ordinal](results/eventually-constant-rows.md),
there is a countable ordinal $c$ with $f(x, k) = f(c, k)$ for every point $(x, k)$ of $D$ with
$x \ge c$.

The set $K = [0, c] \times [0, \omega]$ lies in $D$ and is compact: $[0, c]$ is
[compact](../omega-one/results/closed-initial-segments-compact.md), $[0, \omega]$ is compact, and a
product of two compact spaces is compact. Every value of $f$ is a value on $K$: a point $(x, k)$
with $x < c$ lies in $K$, and a point $(x, k)$ with $x \ge c$ has $f(x, k) = f(c, k)$, where
$(c, k) \in K$. So $f(D) = f(K)$, a compact subset of $\mathbb{R}$, which is bounded.
$\blacksquare$
