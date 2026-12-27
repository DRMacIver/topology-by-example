---
name: 'Countable group actions in a totally disconnected open set'
kind: general
concerns: {properties: [locally-compact, second-countable, totally-disconnected, nontrivial-point-stabilizers]}
status: lean
lean: TopologyByExample.exists_injective_action_of_open_totallyDisconnected
---
## Statement

Suppose $X$ is locally compact, second countable and Hausdorff. Let
$U$ be a nonempty totally disconnected open subspace with no isolated
points. Given a finite $S\subseteq X$ and a countable group $G$, there
is a faithful action of $G$ on $X$ by homeomorphisms fixing every
point of $S\cup(X\setminus U)$.

## Proof

The open set $U\setminus S$ is nonempty, since a nonempty finite
open set would give an isolated point. A locally compact totally
disconnected Hausdorff space is
[zero-dimensional](t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional.md),
so it has a [basis of compact open sets](zero-dimensional-locally-compact-implies-compact-open-basis.md).
Choose such a nonempty set $W$ inside $U\setminus S$. This $W$ is
clopen in $X$, second countable and without isolated points.
By [Brouwer's theorem](brouwer-cantor-characterisation.md) it is a Cantor space.

The set $G\times\mathbb N$ is countably infinite, so we can view
$W$ as the product of copies of $\{0,1\}$ indexed by $G\times\mathbb N$.
Define
$$
 (g\cdot a)(h,n)=a(g^{-1}h,n).
$$
These coordinate permutations are homeomorphisms. They form a faithful
action since moving a single nonzero bit from $(1,0)$ records $g$.
Extend each homeomorphism by the identity off $W$. The two parts
are clopen and the extensions respect composition. $\blacksquare$
