---
name: 'Three possible sets of joint profiles'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Profile.alternatives
---
## Statement

There are only three possibilities for the set of [joint profiles](transversal-spectrum.md)
of the five $\alpha$-properties and the two transversal dichotomies.

* The [nine unconditional profiles](transversal-nine-profiles.md).
* All rows of the [table of eleven](transversal-eleven-profiles.md)
  except the second.
* The entire table.

## Proof

The only rows absent from the first list are rows 2 and 3.
[Counting by two existence questions](transversal-spectrum.md)
shows that row 2 forces row 3. Indeed, the countable power of any
space witnessing row 2 witnesses row 3. Thus row 3 alone or both
may be added to the nine, giving the other two lists. $\blacksquare$

The [same seven cardinal values](transversal-reading-matched.md)
are compatible with each of the three counts. Even the case of
ten profiles can occur at [two different values of the bounding number](alpha-hitting-models.md).
