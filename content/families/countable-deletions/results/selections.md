---
name: Menger and Rothberger selection
order: 2
status: lean
lean: TopologyByExample.CountableDeletion.point_iff
---
## Statement

A space $X$ is [Menger](../../../properties/menger.md) if and only if
$X'$ is Menger. It is [Rothberger](../../../properties/rothberger.md)
if and only if $X'$ is Rothberger.

## Proof

*Selection on $X$ gives selection on $X'$.* Consider a sequence
$(\mathcal U_n)$ of open covers of $X'$. If $X$ is empty, choose any
one member of each cover. Suppose now that $X$ is nonempty.
For each $x\in X$ and $n\ge 0$
choose $U_{n,x}\in\mathcal U_{2n}$ containing $x$. Choose an open
neighbourhood $V_{n,x}$ of $x$ in $X$ such that
$V_{n,x}\setminus U_{n,x}$ is countable.

Apply the selection property of $X$ to the covers
$\{V_{n,x}:x\in X\}$. For the Menger property take finitely many sets
from each cover, and for the Rothberger property take one. For each
selected set keep one index $x$ and take $U_{n,x}$ from the corresponding
even cover. These choices miss at most countably many points, since the
selected $V_{n,x}$ cover $X$ and each difference is countable. Cover the
missed points one at a time on odd turns, choosing arbitrarily on unused
turns.

*Selection on $X'$ gives selection on $X$.* Every open cover of $X$ is
also an open cover of $X'$, with the same underlying sets to cover.
$\blacksquare$
