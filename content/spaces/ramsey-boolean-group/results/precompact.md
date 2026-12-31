---
name: Precompactness
status: lean
lean: TopologyByExample.Alpha.RamseyGroup.precompact
order: 6
---
## Statement

Finitely many translates of each neighbourhood of zero cover the group.

## Proof

Given a neighbourhood $U$ of zero take a finite set of characters
whose common kernel is contained in $U$. Only finitely many patterns
of values on these characters occur. Choose one point $g$ for each
realised pattern. Every $x$ has the pattern of some chosen $g$,
so $x-g$ is in the common kernel and $x\in g+U$. $\blacksquare$
