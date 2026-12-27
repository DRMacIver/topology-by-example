---
name: 'Uniform stabilisation of the bounded cuts'
order: 8
status: lean
lean: TopologyByExample.TaggedRows.Data.constant
---
## Statement

Let $f:G\to Y$ be continuous with $Y$ first countable and $T_1$.
There is a $b<\omega_2$ such that
$$
f(p_b(x))=f(p_c(x))\qquad(x\in G,\ b\le c<\omega_2),
$$
where $p_b(x)=x\cap b$ as in the [pattern calculation](patterns.md).

## Proof

For each $a<\omega_2$ there is a countable test $K_a$
such that if $z\in L_a$ and $y\in G$ agree on $K_a$, then
$f(z)=f(y)$. Indeed, $f$ is locally constant, since points
of $Y$ are $G_\delta$ and $G$ is a [P-space](../values/p-space.md).
Choose countably many basic neighbourhoods of constancy
covering the [Lindelöf level](levels.md) $L_a$ and combine
their tests.

If no $b$ works, choose $b_\alpha\le c_\alpha$ and
$x_\alpha$ for $\alpha<\omega_1$ witnessing inequality of
the two values. Take each $b_\alpha$ above all earlier
$c_\beta$. Choose $a<\omega_2$ above all the $c_\alpha$.
Both cuts of $x_\alpha$ are in $L_a$ and differ only in
$[b_\alpha,c_\alpha)$. The countable $K_a$ cannot meet all
these pairwise disjoint intervals. $\blacksquare$
