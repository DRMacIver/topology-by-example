---
name: The two petal classes are distinct
order: 2
status: lean
lean: TopologyByExample.FivePresentation.generators_ne
---
## Statement

The classes of $a$ and $b$ in $\pi_1(P,o)$ are distinct.

## Proof

Use a five-sheeted cover with labels $0,1,2,3,4$ at $o$. Over the
target graph let the lifts of $a$ and $b$ permute the labels by
$A=(0\,1)(2\,3)$ and $B=(1\,2\,4)$ respectively.
Then $A^2=B^3=(AB^{-1})^5=1$, so both attaching loops lift to closed
loops from every label. The cover therefore extends across the cone.
Indeed the covering pulled back along the attaching map is trivial on
the source figure-eight, so one may glue on five copies of the cone,
one along each lift. The two petals act differently on label zero,
so their classes differ. $\blacksquare$
