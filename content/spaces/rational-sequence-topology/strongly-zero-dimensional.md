---
value: true
status: lean
lean: TopologyByExample.RationalSequence.stronglyZeroDimensional
---
Let $A$ and $B$ be the disjoint zero sets of continuous real functions
$f$ and $g$. The function $h=|f|/(|f|+|g|)$ is continuous, equals $0$
on $A$, and equals $1$ on $B$.

For each $x$ read the values $h(r_j(x))$ in order, where
$r_j(x)=\lfloor 2^j x\rfloor/2^j$. Start with the colour blue.
A value below $1/3$ sets the colour to red, a value at least $2/3$
sets it to blue, and intermediate values leave it unchanged.

At each irrational $x$ the values converge to $h(x)$, so the colour
eventually stabilizes. Indeed, infinitely many changes would require
infinitely many visits to both separated ranges. At dyadic rationals
the values are eventually constant. In both cases give $x$ the final
colour. Give each remaining rational the colour red if $h(x)=0$ and
blue otherwise. This colours all of $A$ red and all of $B$ blue.

The key identity is $r_j(r_n(x))=r_{\min(j,n)}(x)$. Thus the colour
of $r_n(x)$ is exactly the colour after step $n$ at $x$, since repeating
the last value changes nothing. Each irrational point therefore has
a tail of approximations of its own colour. Rational points are isolated,
so both colour classes are open. The red class is the required clopen
separator. $\blacksquare$
