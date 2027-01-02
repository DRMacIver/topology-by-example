---
name: Specialisation of tagged products
order: 1
status: lean
lean: TopologyByExample.QuasiTwins.spec
---
## Statement

In the [space of tagged products](../index.md), the
[specialisation order](../../../glossary/specialisation-preorder.md)
is given by
$$
x\le y\quad\Longleftrightarrow\quad
t_y\le t_x,\quad T_i(y)\subseteq T_i(x)\text{ for all }i,\quad
R(y)\subseteq R(x).
$$

## Proof

Each of the conditions on the right ensures that $y$ satisfies the
corresponding neighbourhood tests at $x$. Conversely, the tests
$t<r$ for all $r>t_x$ give $t_y\le t_x$. Testing the first $i+1$
coordinates gives the letter condition at $i$. Excluding any one tag
absent from $x$ shows that it is absent from $y$ too. $\blacksquare$
