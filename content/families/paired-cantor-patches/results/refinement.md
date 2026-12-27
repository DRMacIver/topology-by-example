---
name: 'Clopen refinements from countably many exceptional codes'
order: 18
status: lean
lean: TopologyByExample.TwinPatches.System.clopen_cover
---
## Statement

Let $F_n$ be closed in $X$ with $\bigcap_n F_n=\varnothing$.
If $B=\bigcap_n\overline{p[F_n]}$ is countable, $X$ has a countable
cover by clopen sets each missing some $F_n$.

## Proof

The preimage of $B$ is countable. At each of its points choose
one $F_n$ missing the point and then a [clopen cut](sheets.md)
disjoint from that $F_n$. For any other point the code lies
outside some $\overline{p[F_n]}$, so a cylinder about the code
avoids $p[F_n]$. Add all cylinder preimages missing some $F_n$.
There are only countably many finite binary strings. $\blacksquare$
