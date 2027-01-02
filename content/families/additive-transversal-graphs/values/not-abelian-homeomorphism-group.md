---
property: abelian-homeomorphism-group
value: false
when: [translated, two-nonzero]
status: lean
lean: TopologyByExample.SharpGraphs.AdditiveGraph.not_abelian
lean_proof: 'TopologyByExample.SharpGraphs.AdditiveGraph.not_abelian D U h_translated h_two_nonzero'
---
By the theorem on [nearby points](../../../theorems/transversal-graph-nearby-points.md), applied to the point $(((0,0,\chi_1,0,0),0),0)$, there is a nonzero $b\in B$. Put
$y=(b,\lambda(b))$ and $x=(\theta,0)$. Both belong to $X$, as $\lambda(\theta)=0$.

The translation $T_y\colon e\mapsto e+y$ maps $X$ onto itself since $S+b=S$. The map $T_x\colon e\mapsto-e+x$ also maps $X$ onto itself, since
$v\mapsto-v+\theta$ exchanges $B$ and $B+\theta$. Both are homeomorphisms, and
$$
T_xT_y(0)=-y+x,\qquad T_yT_x(0)=x+y .
$$
These points are different because $2b\ne0$. $\blacksquare$
