---
value: false
status: lean
lean: TopologyByExample.CofinalRows.not_compactOpen
---
Fix distinct points $x,c$. The condition $h(x)\ne c$ describes an open
neighbourhood of the identity, since $\{x\}$ is compact and
[$\{c\}$ is closed](t1.md).

Consider any finitely many tests $h(K_i)\subseteq U_i$ holding at the identity,
with $K_i$ compact and $U_i$ open. Choose a row lying in every $U_i$ for which
$K_i$ contains $x$ or $c$. We can choose the row above those of $x$ and $c$.
The union of the $K_i$ is compact, so [some point $y$ of this row lies outside
it](compact.md). The [transpositions](strongly-locally-homogeneous.md)
$(x\,y)$ and $(c\,y)$ both pass every test. Their composite, taken in that
order, sends $x$ to $c$. Thus composition fails to be continuous at the pair
of identity maps. $\blacksquare$
