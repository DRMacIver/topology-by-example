---
name: Quasi-sober T₁ nodec spaces are punctiform
kind: implication
hypotheses: [nodec, quasi-sober, t1]
conclusion: punctiform
status: lean
lean: TopologyByExample.NodecSpace.punctiform
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md)
[$T_1$](../properties/t1.md) [nodec](../properties/nodec.md)
space is [punctiform](../properties/punctiform.md).

## Proof

Every compact connected subset is
[indiscrete](nodec-quasi-sober-r0-compact-connected.md), since
$T_1$ implies $R_0$. As all singletons are closed, such a set
has at most one point. $\blacksquare$
