---
value: false
status: lean
lean: TopologyByExample.PengWuVec.meagre_isMeagre
lean_proof: "fun h ↦ h TopologyByExample.PengWuVec.meagre_isMeagre"
---
In $c_{00}$, the sets $C_N = \{f \in c_{00} : \forall n \ge N,\, f(n) = 0\}$ ($N \in \mathbb{N}$)
are closed and cover $c_{00}$. Each $C_N$ has empty interior, since any basic open set in
$c_{00}$ constrains only finitely many coordinates and therefore contains a sequence taking
the value $1$ at some coordinate $m \ge N$. Thus $c_{00}$ is meagre in itself. Because the
projection $X \to c_{00}$ is continuous and open, the preimage $X$ of $c_{00}$ is also meagre
in itself, so $X$ is not of second category. $\blacksquare$
