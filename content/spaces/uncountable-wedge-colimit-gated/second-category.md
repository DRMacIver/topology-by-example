---
value: false
status: lean
lean: TopologyByExample.GatedWedge.isMeagre
lean_proof: "fun h ↦ h TopologyByExample.GatedWedge.isMeagre"
---
For each $n \in \mathbb{N}$, the union $F_n = \{p_0\} \cup \bigcup_{\alpha < \omega_1} \iota_\alpha(X_n)$ of the $n$-th stages across all branches is closed in $X$ and has empty interior (since each stage $X_n$ has empty interior in $B$). Hence $X = \bigcup_n F_n$ is meagre in itself. $\blacksquare$
