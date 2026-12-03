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

Write $L$ for the inverse limit and $\pi_n : L \to X_n$ for its projections.
Let $A, B \subseteq L$ be compact and connected, and put
$$
S_n = \pi_n(A) \cap \pi_n(B).
$$
For each $n$, the images $\pi_n(A)$ and $\pi_n(B)$ are compact and connected
subsets of the Hausdorff space $X_n$, so their intersection $S_n$ is compact
(being closed in $\pi_n(A)$) and connected (by hereditary unicoherence of
$X_n$). The bonding maps send $S_{n+1}$ into $S_n$, so the sets $S_n$ form a
restricted inverse sequence. Because compact subsets of an inverse limit are
[determined by their coordinate images](compact-subsets-inverse-limit-projections.md),
$$
A \cap B = \{x \in L : \pi_n(x) \in S_n \text{ for every } n\}.
$$
Thus $A \cap B$ is the continuous image of the restricted inverse limit under
coordinate inclusion into $L$.

If some $S_n$ is empty, then $A \cap B$ is empty (hence connected). Otherwise,
all the $S_n$ are nonempty compact connected Hausdorff spaces, whose inverse
limit is [connected](sequential-inverse-limit-connected.md), so its continuous
image $A \cap B$ is connected. $\blacksquare$
