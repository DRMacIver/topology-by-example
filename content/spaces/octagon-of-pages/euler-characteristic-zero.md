---
value: false
status: lean
lean: TopologyByExample.CWOctagon.Octagon.not_eulerCharacteristicZero
---
In the [cell structure](cw-complex.md), a cylinder contributes
the negative of the alternating cell count of its attaching space
in addition to the counts at its ends. Products multiply the counts.
The graph has Euler characteristic $2-3=-1$ and the circles have
Euler characteristic zero. It follows that
$$
\chi(F)=-2,\qquad \chi(K_b)=-1,\qquad
\chi(D)=-2+2(-1+2)=0,\qquad
\chi(B)=-2+4(-1+2)=2.
$$
Each cylinder joining $F\times B$ to $K_b\times D$ and its final
end contribute zero in total, since both products with $D$ have
Euler characteristic zero. Hence $\chi(X)=(-2)\cdot 2=-4$.
$\blacksquare$
