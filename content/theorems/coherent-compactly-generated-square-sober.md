---
name: Sobriety from compact tests on the square
kind: general
concerns:
  properties: [coherent, well-filtered, t0, k2-space, sober]
  operators: [product]
status: lean
lean: TopologyByExample.soberSpace_of_compactlyGenerated_sq
---
## Statement

Let $X$ be a [coherent](../properties/coherent.md)
[well-filtered](../properties/well-filtered.md) [$T_0$](../properties/t0.md)
space. If $X^2$ is [compactly generated](../properties/k2-space.md)
by maps from compact Hausdorff spaces, then $X$ is
[sober](../properties/sober.md).

## Proof

Fix a closed set $C$ and let $R_C$ be the
[relation of having a common upper bound in $C$](coherent-directed-ultrafilter-limits.md).
Let $(f,g):Y\to X^2$ be continuous with $Y$ compact Hausdorff. Suppose
$p$ is in the closure of the inverse image of $R_C$. For each compact
neighbourhood $B$ of $p$ form
$$K_B=\uparrow f[B]\cap\uparrow g[B].$$
These are compact saturated sets by coherence. Each meets $C$ since $B$
meets the inverse image. They form a nonempty filtered family since
compact neighbourhoods form a local base at $p$. Well-filteredness
gives $z\in C$ belonging to every $K_B$.

If $f(p)\not\le z$, the complement of $\overline{\{z\}}$ pulls back
under $f$ to a neighbourhood of $p$. Taking $B$ inside it contradicts
$z\in\uparrow f[B]$. Likewise $g(p)\le z$. Thus the inverse image of
$R_C$ is closed. The hypothesis on the square gives closedness of $R_C$.

Now let $C$ be nonempty, irreducible and closed. Each open rectangle
about a pair of its points meets the diagonal of $C$, so the pair
belongs to $R_C$. Thus $C$ is directed. The family of principal upper
sets of its points is filtered and each meets $C$. Well-filteredness
gives an upper bound in $C$. Its closure is $C$, and $T_0$ gives
uniqueness. $\blacksquare$
