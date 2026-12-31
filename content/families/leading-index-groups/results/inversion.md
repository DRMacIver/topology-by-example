---
name: 'Inversion is discontinuous when no point is isolated'
order: 7
status: lean
lean: TopologyByExample.Alpha.Leading.discontinuous_neg
---
## Statement

If $G$ has no isolated points, inversion $a\mapsto -a$ is discontinuous.

## Proof

The neighbourhood $N(0,X)$ consists of zero and the vectors whose
first nonzero entry is positive. If inversion were continuous, its
negative would also be a neighbourhood of zero. Their intersection
is $\{0\}$, contradicting the absence of isolated points. $\blacksquare$
