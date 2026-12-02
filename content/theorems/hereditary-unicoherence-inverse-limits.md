---
name: Hereditary unicoherence of inverse limits
kind: general
status: lean
lean: TopologyByExample.SequentialInverseLimit.hereditarilyUnicoherentSpace
references:
- source: nadler-continuum-theory
  locator: 10.34, pp. 180–181
---
## Statement

A space is *hereditarily unicoherent* if the intersection of any two compact
connected subsets is connected. The empty set counts as connected.
If every space in a sequential inverse system of Hausdorff spaces is
hereditarily unicoherent, its inverse limit is hereditarily unicoherent.

## Proof

Write $L$ for the inverse limit and $\pi_n:L\to X_n$ for its projections.
Let $A,B\subseteq L$ be compact and connected. Put
$$S_n=\pi_n(A)\cap\pi_n(B).$$
Each $S_n$ is compact and connected. The bonding maps send $S_{n+1}$ into
$S_n$, so these sets form a restricted inverse system. Compact subsets are
[determined by their coordinate images](compact-subsets-inverse-limit-projections.md),
which gives
$$A\cap B=\{x\in L:\pi_n(x)\in S_n\text{ for every }n\}.$$
This set is the image of the restricted inverse limit under its continuous
inclusion into $L$.
If some $S_n$ is empty, the intersection is empty. Otherwise all the $S_n$
are nonempty compact connected Hausdorff spaces, whose inverse limit is
[connected](sequential-inverse-limit-connected.md). $\blacksquare$
