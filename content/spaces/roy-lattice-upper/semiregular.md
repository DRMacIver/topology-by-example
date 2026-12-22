---
value: true
status: lean
lean: TopologyByExample.RoyLattice.semiregularSpace_upper
---
We show that the basic neighbourhoods are regular open.

*Points.* Let $B=B(r,i;a,b)$ and let $p=(s,j)$ be in the interior of $\overline B$. All points of $\overline B$ have horizontal coordinate in $[a,b]$, and $\overline B$ contains a basic neighbourhood of $p$. This neighbourhood contains points of line $j$ with coordinate less than $s$ and points of line $j$ with coordinate greater than $s$, so $a<s<b$. It remains to show that line $j$ meets $B$. If $j$ is even, this holds because the basic neighbourhoods of $p\in\overline B$ are contained in line $j$. If $j$ is odd, then $j\ge3$, and the lines $j-1$ and $j+1$ belong to the space. The basic neighbourhoods of $p$ meet both, so both lines contain points of $\overline B$. These lines are even, so by the case just treated both meet $B$. If $i$ is even, then $B$ is contained in the single line $i$, a contradiction. So $i$ is odd and $j-1,j+1\in\{i-1,i+1\}$, and hence $j=i$.

The point $\omega$ is not in the interior of $\overline B$, because every tail $T_n$ contains points whose horizontal coordinate is greater than $b$.

*Tails.* The union of the lines below line $2n$ is $X\setminus T_n$. Let $p=(s,j)$ be in the interior of $\overline{T_n}$ and suppose that $j<2n$. If $j$ is even, $p$ has a neighbourhood contained in line $j$, which is disjoint from $T_n$. If $j$ is odd, then $j\ge3$ and every neighbourhood of $p$ contains a point of the even line $j-1<2n$. That point is not in $\overline{T_n}$. In both cases there is a contradiction, so $p\in T_n$. $\blacksquare$
