---
name: Compact clopen bases for Good’s ordinal space
kind: general
status: lean
lean: TopologyByExample.GoodDowker.ordinal_compact_bases
references:
- {source: good-1996-dowker-manifolds, locator: "the rigid-limit construction and Example 2.1, p. 3"}
---
## Statement

Assume [club guessing with cofinal intersections](../axioms/club-guessing-star.md).
The recursively constructed sets $B_\alpha(k)$ ($k \in \mathbb{N}$) of
[Good’s ordinal Dowker space](good-ordinal-dowker.md) form a countable
compact clopen neighbourhood base at each point $\alpha < \omega_1$.

## Proof

For each $\alpha < \omega_1$, the sets $B_\alpha(k)$ decrease as $k$ increases.
Each point $\beta \in B_\alpha(k)$ either equals $\alpha$ (with
$B_\alpha(k)$ itself as a basic neighbourhood) or belongs to a piece
$K_{\alpha, j} = B_{r_\alpha(j+1)}(m) \subseteq B_\alpha(k)$, which by
recursion is open and contains a basic neighbourhood of $\beta$. Hence every
$B_\alpha(k)$ is open, and $\{B_\alpha(k) : k \in \mathbb{N}\}$ is a countable
open neighbourhood base at $\alpha$.

We prove compactness of $B_\alpha(k)$ by transfinite induction on $\alpha$.
If $\alpha$ is not a limit ordinal, $B_\alpha(k) = \{\alpha\}$ is finite and
hence compact. If $\alpha$ is a nonzero limit ordinal, let $\mathcal{U}$ be an
open cover of $B_\alpha(k)$. Some $U \in \mathcal{U}$ contains $\alpha$, and
therefore contains $B_\alpha(k')$ for some $k' \ge k$. The remaining points of
$B_\alpha(k) \setminus B_\alpha(k')$ are covered by the finitely many pieces
$K_{\alpha, j}$ with $k \le j < k'$ and $\ell(r_\alpha(j+1)) + 1 = \ell(\alpha)$,
each of which is compact by the induction hypothesis. Thus $\mathcal{U}$ has a
finite subcover, so $B_\alpha(k)$ is compact.

Finally, because ordinal initial segments separate points (the space is
Hausdorff), every compact set $B_\alpha(k)$ is also closed, hence clopen.
$\blacksquare$
