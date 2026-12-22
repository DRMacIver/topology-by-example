---
name: An open subgroup with a totally disconnected kernel and no small subgroups in the quotient
kind: general
status: lean
lean: TopologyByExample.LocalGroup.exists_open_normalizer
concerns:
  properties: [locally-compact, t2, first-countable, admits-topological-group-structure, totally-disconnected]
  spaces: [hilbert-cube]
---
## Statement

Let $G$ be a [first-countable](../properties/first-countable.md)
[locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) topological group with no closed copy
of the [Hilbert cube](../spaces/hilbert-cube/index.md).
There is a compact [totally disconnected](../properties/totally-disconnected.md)
subgroup $N$ whose normaliser $A=\{g:gNg^{-1}=N\}$ is open and
whose quotient $A/N$ has no small subgroups. This means that some
identity neighbourhood in $A/N$ contains only the trivial subgroup.

## Proof

Take a [compact subgroup](locally-compact-group-compact-trap.md)
$H$ and an identity neighbourhood $U$ such that every $x$ with all
nonnegative powers in $U$ belongs to $H$. Since $H$ contains no closed
Hilbert cube, it has a
[totally disconnected closed subgroup detected by powers](compact-group-totally-disconnected-power-kernels.md)
$N\subseteq\operatorname{int}U$. Choose an open neighbourhood $W$ of
$N$ in $G$, contained in $U$, witnessing this property inside $H$.
If $x\in G$ has all powers in $W$, then $x\in H$ by the choice of
$U$ and hence $x\in N$.

By compactness of $N$ and continuity of conjugation, $gNg^{-1}\subseteq W$
for all $g$ sufficiently close to $1$. All powers of each element of
this conjugate remain in $W$, so $gNg^{-1}\subseteq N$. Requiring
the same of $g^{-1}$ gives equality. The normaliser thus contains a
neighbourhood of $1$ and is open.

By compactness again, choose an open identity neighbourhood $V$ in $A$
with $VN\subseteq W$. Its image in $A/N$ is open. If all powers of
$xN$ lie in that image then all powers of $x$ lie in $VN$, so $x\in N$.
This proves the assertion. $\blacksquare$
