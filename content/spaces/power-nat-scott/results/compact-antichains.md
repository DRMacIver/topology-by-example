---
name: Compact Cantor antichains below a sequence converging to every point
status: lean
lean: TopologyByExample.PowerNatScottSpace.compact_antichains
---
## Statement

In the [Scott topology on the power set of $\mathbb N$](../index.md),
the sets $p_n=\mathbb N\setminus\{n\}$ are pairwise incomparable,
bounded above and converge to every point. There are compact antichains
$A_n\subseteq\downarrow p_n$, each homeomorphic to
[Cantor space](../../cantor-set/index.md) and of cardinality
$2^{\aleph_0}$, such that every nonempty open set contains $A_n$
for all sufficiently large $n$.

## Proof

For $i\ne j$ we have $j\in p_i\setminus p_j$. The whole set
$\mathbb N$ bounds the sequence. Every nonempty open set $V$ contains
$\uparrow F$ for some finite $F\subseteq\mathbb N$. For all sufficiently
large $n$ we have $F\subseteq\{k:k<n\}\subseteq p_n$, so every such
$V$ contains a tail.

For $f\in\{0,1\}^{\mathbb N}$ put
$$
B_n(f)=\{j:j<n\}\cup\{n+1+2k+f(k): k\in\mathbb N\},\qquad
A_n=\{B_n(f): f\in\{0,1\}^{\mathbb N}\}.
$$
Each set $B_n(f)$ omits $n$ and contains exactly one member of each
pair $\{n+1+2k,n+2+2k\}$. Inclusion between two such sets forces the
same choices throughout. Thus $A_n$ is an antichain of cardinality
$2^{\aleph_0}$ below $p_n$.

The map $B_n$ is continuous, since membership of its value in a
basic open set depends on finitely many choices. Conversely, prescribing
$f(k)=b$ amounts to requiring $n+1+2k+b\in B_n(f)$, an open condition.
Hence the map is a homeomorphism onto its image, which is compact.
For $V$ and $F$ as above, once every member of $F$ is below $n$,
the entire antichain lies in $\uparrow F\subseteq V$. $\blacksquare$

Such a [choice independent of the open set](../../../theorems/scott-uniform-cantor-antichains.md)
is possible in every first-countable locally compact Scott dcpo
where each nonempty open set contains an uncountable compact
antichain below each sufficiently late term.
