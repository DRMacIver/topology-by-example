---
value: true
status: lean
lean: TopologyByExample.MichaelLineTimesIrrationals.exists_closed_discrete_continuum_le
---
Restrict the [Engel series](results/engel-series.md) $e$ to the closed set
$C=\{0,3\}^{\mathbb N}$ of sequences taking only the values zero and three.
The graph $G=\{(e(f),f): f\in C\}$ is closed. Indeed, the second coordinate
must belong to $C$, and the first coordinate, viewed in the Euclidean real
line, must equal the continuous function $e$ of the second coordinate.
Both conditions are closed.

On $C$, the tails of the series determine the digits. From
$t_n=(1+t_{n+1})/((n+1)(f(n)+3))$ and $0<t_{n+1}\le 1/2$, one gets
$(n+1)t_n>1/3$ if $f(n)=0$ and $(n+1)t_n\le 1/4$ if $f(n)=3$.
Knowing $t_n$ thus determines $f(n)$ and then $t_{n+1}$. Starting at
$t_0=e(f)$ recovers every entry of $f$, so $e$ is injective on $C$.

Each $e(f)$ is irrational and therefore isolated in the Michael line.
Restricting the first coordinate to $\{e(f)\}$ isolates $(e(f),f)$ in $G$.
Finally, the two choices at each coordinate give $|G|=|C|=\mathfrak c$.
$\blacksquare$
