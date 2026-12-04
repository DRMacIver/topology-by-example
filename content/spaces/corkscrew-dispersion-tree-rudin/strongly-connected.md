---
value: true
status: lean
lean: TopologyByExample.CorkscrewDispersionTreeRudin.stronglyConnectedSpace
---
Let $f : X \to \mathbb{R}$ be continuous. For every node $w \in N$, the composite $f \circ c_w : T \to \mathbb{R}$ is continuous on the Tychonoff corkscrew $T$. Because every continuous real-valued function on $T$ takes the same value at the two ideal ends $a^-$ and $a^+$ (as shown in the proof that the Tychonoff corkscrew is [not functionally Hausdorff](../tychonoff-corkscrew/functionally-hausdorff.md)), we have $f(w) = (f \circ c_w)(a^-) = (f \circ c_w)(a^+) = f(a)$. Hence $f(x) = f(a)$ for all $x \in X$, so $f$ is constant. $\blacksquare$
