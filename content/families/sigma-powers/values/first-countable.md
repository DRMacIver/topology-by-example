---
property: first-countable
when: [uncountable]
value: false
status: lean
lean: TopologyByExample.SigmaProduct.not_firstCountableTopology
lean_proof: "TopologyByExample.SigmaProduct.not_firstCountableTopology (not_countable_iff.mpr inferInstance)"
---
Countably many basic neighbourhoods of the constant function $e$ restrict only countably many coordinates. For an unrestricted
coordinate $i$ and $m\ne e$, the function with value $m$ at $i$ and $e$ elsewhere lies in all of them. As the space is [Hausdorff](t2.md), some neighbourhood of the constant function $e$ omits that function. Thus no countable family of
neighbourhoods is a base at the constant function $e$. $\blacksquare$
