---
value: independent
cases:
  - axioms: [~exists-luzin-set]
    value: true
    status: lean
    lean: TopologyByExample.DenseIntervalTips.smallDiagonal
  - axioms: [exists-luzin-set]
    value: false
    status: lean
    lean: TopologyByExample.DenseIntervalTips.not_smallDiagonal
---
Suppose first that [a Luzin set exists](../../axioms/exists-luzin-set.md).
Then the interval [contains a Luzin set](../../theorems/luzin-sets-crowded-polish.md)
$L$. Fix $r\in R$ and take the uncountably many pairs $(r,x)$
with $x\in L$. Every neighbourhood of $r$ contains all but countably
many points of $L$, since the complement of a dense open trace
on the interval is nowhere dense. Thus every uncountable subfamily
has $(r,r)$ in its closure.

Now suppose there is no Luzin set. Take any uncountable family of
distinct pairs off the diagonal of $X$. In each coordinate count
points of $R$ as $0$ to obtain two indexed families in $I$.
[Thin the first family](../../theorems/no-luzin-set-uncountable-families.md)
to uncountably many indices whose entries lie in a single closed
nowhere dense set. Do the same for the second family on those indices.
Let $F$ be the union of the two closed nowhere dense sets.

All remaining pairs lie in the square of $Z=F\cup R$.
This subspace is closed in $X$, and is the topological sum of $F$
and the discrete space $R$. Indeed, $F$ is open in $Z$ since $I$
is open, and for each $r\in R$ the set $(I\setminus F)\cup\{r\}$
is open in $X$. Map $F$ into one copy of $I$ by inclusion and
inject $R$ into a second copy, using $|R|\le\mathfrak c$.
This gives a continuous injection of $Z$ into a metrizable space.
That space has a $G_\delta$ diagonal and hence a
[small diagonal](../../theorems/gdelta-diagonal-implies-small-diagonal.md),
so $Z$ [has a small diagonal too](../../theorems/small-diagonal-injections.md).

Thin the pairs once more in $Z$. Their closure in $X^2$ is the
same as in $Z^2$ and misses the diagonal. $\blacksquare$
