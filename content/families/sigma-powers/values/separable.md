---
property: separable
when: [uncountable]
value: false
status: lean
lean: TopologyByExample.SigmaProduct.not_separableSpace
lean_proof: "TopologyByExample.SigmaProduct.not_separableSpace (not_countable_iff.mpr inferInstance)"
---
The union of the supports of countably many points is countable, so it omits some $i\in I$. All these points take the value
$e$ at $i$. The set of $x$ with $x(i)\ne e$ is open and nonempty and contains none of them. $\blacksquare$
