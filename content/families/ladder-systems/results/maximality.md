---
name: 'A test for pseudocompactness'
order: 18
status: lean
lean: TopologyByExample.LadderSystems.Data.pseudocompact_iff
---
## Statement

The ladder system space is pseudocompact if and only if the
system is *maximal*, meaning that every infinite subset of $N$
meets some ladder in infinitely many nodes.

## Proof

*Sufficiency.* Suppose a continuous function $f:X\to\mathbb R$
is unbounded above. By [density](dense.md) choose nodes $u_n$
satisfying $f(u_n)>n$. The set of these nodes is infinite.
On each ladder $f$ is bounded since the ladder with its tip
is [compact](compact.md). Thus each ladder contains only
finitely many of the chosen nodes, contradicting maximality.
Applying the same argument to $-f$ bounds $f$ below.

*Necessity.* If the system fails the stated test, take distinct
nodes $u_n$ from an infinite set meeting each ladder only finitely
often. Give $u_n$ the value $n$ and every other point the value
zero. This function is continuous since each tip has an entire
neighbourhood on which it vanishes, but it is unbounded. $\blacksquare$
