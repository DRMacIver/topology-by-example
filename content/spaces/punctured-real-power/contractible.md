---
value: true
status: lean
lean: TopologyByExample.AntipodalSequences.punctured_contractible
---
Write $S(x_0,x_1,\ldots)=(0,x_0,x_1,\ldots)$ and $e=(1,0,0,\ldots)$.
First move $x$ to $Sx$ along the segment $(1-t)x+tSx$, for $0\le t\le 1$.
If $n$ is the least index with $x_n\ne 0$, coordinate $n$ of this
segment is $(1-t)x_n$, which is nonzero for $t<1$. At $t=1$ the
shifted sequence has nonzero coordinate $n+1$.

Next move $Sx$ to $e$ along $(1-t)Sx+te$. For $t>0$ the zeroth
coordinate is positive. Thus both homotopies stay in $E$. Each is
continuous coordinatewise, so concatenating them contracts $E$. $\blacksquare$
