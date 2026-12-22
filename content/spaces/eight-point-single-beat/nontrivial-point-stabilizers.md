---
value: false
status: lean
lean: TopologyByExample.SingleBeat.trivial_stabilizer
---
A homeomorphism preserves the order, since $x \leq y$ means that
every open neighbourhood of $x$ contains $y$. Hence it preserves the
sizes of the principal lower and upper sets at each point.

$$
\begin{array}{c|cccccccc}
 x & a & b & c & d & e & f & g & h \\
 |\{y \mid y \leq x\}| & 1 & 1 & 1 & 3 & 4 & 3 & 6 & 7 \\
 |\{y \mid x \leq y\}| & 5 & 6 & 5 & 3 & 2 & 3 & 1 & 1
\end{array}
$$

The only pairs with identical entries are $a,c$ and $d,f$. A
homeomorphism fixing $a$ must therefore fix $c$ and cannot interchange
$d$ and $f$, since $a \leq d$ and $a \nleq f$. It fixes every point.
$\blacksquare$
