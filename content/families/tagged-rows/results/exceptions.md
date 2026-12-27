---
name: 'A countable set of exceptional tags'
order: 9
status: lean
lean: TopologyByExample.TaggedRows.Data.exceptions
---
## Statement

For continuous $f:G\to Y$ with $Y$ first countable and $T_1$
there are $b<\omega_2$ and a countable $H\subseteq D$ such
that $f(x)=f(p_b(x))$ whenever $T(x)\cap H=\varnothing$.

## Proof

Take $b$ from [uniform stabilisation](stabilisation.md).
If no $H$ works, choose $x_\alpha$ with
$f(x_\alpha)\ne f(p_b(x_\alpha))$ for $\alpha<\omega_1$,
at each step avoiding the countably many previously used
[tags](tags.md).

Beyond a bound depending on $x$, the ordinary coordinates
of $x$ lie on the rows with labels in $T(x)$. Indeed, in a
finite sum the bounded terms disappear and repeated full
rows cancel in pairs. The tag sets of the $x_\alpha$ are
pairwise disjoint and two different rows have bounded
intersection. Thus the ordinary parts of any two $x_\alpha$
have bounded intersection. Take one $c\ge b$ below $\omega_2$
bounding all these intersections strictly.

The differences between $x_\alpha$ and $p_c(x_\alpha)$
are now pairwise disjoint, including their tags. Each must
meet the countable test for $L_c$ in the
[stabilisation proof](stabilisation.md), since
$f(p_c(x_\alpha))=f(p_b(x_\alpha))\ne f(x_\alpha)$.
This is impossible. $\blacksquare$
