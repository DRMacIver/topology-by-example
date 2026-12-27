---
property: has-countable-dispersion-set
when: [countable, totally-disconnected]
value: true
status: lean
lean: TopologyByExample.PinchedCylinder.hasCountableDispersionSet
lean_proof: "TopologyByExample.PinchedCylinder.hasCountableDispersionSet d"
---
Delete all points at rational heights. This removes only countably many points because $X$ is countable. The heights of any nonempty connected subset of the complement form an interval containing no rationals, hence a singleton. At its irrational height the [entire level](../results/levels.md) is homeomorphic to $X$ and totally disconnected. Thus the connected subset is a singleton. $\blacksquare$
