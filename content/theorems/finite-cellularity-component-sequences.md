---
name: "Sequences converging to an entire component"
kind: general
concerns: {properties: [countably-many-regular-open-sets, countable-pi-weight]}
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.component_sequence
---
## Statement

Suppose $X$ has [countable $\pi$-weight](../properties/countable-pi-weight.md)
and [countably many regular open sets](../properties/countably-many-regular-open-sets.md).
Each irreducible component $Z$ contains a sequence converging to every
point of $Z$.

## Proof

There are only [finitely many irreducible components](finite-regular-open-algebra.md).
The complement $W$ of the union of the components other than $Z$ is
open and contained in $Z$. It is nonempty, since otherwise irreducibility
would put $Z$ inside one of the other components. As a nonempty
relatively open subset of $Z$, it is dense there.

Take a countable $\pi$-base for $X$ and number its members that meet
$Z$. Every open set meeting $Z$ meets $W$, so it contains one of these
numbered members. Choose $z_n$ in $Z$ and in every member numbered at
most $n$. This is possible by irreducibility. Each neighbourhood of
each point in $Z$ contains some numbered member, hence contains all
sufficiently late terms. $\blacksquare$
