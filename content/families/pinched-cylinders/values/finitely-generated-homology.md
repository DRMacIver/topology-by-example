---
property: finitely-generated-homology
value: false
when: [uncountable, totally-separated]
status: lean
lean: TopologyByExample.PinchedCylinder.not_finitelyGeneratedHomology
lean_proof: "TopologyByExample.PinchedCylinder.not_finitelyGeneratedHomology d"
---
There are infinitely many points outside the countable range of $d$. Their vertical lines are [distinct path components](../results/path-components.md). The zeroth integral homology is free abelian on the path components, so it is not finitely generated. $\blacksquare$
