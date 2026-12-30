---
name: Composition of homeomorphisms is discontinuous in the compact-open topology
status: lean
lean: TopologyByExample.BranchHedgehog.composition_fails
---
## Statement

Give the homeomorphism group of the
[hedgehog with branch-dependent neighbourhoods](../index.md) the
compact-open topology. Composition of homeomorphisms is discontinuous
at the pair of identity maps.

## Proof

Write $d$ for the branch $0,1,2,\ldots$ and $c_i$ for the
branch with constant digit $i$. For a branch $h$ let $h\!\upharpoonright n$
be the word formed by its first $n$ digits. Use three moving arms
$$
A=[i+1],\qquad B=c_i\!\upharpoonright k,\qquad
C=d\!\upharpoonright n.
$$
Here and below eventual statements mean that the assertion
holds for all sufficiently large $i$, then all sufficiently
large $k$ depending on $i$, then all sufficiently large $n$
depending on $i,k$. This order of choices specifies a filter on triples. In particular
the words are eventually distinct, and each eventually avoids
any fixed finite set of words.

Let $f$ [exchange](../finitely-many-orbits.md) $A$ and $B$,
and let $g$ exchange $B$ and $C$, preserving heights. We
show that both tend to the identity.

Fix a compact set $K$ inside an open set $U$. If $K$ misses
the root then finitely many punctured arms cover it. Both
maps eventually fix $K$. Suppose now that $K$ contains the
root. By [radial contraction](../contractible.md) and
compactness of the time interval, there is a neighbourhood
$V$ of the root such that each segment from the root to a
point of $V$ lies in $U$.

The tips of $A$ converge to the root, since each coordinate
eventually vanishes. The tips of $B$ also converge to the
root with this order of choices. Indeed, for all but
finitely many branches the
[tail of the sequence of tips](compact-character.md)
lies in $V$. Thus $A$ and $B$ are eventually both contained
in $U$. This proves the claim for $f$ and handles the part
of $g$ moving $C$ to $B$.

For fixed $i$, as $k$ grows the tip of $B$ eventually lies
outside $K$, by the same [escape calculation](compact-character.md).
Fix such $i,k$. The heights of points of $K$ on $B$ have
an upper bound $t<1$, by compactness. The threshold heights
on $C$ are
$$
r_n=\frac{e(C)}{e(C)+1}
$$
since $d$ is the identity. They tend to one as $n$ increases,
by injectivity of $e$. Yet $a_C(r_n)$ tends to the root.
Its $q_d$ coordinate is zero, and every other coordinate
eventually vanishes. Eventually $r_n\geq t$ and $a_C(r_n)\in V$.
Thus $g$ sends the part of $K$ on $B$ into $U$ as well.

Finally the tips of the arms $[i+1]$, together with the root,
form a compact set contained in $\{q_d<1\}$. For each triple
of indices $g\circ f$ sends the tip of $A$ to that of $C$,
where $q_d=1$. Thus the composites fail the same compact-open
test for every triple. $\blacksquare$

Both families in this proof consist of exchanges of two arms, so
composition is already discontinuous along involutions.
