---
value: true
status: lean
lean: TopologyByExample.RowLimits.gdeltaDiagonal
---
Let $B(x,n)$ be the [basic neighbourhood](first-countable.md)
at $x$ with cutoff $n$. The open sets
$$
W_n=\bigcup_x B(x,n)\times B(x,n)
$$
contain the diagonal. Given distinct points $y,z$, choose $n$ larger
than the heights of any row points among them. Each $B(x,n)$ now
contains at most one of $y,z$, since either can occur only as the
centre $x$. Thus $(y,z)\notin W_n$. $\blacksquare$
