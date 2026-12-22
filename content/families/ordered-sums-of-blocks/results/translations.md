---
name: Shifts and translations
status: lean
lean: TopologyByExample.WordSum.exists_homeomorphism
order: 2
---
## Statement

Let $t$ be an integer, and for each block $I$ let $s_I$ be an integer, equal to $0$ unless $I$ is
$\mathbb{Z}$. There is a homeomorphism of $X$ that maps each block given by $A$, $N$ or $B$ to
itself, maps each block given by $Z$ to the corresponding block $t$ copies of $Z$ later, and acts on each
block $I$, regarded as a set of integers, by $x\mapsto x+s_I$.

## Proof

The blocks given by $Z$ form a sequence indexed by the integers that repeats after each copy of $Z$.
So a block and the corresponding block $t$ copies later are of the same kind. The map described
preserves the order on each block and the order of the blocks. It is bijective, because it
has an inverse of the same form: the map that shifts the blocks given by $Z$ by $-t$ copies of $Z$
and acts on the image $J$ of each block $I$ by $x\mapsto x-s_I$. So it is an automorphism of the
order, and hence a homeomorphism. $\blacksquare$
