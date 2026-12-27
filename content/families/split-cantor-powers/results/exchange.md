---
name: 'Interchanging two points of the factor'
status: lean
lean: TopologyByExample.SplitPower.SplitSet.exchange
order: 9
---
## Statement

Any two points of $X$ can be interchanged by a homeomorphism.

## Proof

*The basic neighbourhoods.* Use the clopen sets
$N(p,k)$ from the [countable base at $p$](../values/first-countable.md).
Removing $p$ partitions $N(p,k)$ into clopen pieces, one for each
possible position $j\geq k$ of the first difference from $b(p)$.
The piece consists of all points over one binary cylinder of
length $j+1$. When $b(p)$ is unsplit every $j\geq k$ occurs.
At $p=y^-$ only positions where $y$ has a $1$ occur, and at
$p=y^+$ only those with a $0$ occur. Thus there are always
countably infinitely many pieces. Every neighbourhood of $p$
contains all but finitely many of them.

*Exchanging the points.* For equal points take the identity.
Otherwise choose disjoint basic neighbourhoods at the two points.
Match their pieces by any bijection. Paired pieces are order
isomorphic by replacing the first prefix by the second and
retaining the side over a split base. Saturation of $Y$ ensures
that splitting agrees under this replacement. Exchange paired
pieces by these maps and their inverses, interchange the two
centres and fix the exterior. The map is continuous on the clopen
pieces and at the centres by the cofinite neighbourhood property.
It is its own inverse. $\blacksquare$
