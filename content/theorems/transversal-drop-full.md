---
name: 'Failure of the full transversal dichotomy with six local conditions fixed'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy]
  spaces: [tagged-level-space]
status: lean
lean: TopologyByExample.Alpha.Transversal.Profile.Possible.drop_full
---
## Statement

Suppose [$\alpha_2$ fails](../properties/alpha-2.md) at a point
$x$ of a space $X$. There is a point $y$ of a space $Y$ at which
the [full transversal dichotomy fails](../properties/full-transversal-dichotomy.md)
and which agrees with $x$ on
[$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
$\alpha_2$, [$\alpha_3$](../properties/alpha-3.md),
[$\alpha_4$](../properties/alpha-4.md) and the
[partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

The [implications between the five local conditions](alpha-profile-point.md)
show that $\alpha_1$ and $\alpha_{1.5}$ also fail at $x$.

At $0$ in the [tagged level space](../spaces/tagged-level-space/index.md),
the levels with the first tag
[witness failure of the full dichotomy](../spaces/tagged-level-space/full-transversal-dichotomy.md).
The space [has $\alpha_3$](../spaces/tagged-level-space/alpha-3.md),
so $0$ also satisfies [$\alpha_4$](alpha-3-implies-alpha-4.md)
and the [partial dichotomy](alpha-3-implies-partial-transversal-dichotomy.md).

Take the [union of the two axes](transversal-axes.md) through
$(x,0)$ in the product of the two spaces. At their intersection
$y=(x,0)$ each of the seven conditions holds exactly
when it holds at both original points. Thus the full dichotomy
fails at $y$. Of the other six conditions, each one holding at $x$
holds at $0$ as well, so their truth values at $y$ are exactly
those at $x$. $\blacksquare$
