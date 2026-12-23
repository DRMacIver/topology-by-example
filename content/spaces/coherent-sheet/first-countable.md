---
value: false
status: lean
lean: TopologyByExample.CoherentSheet.not_firstCountableTopology
---
Suppose that $V(S_0),V(S_1),\dots$ form a neighbourhood base at $\infty$. By the [bound for the sets $S_n$](../coherent-sheet/results/sets-in-the-sheet.md) and since [countable sets of countable ordinals are bounded](../omega-one/results/countable-sets-bounded.md), there is a countable ordinal $\beta$ with $(\beta,0)\notin S_n$ for all $n$. So $(\beta,0)\in V(S_n)$ for all $n$. But $V(\{(\beta,0)\})$ is a neighbourhood of $\infty$ that does not contain $(\beta,0)$, a contradiction. $\blacksquare$
