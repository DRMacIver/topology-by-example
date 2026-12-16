---
value: false
status: lean
lean: TopologyByExample.CountableWedgeMooreZ2.not_finitelyGeneratedHomologySpace
---
Because $M$ [does not have torsion-free homology](../suspended-projective-plane/torsion-free-homology.md) while $H_0(M; \mathbb{Z}) \cong \mathbb{Z}$ is torsion-free, there is a degree $d \ge 1$ (specifically $d = 2$) in which $H_d(M; \mathbb{Z})$ is nontrivial. If $H_d(X; \mathbb{Z})$ were finitely generated as a $\mathbb{Z}$-module, then a finite generating set $S$ would be represented by singular cycles whose compact simplices all lie in a single finite stage $X_N$. The retraction $r_N : X \to M$ onto the $N$-th summand is constant on $X_N$, so $(r_N)_*$ would vanish on $S$ and hence on all of $H_d(X; \mathbb{Z})$, contradicting $(r_N)_* \circ (\iota_N)_* = \mathrm{id}$ on the nontrivial group $H_d(M; \mathbb{Z})$. $\blacksquare$
