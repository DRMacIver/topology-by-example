---
name: 'The cube rule between $\alpha_2$ and $\alpha_3$'
kind: general
concerns:
  properties: [alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.Timing.static_cube
---
## Statement

At a point $x$ use the following *cube rule*. For every prescribed
list of [offers](alpha-timing-katetov.md) $U_{ijk}$ indexed by
$\mathbb N^3$, require a sequence of replies converging to $x$,
with a reply in $U_{ijk}$ for infinitely many $k$ for each of
infinitely many $j$ for each of infinitely many $i$. Use any
bijection with $\mathbb N$ to list the triples and put $x$ at
unused positions.

This rule is equivalent to the following condition on double
arrays. For every array $s_{ij}$ of countably infinite sets converging
to $x$, there is one converging set $A$ such that
$$
 \{i:\{j:|A\cap s_{ij}|=\infty\}\text{ is infinite}\}
 \text{ is infinite}.
$$

## Proof

Use the [extra time coordinate theorem](alpha-timing-infinite.md)
with $(i,j)$ as the old times and $k$ as the new coordinate.
The old rule accepts sets with infinitely many infinite sections,
the positive sets of $\mathrm{Fin}\otimes\mathrm{Fin}$. The ideal
case of the theorem now gives exactly the double-array condition.
$\blacksquare$

## Position in the hierarchy

The double-array condition follows from
[$\alpha_2$](../properties/alpha-2.md) by enumerating all pairs.
It implies [$\alpha_3$](../properties/alpha-3.md) by taking the
same row for every $j$ at a fixed $i$. In both arguments the
witness can be restricted to the union of the rows. $\blacksquare$

Trying to apply $\alpha_3$ twice meets a difficulty. After using it
within each block, a further infinite subset of a resulting set can
be concentrated in a single row. Under
[$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md), the
[finite hierarchy](alpha-timing-levels.md) separates the cube
rule from both neighbours.
