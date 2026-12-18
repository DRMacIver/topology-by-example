# Separable countable dense homogeneous spaces have open orbits

One staged theorem, for the Lipham-spaces study (second pass, S1). Its Lean proof is
`TopologyByExample.SeparableCdhOrbits.openOrbits` in `lean/TopologyByExample/Wip/LiphamCdhOrbits.lean`.
It drops the countable-tightness hypothesis of `TightCdhOrbits.openOrbits`. At promotion the
module belongs in `Theorems/` beside `TightCdhOrbits.lean`, and `TightCdhOrbits.openOrbits` becomes
a one-line corollary. Combined with `open-orbits-connected-implies-homogeneous` and the study's
connected ambient, it excludes the rows that are separable, countable dense homogeneous and not
homogeneous. The proof body is a draft for the separate prose and checking passes. No literature
attribution is given, since none has been checked.
