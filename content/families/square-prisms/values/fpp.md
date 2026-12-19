---
property: fixed-point-property
value: true
status: lean
lean: TopologyByExample.CWSquarePrisms.fpp
lean_proof: "TopologyByExample.CWSquarePrisms.fpp a o"
---
Work over $\mathbb Q$. Take $u\in H^2(Q)$ dual to the
[common generator represented by the two axes](homology.md).
If $v$ is the corresponding generator of $H^2(B_2)$, let $v_1,v_2$
be its pullbacks under the two projections from $B_2\times B_2$.
Restriction to the two axes shows that $u$ pulls back to $v_1+v_2$
on the product, since these classes form a basis by Künneth.
Each $v_j^2$ vanishes as $H^4(B_2)=0$. Graded commutativity gives
$$
(v_1+v_2)^2=2v_1v_2\ne 0,
$$
since the cross product $v_1v_2$ generates $H^4(B_2\times B_2)$.
Thus $u^2$ generates the one-dimensional group $H^4(Q)$.

The [map to $Q$ inducing a rational homology isomorphism](rational.md)
induces a cohomology ring isomorphism by duality and naturality of
cup products. Hence the rational cohomology of the whole space has
basis $1,u,u^2$, using the same notation for the pullbacks. Every
continuous self-map acts by $u\mapsto du$ for some $d\in\mathbb Q$,
and therefore by $u^2\mapsto d^2u^2$. All degrees are even, so its
Lefschetz number is
$$
1+d+d^2=(d+1/2)^2+3/4>0.
$$
The Lefschetz fixed-point theorem for [compact](compact.md)
[CW-complexes](cw.md) gives a fixed point. $\blacksquare$
