---
property: sigma-connected
value: true
status: lean
lean: TopologyByExample.LeftDeletion.Line.sigma_connected
lean_proof: 'TopologyByExample.LeftDeletion.Line.sigma_connected I'
---
Give the points natural number colours with closed colour classes.
By the [neighbourhood description](../results/neighbourhoods.md),
a nonempty class bounded below contains its infimum. Also, if
$[u,c)$ has constant colour with $u<c$, then $c$ has that colour
since each neighbourhood of $c$ meets $(u,c)$.

Take an interval $[a,b]$ with endpoints of different colours. Given
a colour $n$, we can find a closed subinterval with differently
coloured endpoints missing $n$ altogether. First choose $x\in[a,b]$
whose colour differs from both $n$ and the colour of $b$. If $a$
does not work, it has colour $n$, and the two endpoint colours
cannot exhaust this [connected interval](../results/intervals.md)
since their classes are closed. If $[x,b]$ misses $n$ we are done.
Otherwise let $c$ be the first point of colour $n$ in $[x,b]$.
It exists by the infimum observation applied to the closed trace
of the class on $[x,b]$. Then $x<c$ and $[x,c)$ cannot have
constant colour. So $[x,y]$ works for some $y<c$.

Iterate this step through the colours. The nested closed intervals
have a common point by ordinary compactness, leaving it without any
colour. Thus the assumed pair of endpoints cannot exist. $\blacksquare$
