---
property: finitely-many-orbits
value: false
when: [oscillating]
status: lean
lean: TopologyByExample.CWZeroExtension.orbits
lean_proof: "fun h ↦ h_oscillating ((TopologyByExample.CWZeroExtension.orbits m s o).mp h)"
---
The [cylinder $C$](../../../spaces/oscillating-cylinder/index.md)
remains connected after removing any one point. Removing a point above
the base leaves an image of the square minus one point, since the attaching
map is surjective. After removing a base point the connected positive-height
part is still dense.

Suppose a homeomorphism $h$ of $Z$ sends a point of $C\setminus\{p\}$
to a point of $C\setminus\{p\}$. The connected set
$h(C)\setminus\{p\}$ meets this punctured summand, which is both open
and closed in $Z\setminus\{p\}$. Hence $h(C)\subseteq C$, and applying
the same argument to $h^{-1}$ gives equality. Thus the
[infinitely many orbits](../../../spaces/oscillating-cylinder/finitely-many-orbits.md)
in $C$ which miss $p$ remain distinct in $Z$. $\blacksquare$
