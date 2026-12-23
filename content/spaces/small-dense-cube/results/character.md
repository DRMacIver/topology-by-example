---
name: Character at each point
order: 1
status: lean
lean: TopologyByExample.SmallDenseCube.localCharacter_eq
---
## Statement

Each point of the [dense subspace](../index.md) has character $2^{\mathfrak c}$.

## Proof

Let $f\in D$. The traces of the basic cylinders about $f$ give a local base of size at most $|C|=2^{\mathfrak c}$. Conversely, inside each member of a local base at $f$ choose the trace of a basic cylinder about $f$. Suppose that some coordinate $s\in C$ is absent from the support of every chosen cylinder. Then each chosen cylinder meets the open set of the points whose value at $s$ differs from $f(s)$. By [density](finite-patterns.md) the intersection contains a point of $D$. So no member of the local base lies in the neighbourhood $\{g\in D:g(s)=f(s)\}$ of $f$, a contradiction.

Thus the finite supports cover all $2^{\mathfrak c}$ coordinates, which requires at least $2^{\mathfrak c}$ members. $\blacksquare$
