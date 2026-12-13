---
value: true
status: lean
lean: TopologyByExample.HomotopyMore.khalimsky
---
Put $z(s)=\lfloor s\rfloor+\lceil s\rceil$. This sends each integer $m$ to $2m$ and the interval $(m,m+1)$ to $2m+1$. It is continuous since every neighbourhood of an even point contains both adjacent odds.

For $t>0$ clamp $k$ to the interval $[-r,r]$ with $r=z(1/t-1)$, and leave $k$ fixed at $t=0$. Clamping is continuous in the pair $(k,r)$ for the Khalimsky topologies. Indeed, changing either argument from an even integer to an adjacent odd integer either leaves the output fixed or changes an even output to an adjacent odd one. This preserves the order whose upper sets are open. As $t$ tends to zero, the radius eventually covers the finite least neighbourhood of each $k$, proving continuity there too. At $t=1$ the radius is zero. $\blacksquare$
