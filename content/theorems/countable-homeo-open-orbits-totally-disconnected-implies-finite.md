---
name: Totally disconnected spaces with open orbits and countably many homeomorphisms are finite
kind: implication
hypotheses: [countable-homeomorphism-group, open-orbits, totally-disconnected]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.finite_of_countableHomeo_openOrbits_totallyDisconnected
---
## Statement

Every [totally disconnected](../properties/totally-disconnected.md) space with
[open orbits](../properties/open-orbits.md) and a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md)
is [finite](../properties/finite.md).

## Proof

Even without total disconnectedness, the space has only finitely many
components, all clopen. Indeed, there are
[only finitely many orbits](countable-homeo-open-orbits-implies-finitely-many-orbits.md).
Each is clopen, since its complement is a union of open orbits. Hence
every component lies in a single orbit.

Fix an orbit $Y$. It is homogeneous, since homeomorphisms of the whole
space preserve $Y$ and act transitively on it. It has only countably
many homeomorphisms since each extends by the identity off $Y$. Thus $Y$
is [countable](homogeneous-countable-homeo-implies-countable.md) and
every [clopen cover](countable-homeomorphism-group-homogeneous-hfpp-implies-connected.md)
of $Y$ has a finite subcover.

Enumerate $Y$ as $y_0,y_1,\ldots$, allowing repetitions. If every
nonempty clopen subset of $Y$ were disconnected, we could start with
$U_0=Y$ and at each step split $U_n$ into two nonempty clopen sets,
taking for $U_{n+1}$ a part missing $y_n$. The complements would form
an increasing clopen cover with no finite subcover.

So some nonempty clopen subset is connected. It is a component, since
no connected set meets both it and its complement. By homogeneity every
component of $Y$ is clopen. These components cover $Y$ disjointly, so
the finite subcover property makes them finite in number.

Under total disconnectedness each component is a singleton, giving
the result. $\blacksquare$
