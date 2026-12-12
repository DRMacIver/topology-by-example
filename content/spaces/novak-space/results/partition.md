---
name: A partition of the Stone–Čech remainder
status: lean
lean: TopologyByExample.NovakSpace.partition_selection
---
## Statement

Let $D$ be the principal ultrafilters, $P$ the points selected in the
construction of Novák's space and $Q = \beta\mathbb N \setminus (D \cup P)$.
There are bijections $S \mapsto x_S$ and $S \mapsto y_S$ from the family
of countably infinite subsets of $\beta\mathbb N$ onto $P$ and $Q$,
respectively, such that both points lie in $\overline S \setminus S$.

## Proof

For $x_S$ take the point selected at the stage corresponding to $S$.
These points are distinct by construction and exhaust $P$.

Let $f$ be the involution used in the construction. Then
$S \mapsto f(x_{f[S]})$ is an injection into $Q$, since $f[P]$ is disjoint
from $P$. The image point lies in $\overline S \setminus S$ because $f$ is
a homeomorphism and $f^2$ is the identity.

For an injection the other way, send $q \in Q$ to $D \cup \{f(q)\}$.
The extra point is nonprincipal, so one can recover $q$ from this set.
Its closure contains $q$ by density of $D$, and it omits $q$ since $f$
has no fixed points.

The Schröder–Bernstein construction gives a bijection using only pairs from
these injections. Indeed, start with the sets outside the range of the
second injection and close that family under the composite of the first
injection followed by the second. Use the first injection on this family
and the inverse of the second elsewhere. Both choices give a point in
$\overline S \setminus S$. $\blacksquare$
