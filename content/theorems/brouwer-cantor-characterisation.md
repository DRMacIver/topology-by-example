---
name: Brouwer's characterisation of the Cantor set
kind: characterisation
hypotheses: [compact, zero-dimensional, second-countable, t1, ~has-isolated-point, ~empty-space-property]
spaces: [cantor-set]
status: lean
lean: TopologyByExample.Characterisations.brouwer_cantorSet
---
## Statement

Every nonempty [compact](../properties/compact.md) [zero-dimensional](../properties/zero-dimensional.md) [second-countable](../properties/second-countable.md) [$T_1$](../properties/t1.md) space with [no isolated points](../properties/has-isolated-point.md) is homeomorphic to the [Cantor set](../spaces/cantor-set/index.md).

## Proof

A clopen base and the $T_1$ property give regularity, so second countability
gives a compatible metric. Start with the partition consisting of $X$ alone.

At stage $n\ge 1$, partition each current piece into finitely many nonempty
clopen sets of diameter less than $2^{-n}$. To do so, take a finite subcover
by clopen sets of this diameter inside the piece, subtract the earlier sets
from each successive set, and discard empty differences.

Choose $k_n\ge 1$ so that $2^{k_n}$ is at least the largest number of new
sets in any one piece. Split sets further until each old piece has exactly
$2^{k_n}$ children. This is possible because every nonempty clopen set
contains two distinct points, which a clopen set separates. Further splits
preserve the diameter bound.

Label the children of each piece bijectively by binary words of length
$k_n$. An infinite binary sequence, read in successive blocks of these
lengths, determines nested nonempty compact sets with diameters tending
to zero. Their intersection consists of one point, and each point determines
exactly one sequence. Agreement through block $n$ places both points in a
set of diameter less than $2^{-n}$. Hence this bijection from Cantor space
to $X$ is continuous, and compactness makes it a homeomorphism. $\blacksquare$
