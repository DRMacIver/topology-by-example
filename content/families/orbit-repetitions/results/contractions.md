---
name: 'Contractions and sphere maps'
status: lean
lean: TopologyByExample.OrbitRepetition.contractions
order: 12
---
## Statement

Each of contractibility and semilocal contractibility of $R(X)$ is
equivalent to contractibility of $X$. Weak contractibility of $R(X)$
is equivalent to weak contractibility of $X$.

## Proof

*From a contractible factor.* Choose $z\in R(X)$ by
[nonemptiness](../values/nonempty.md). Each projection $p_i$ is
homotopic to the constant $z_i$ by contracting $X$ and following a
path to $z_i$. Such paths exist because
[contractibility implies path connectedness](../../../theorems/contractible-implies-path-connected.md).
The [coordinate criterion](homotopy.md) contracts $R(X)$ to $z$,
which also contracts each neighbourhood in $R(X)$.

*To a contractible factor.* Assume even just
[semilocal contractibility](../../../properties/semilocally-contractible.md)
of $R(X)$. Choose a neighbourhood whose inclusion is nullhomotopic.
It contains a [whole coordinate line](free-coordinate.md). Restrict
the homotopy to that line and project to its varying coordinate.
The result contracts the identity of $X$.

*From a weakly contractible factor.* For any map of a sphere into
$R(X)$ each coordinate map is nullhomotopic. The zero-dimensional
case of [weak contractibility](../../../properties/weakly-contractible.md)
gives paths in $X$, so again we can end at the prescribed values
$z_i$. Apply the coordinate criterion.

*To a weakly contractible factor.* Map a sphere into $X$, then into
a coordinate line. Project a nullhomotopy back to $X$. $\blacksquare$
