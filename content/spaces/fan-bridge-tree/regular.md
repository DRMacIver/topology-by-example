---
value: true
status: lean
lean: instance
---
## Proof

Fix a basic neighbourhood $U$ of $x$, with attachment radius $\delta$.
First work in the block of $x$. At a limit foot take a small closed ball
about the foot in the limit row and the same ball in every sufficiently
late row. At any other point in a row take a small closed ball just in
that row, missing the limit foot if in the limit row. At a vertex outside
the blocks take the singleton. Call the resulting set $C$.

We may take $C$ inside $U$ and choose $0<r<\min(\delta,d(p,q))$ so that
every row point of $C$ has distance greater than $r$ from $q$ in its row.
Starting with $C$, repeatedly add the closed $r$-ball about $q$ in
every row whose attachment point is already present. The union $F$ of
these finite stages lies in $U$. Using open balls in both steps gives
an open neighbourhood of $x$ inside $F$. Indeed, the added balls stay
away from the feet and the union satisfies the attachment condition
with radius $r$.

To see that $F$ is closed, its trace in each row is the original closed
trace together with the closed $r$-ball if the attachment point belongs
to $F$. At a limit foot outside $F$, the initial set misses all
sufficiently late rows of the block, and the added balls stay uniformly
away from the foot. Finally if an attachment point is outside $F$, no
point of its row within distance $r$ of $q$ can be in $F$. Such a point
could neither belong to $C$ nor be added later. Hence the complement
is open. $\blacksquare$
