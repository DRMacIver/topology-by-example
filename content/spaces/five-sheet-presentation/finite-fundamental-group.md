---
value: true
status: lean
lean: TopologyByExample.FivePresentation.finiteFundamentalGroupSpace
---
The fundamental group has at most 120 elements. First, every loop can
be moved into the target figure-eight. Cover the mapping cone by the
complement of the apex and the open cone above the base. The second
set is contractible and the intersection is path connected. Subdivide
the loop into pieces lying in these sets. Each excursion through the
second set can be replaced, relative to its endpoints, by a path in
the intersection. The first set retracts onto the target figure-eight.
Thus the two petal classes $a,b$ generate the group.

Write $x=a$ and $t=ab^{-1}$, so $b=t^{-1}x$. By the
[attaching relations](results/relations.md),
$x^2=t^5=(t^{-1}x)^3$. The [tenth power relation](../../theorems/tenth-power-presentation-relation.md)
gives $t^{10}=1$. In particular $x^4=1$ and $t^5$ is central.

Put $u=xt^2x$ and $w=ut^{-2}x$. We claim that every element belongs
to one of the right cosets of $\langle t\rangle$ represented by
$$
1,\quad xt^i,\quad ut^i,\quad w \qquad (-2\le i\le 2).
$$
Indeed, rearranging $(t^{-1}x)^3=x^2$ gives $txt=xt^{-1}x$.
Squaring this identity gives $tut=xt^3x$, using $x^2=t^5$.
Substitution in $twt=tut\,t^{-3}xt$ gives $twt=w$.
Also $ut^{-1}x=xt^2(txt)=xt^3xt=tut^2$.

Right multiplication by $t$ cycles the two five-term lists and fixes
the other two cosets. Right multiplication by $x$ exchanges the cosets
in each of the following pairs, as follows by the identities above
and centrality of $x^2$.
$$
(1,x),\quad (xt,xt^{-1}),\quad (xt^2,u),\quad
(xt^{-2},ut),\quad (ut^2,ut^{-1}),\quad (ut^{-2},w).
$$
The union contains the identity and is stable under both generators
and their inverses. Each coset has at most ten elements. Changing the
basepoint preserves finiteness since the complex is path connected.
$\blacksquare$
