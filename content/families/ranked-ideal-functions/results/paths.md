---
name: 'Paths with finite support at positive times'
order: 14
status: lean
lean: TopologyByExample.SparseCube.Model.path_cylinder
---
## Statement

Suppose $G$ is path connected. In difference coordinates, every
nonempty cylinder restricting finitely many coordinates to path
connected sets is path connected.

## Proof

We join each point to one of finite support by a path of finite
support at each positive time. Choose a point $z$ of finite support in the cylinder by setting
unrestricted coordinates to zero. To join $x$ to $z$, take paths
in each coordinate, staying within the restrictions and using zero
paths outside the union of the supports. Enumerate the active
coordinates without repetition by natural numbers. Use the time
parameter $\min(1,(n+1)t)$ for coordinate $n$.

At $t=0$ the resulting tuple is $x$. For $t>0$ all but finitely
many coordinates have reached their endpoints. The tuple therefore
has finite support and belongs to the space by the
[coordinate description](coordinates.md). Continuity follows
coordinatewise. Paths through $z$ join any two points. $\blacksquare$
