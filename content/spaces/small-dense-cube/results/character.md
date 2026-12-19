---
name: Character at each point
order: 1
status: lean
lean: TopologyByExample.SmallDenseCube.localCharacter_eq
---
## Statement

Each point of the [dense subspace](../index.md) has character $2^{\mathfrak c}$.

## Proof

Let $x\in D$. The traces of the basic cylinders about $x$ give a local
base of size at most $2^{\mathfrak c}$. Conversely, inside each member
of any local base at $x$ choose the trace of a basic cylinder about $x$.
If some coordinate were absent from every chosen support, each such
cylinder would meet the open set where that coordinate differs from
its value at $x$. The intersection would meet $D$ by density. No member
of the base could then lie in the neighbourhood fixing that coordinate.

Thus the finite supports cover all $2^{\mathfrak c}$ coordinates, which
requires at least $2^{\mathfrak c}$ members. $\blacksquare$
