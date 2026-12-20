---
name: Compact generation implies pseudoradiality at cardinality $\aleph_1$
kind: implication
hypotheses: [k2-space, cardinality-aleph-one]
conclusion: pseudoradial
status: lean
lean: TopologyByExample.SequenceLimits.pseudo_of_compactlyGenerated
---
## Statement

Every [compactly generated](../properties/k2-space.md) space $X$ of
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md) is
[pseudoradial](../properties/pseudoradial.md).

## Proof

Let $A$ be radially closed in $X$. Take a continuous map $f:K\to X$
from a compact Hausdorff space, and fix $t\in\overline{f^{-1}(A)}$.
We show that $f(t)\in A$. Enumerate $X$ as $(x_\alpha)_{\alpha<\omega_1}$.

*Countable intersections.* Given closed neighbourhoods $C_n$ of $t$,
choose $u_n\in f^{-1}(A)\cap\bigcap_{i\le n}C_i$. We show that
$f^{-1}(A)$ meets $\bigcap_n C_n$.

Recursively choose infinite sets $S_\alpha\subseteq\mathbb N$ such
that $S_\alpha\setminus S_\beta$ is finite for every $\beta<\alpha$.
At stage $\alpha$ start with an infinite set $T$ satisfying these
requirements. At the first stage take $\mathbb N$. Otherwise list
the earlier sets with repetitions and pick strictly increasing
integers from successive finite intersections. Each such intersection
contains all but finitely many elements of the set with largest index
among those intersected.

If $(f(u_n))_{n\in T}$ converges to $x_\alpha$, put $S_\alpha=T$.
Otherwise choose a neighbourhood of $x_\alpha$ missed by infinitely
many terms, and let $S_\alpha$ consist of their indices in $T$.

For each $\alpha$ the cluster points of $(u_n)_{n\in S_\alpha}$
form a nonempty closed subset of $K$ by compactness. These sets
decrease, so take a common point $z$. Each $C_n$ contains $z$
by eventual membership. Write $f(z)=x_\alpha$. Continuity makes
$x_\alpha$ a cluster point of $(f(u_n))_{n\in S_\alpha}$, so the
alternative of missing a neighbourhood was impossible at stage
$\alpha$. Thus this subsequence converges to $f(z)$, giving $f(z)\in A$.

*Convergence to $f(t)$.* For each $\beta$ such that some open
neighbourhood of $f(t)$ omits $x_\beta$, choose a closed neighbourhood
$N_\beta$ of $t$ whose image omits $x_\beta$, using continuity and
regularity of $K$. Put $N_\beta=K$ in the remaining cases. For each
$\alpha<\omega_1$ the first part, listing the sets with repetitions,
gives
$$
v_\alpha\in f^{-1}(A)\cap\bigcap_{\beta\le\alpha}N_\beta.
$$
For an open neighbourhood $U$ of $f(t)$, the complements of the
$N_\beta$ cover the compact set $K\setminus f^{-1}(U)$. The indices
of a finite subcover are bounded below $\omega_1$, so $f(v_\alpha)$
eventually belongs to $U$. Radial closedness gives $f(t)\in A$.
Hence $f^{-1}(A)$ is closed for every such map, and compact generation
makes $A$ closed. $\blacksquare$
