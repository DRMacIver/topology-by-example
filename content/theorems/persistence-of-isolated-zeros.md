---
name: 'Persistence of isolated holomorphic zeros'
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.eventually_exists_zero_of_isolated
---
## Statement

Let $F:X\times\mathbb C\to\mathbb C$ be continuous, with every
$F_x=F(x,\cdot)$ complex differentiable on a neighbourhood $U$ of
$z$ common to all parameters. Suppose $z$ is an isolated zero of $F_a$.
Then for all $x$ sufficiently close to $a$, $F_x$ has a zero in $U$.

## Proof

Choose a closed disc in $U$ centred at $z$ whose boundary contains
no zero of $F_a$. On its boundary $|F_a(w)|>|F_a(z)|=0$.
Joint continuity and compactness of the circle give a neighbourhood
of $a$ on which $|F_x(w)|>|F_x(z)|$ for every boundary point $w$.
If $F_x$ had no zero on the closed disc the maximum modulus principle
for $1/F_x$ would rule out this strict inequality. $\blacksquare$
