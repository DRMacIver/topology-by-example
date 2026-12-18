---
name: Self-maps with infinite image are shifts
order: 3
status: lean
lean: TopologyByExample.ThreeColourGraph.infinite_image
---
## Statement

Every continuous self-map $f$ of the [three-colour graph](../index.md)
with infinite image fixes $\omega$. For some $d\in\mathbb N$ it satisfies
$$
f(v_k)=v_{d+k},\qquad f(e_k^b)=e_{d+k}^b\quad (b=1,4)
$$
for all $k$.

## Proof

Write $a_k=f(v_k)$. By
[preservation of specialisation](specialisation.md), the images of
two adjacent vertices lie below a common point, namely the image
of their edge. Assign height $k$ to $v_k$ and $e_k^b$, and height zero
to $\omega$. Points below a common point differ in height by at most
four. The sequence $a_k$ cannot be eventually constant on any one
colour, since every later vertex is within two steps of that colour.
This would bound all vertex image heights, and each edge image has
height at most that of either endpoint image. Only finitely many
points have bounded height. In particular no $a_k$ equals $\omega$,
as that would force the same value at all later vertices.

Label each $a_k$ by its vertex colour or by a fourth symbol for edges.
For all large $k$ the label depends only on $k\bmod 3$. Indeed, for
each closed colour $C_i$, the [closed set](closed-sets.md)
$f^{-1}(C_i)$ contains either a whole source colour or only finitely
many of its vertices.

The three eventual labels are distinct. Two points with the same label
below a common point must coincide, since the endpoints of each edge
have different colours. If two colours had the same eventual label,
take $k$ in the first of these colours in cyclic order, so that $k+1$
has the other. For all sufficiently large such $k$, the edges joining
$v_k$ and $v_{k+3}$ to $v_{k+4}$ force $a_k=a_{k+4}=a_{k+3}$.
This gives the forbidden constancy on one colour.

An eventual edge label is impossible too. For large $k$ in this colour
both $a_k$ and $a_{k+3}$ would be edges. The vertices $v_{k-1}$ and
$v_{k+4}$ are common neighbours of $v_k$ and $v_{k+3}$. Their images
have distinct vertex colours and must be endpoints of both image edges,
forcing these edges to coincide. Again a colour would be eventually
constant.

Each eventual vertex colour holds throughout its source colour by the
closed-set description, and $f(\omega)$ must belong to all three
closed colours. Hence $f(\omega)=\omega$. Write $a_k=v_{g(k)}$.
Consecutive steps of $g$ have size $1$ or $4$ in either direction.
A change of direction would make $g(k)$ and $g(k+2)$ congruent modulo
three, contrary to the permutation of colours. Thus $g$ is increasing,
since it cannot decrease forever. The long edges give
$g(k+4)\le g(k)+4$, so every step has size one.
This gives the shift with $d=g(0)$. The two distinct endpoint images
determine the image edge uniquely. $\blacksquare$
