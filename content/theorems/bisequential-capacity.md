---
name: 'First covering times for $\aleph_1$ compact covers'
kind: general
concerns:
  properties: [k-lindelof]
axioms: [pfa]
status: lean
lean: TopologyByExample.CoverGames.kCover_capacity
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Let $X$ be
[$k$-Lindelöf](../properties/k-lindelof.md). For each
$\alpha<\omega_1$ let $(U_{\alpha,n})_{n\in\mathbb N}$ be a sequence
of open sets such that every compact $K\subseteq X$ is contained in
some $U_{\alpha,n}$. Write
$$t_K(\alpha)=\min\{n:K\subseteq U_{\alpha,n}\}.$$
There is a countable ordinal $\delta$ such that no $t_K$ is
finite-to-one on $\delta$.

## Proof

Suppose otherwise. For each $\delta<\omega_1$ choose $K_\delta$
witnessing the failure and put
$$f_\delta(n)=|\{\alpha<\delta:t_{K_\delta}(\alpha)\le n\}|.$$
By [Martin's axiom at $\aleph_1$](pfa-implies-ma-aleph-one.md) the
[bounding number exceeds $\aleph_1$](martins-axiom-aleph-one-implies-not-bounding-number-aleph-one.md).
Thus some $g$ eventually dominates every $f_\delta$. For each
$\delta$ we can make this a pointwise bound by replacing $g$ by
its maximum with a constant. A single constant works for uncountably
many $\delta$. Increase $g$ accordingly.

Take all open sets of the form
$$\bigcap_{\alpha\in F}U_{\alpha,n},\qquad
F\subseteq\omega_1,\quad g(n)<|F|<\aleph_0.$$
Every compact $K$ lies in such a set, since some value $n$ of
$t_K$ occurs uncountably often.

Given countably many of these sets, choose one representation
of each. Choose $\delta$ above all the ordinals used, with
$f_\delta\le g$ pointwise. None of the chosen sets contains
$K_\delta$, for otherwise $f_\delta(n)\ge |F|>g(n)$.
In particular none of the intersections equals $X$. We have
a $k$-cover with no countable $k$-subcover, a contradiction.
$\blacksquare$
