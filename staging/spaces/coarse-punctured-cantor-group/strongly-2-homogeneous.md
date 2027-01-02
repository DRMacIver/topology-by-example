---
value: true
status: lean
lean: TopologyByExample.TamePieces.stronglyTwoHomogeneousSpace
---
In the proof that the space is [strongly locally homogeneous](strongly-locally-homogeneous.md) we saw that any two points
of an open set $U$ are exchanged by a homeomorphism that fixes all points outside $U$.

Let $x_1\ne x_2$ and $y_1\ne y_2$. Take a homeomorphism $f$ with $f(x_1)=y_1$, using $U=W$. Then $f(x_2)\ne y_1$.
The set $W\setminus\{y_1\}$ is open and contains $f(x_2)$ and $y_2$. So there is a homeomorphism $g$ with $g(f(x_2))=y_2$ and
$g(y_1)=y_1$. The homeomorphism $g\circ f$ maps $x_1$ to $y_1$ and $x_2$ to $y_2$. $\blacksquare$
