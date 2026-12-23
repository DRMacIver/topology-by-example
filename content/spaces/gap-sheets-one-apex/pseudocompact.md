---
value: false
status: lean
lean: TopologyByExample.GapSheets.not_pseudocompactSpace
lean_proof: "TopologyByExample.GapSheets.not_pseudocompactSpace (l := false) (by simp)"
---
Some set $B_\gamma$ is infinite. Otherwise $\mathbb N$ would contain every $A_\alpha$ and meet every $B_\alpha$ in a finite set, which contradicts the defining property of the gap. Define $f(n,0)=n$ for $n\in B_\gamma$, and let $f$ be $0$ at all other points. Then $f$ is unbounded.

We show that $f$ is continuous. It is continuous at the isolated points, and it is $0$ on the neighbourhood $V_1(\emptyset)$ of the apex. Let $\alpha>0$. The set $A_\alpha\cap B_\gamma$ is finite. To see this, let $\delta$ be the larger of $\alpha$ and $\gamma$. Then $A_\alpha\setminus A_\delta$ and $B_\gamma\setminus B_\delta$ are finite and $A_\delta\cap B_\delta=\emptyset$. So $F=(A_\alpha\cap B_\gamma)\times\{0\}$ is finite, and $f$ is $0$ on the neighbourhood $N(0,\alpha,F)$ of $e_\alpha$. $\blacksquare$
