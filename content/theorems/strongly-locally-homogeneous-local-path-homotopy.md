---
name: 'Local homotopy of parallel paths by moving the basepoint'
kind: implication
hypotheses: [strongly-locally-homogeneous, semilocally-simply-connected]
conclusion: local-path-homotopy
status: lean
lean: TopologyByExample.CWComplexes.SemilocallySimple.of_stronglyLocallyHomogeneous
---
## Statement

A [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space that is [semilocally simply connected](../properties/semilocally-simply-connected.md)
has [local homotopy of parallel paths](../properties/local-path-homotopy.md).

## Proof

At $x$, choose a neighbourhood $U$ in which loops based at $x$
contract in the whole space. Choose a basic open neighbourhood
$V\subseteq U$ of $x$ on which homeomorphisms fixing $X\setminus V$
pointwise act transitively. For any loop in $V$ based at $a$, take such a
homeomorphism sending $a$ to $x$. It preserves $V$ because it fixes
the complement pointwise. Contract the resulting loop and apply
the inverse homeomorphism. This contracts the original loop while
fixing $a$. Applying this to one path followed by the reverse of
a parallel path gives the desired homotopy. $\blacksquare$
