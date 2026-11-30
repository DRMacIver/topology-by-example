---
value: true
status: lean
lean: TopologyByExample.ArensSpace.instZeroDimensionalSpace
---
We show that every open set $U$ contains, around each of its points, a set that is
both open and closed. For a set $V$ to be closed, its complement must be open: with
each $y_m \notin V$ the complement must contain all but finitely many $x_{m,n}$, and
if $z \notin V$ it must contain all but finitely many $y_m$.

*A point $x_{m,n} \in U$.* The set $\{x_{m,n}\}$ is open. Its complement is open,
since it misses at most one point of each column and contains every $y_m$.

*A point $y_m \in U$.* Let $V = U \cap C_m$. It is open: its only point of the form
$y_k$ is $y_m$, and $U$ contains all but finitely many $x_{m,n}$, all of which lie
in $C_m$; and $z \notin V$. Its complement is open: it does not contain $y_m$, it
contains every other column $C_k$ entirely, and it contains every $y_k$ with
$k \ne m$.

*The point $z \in U$.* Let $V$ consist of $z$ together with the points of $U$
whose column $C_m$ has $y_m \in U$. It lies in $U$ and contains $z$. It is open: if
$y_m \in V$ then $y_m \in U$, so all but finitely many $x_{m,n}$ lie in $U$, hence in
$V$; and all but finitely many $y_m$ lie in $U$, hence in $V$. Its complement is
open: if $y_m \notin V$, then $y_m \notin U$ (a point $y_m \in U$ lies in $V$), so no
point of $C_m$ lies in $V$; and $z \in V$. $\blacksquare$

Being zero-dimensional, the space is
[completely regular](../../theorems/zero-dimensional-implies-completely-regular.md).
