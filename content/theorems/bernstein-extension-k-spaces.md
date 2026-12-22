---
name: Compactly generated Bernstein extensions
kind: transfer
operator: bernstein-extension
lean_universe: shared
conditions: [arg2.nonempty]
clauses:
  - [~arg1.t1, ~result.k1-space, arg1.k1-space]
  - [~arg1.t1, ~result.k1-space, arg2.k1-space]
  - [~arg1.t1, ~arg1.k1-space, ~arg2.k1-space, result.k1-space]
  - [~arg1.t1, ~result.k2-space, arg1.k2-space]
  - [~arg1.t1, ~result.k2-space, arg2.k2-space]
  - [~arg1.t1, ~arg1.k2-space, ~arg2.k2-space, result.k2-space]
status: lean
lean: TopologyByExample.BernsteinExtension.compactlyCoherentSpace_iff
lean_proof: >-
  ⟨fun t h ↦ let _ := t; (TopologyByExample.BernsteinExtension.compactlyCoherentSpace_iff.mp h).1,
  fun t h ↦ let _ := t; (TopologyByExample.BernsteinExtension.compactlyCoherentSpace_iff.mp h).2,
  fun t h k ↦ let _ := t; TopologyByExample.BernsteinExtension.compactlyCoherentSpace_iff.mpr ⟨h, k⟩,
  fun t h ↦ let _ := t; (TopologyByExample.BernsteinExtension.compactlyGeneratedSpace_iff.mp h).1,
  fun t h ↦ let _ := t; (TopologyByExample.BernsteinExtension.compactlyGeneratedSpace_iff.mp h).2,
  fun t h k ↦ let _ := t; TopologyByExample.BernsteinExtension.compactlyGeneratedSpace_iff.mpr ⟨h, k⟩⟩
---
## Statement

Let $X$ be [$T_1$](../properties/t1.md) and let $N$ be nonempty. The [Bernstein extension](../operators/bernstein-extension.md) $\mathcal B(X,N)$ is a [$k_1$-space](../properties/k1-space.md) if and only if $X$ and $N$ are, and it is a [$k_2$-space](../properties/k2-space.md) if and only if $X$ and $N$ are.

## Proof

*Closed subspaces.* The space $X$ and the copies of $N$ are closed subspaces of the extension, and both properties [pass to closed
subspaces](closed-subspace-k1.md). For $k_2$-spaces let $A$ be closed in a $k_2$-space $Y$, and let $S\subseteq A$ be such that
$h^{-1}(S)$ is closed for every continuous map $h$ from a compact Hausdorff space to $A$. For a continuous map $h\colon K\to Y$ with
$K$ compact Hausdorff, the set $h^{-1}(A)$ is closed in $K$, so it is compact Hausdorff. Hence $h^{-1}(S)$ is closed in
$h^{-1}(A)$, and in $K$. So $S$ is closed in $Y$.

*Test sets.* Now let $X$ and $N$ both be $k_1$-spaces, or both be $k_2$-spaces. Let $B$ be a subset of the extension such that
$B\cap K$ is open in $K$ for all compact sets $K$ in the first case, and $h^{-1}(B)$ is open for all continuous maps $h$ from compact
Hausdorff spaces to the extension in the second case. We show that $B$ is open. If $h\colon Z\to\mathcal B(X,N)$ is continuous, then
$h^{-1}(B)$ satisfies the same condition in $Z$. So $h^{-1}(B)$ is open if $Z$ is a space of the same kind. In particular the traces of
$B$ on the copies of $N$ are open.

*Private copies.* Choose a point $s(x,n)$ in each private copy $N_{x,n}$, outside $B$ whenever $B$ misses $N_{x,n}$. Let $L(X)$ be the
[private sequence extension](../operators/finite-leaf-extension.md) of $X$, with added points $d(x,n)$. It
[is a space of the same kind as $X$](finite-leaf-extension-k-spaces.md), since $X$ is $T_1$. Let $h\colon L(X)\to\mathcal B(X,N)$ be
the identity on $X$ and send $d(x,n)$ to $s(x,n)$. An open set containing $x\in X$ contains a neighbourhood $W$ of $x$ in $X$ and all but
finitely many private copies of points of $W$. So $h$ is continuous, and $h^{-1}(B)$ is open. Hence $B\cap X$ is open in $X$. Each
$x\in B\cap X$ has a neighbourhood $W$ such that $s(y,n)\in B$ for all but finitely many pairs $(y,n)$ with $y\in W$. So $B$ misses only
finitely many private copies of points of $W$.

*Shared copies.* Let $x\in B\cap X$, and suppose that the set $S$ of all $\alpha$ for which $B$ misses $N_\alpha$ is not small for
$f(x)$. Then there are $y\in P_{f(x)}$ and $\alpha_n\in S$ with $r(\alpha_n)\to y$. Choose $q_n\in N_{\alpha_n}\setminus B$. Every open
set containing $x$ contains $N_{\alpha_n}$ for all large $n$, by the [convergence of codes](../operators/bernstein-extension.md). So
$q_n\to x$. The set $\{x\}\cup\{q_n:n\in\mathbb N\}$ is compact, and the sequence with its limit is a continuous image of the one-point
compactification of $\mathbb N$. In both cases it follows that $q_n\in B$ for all large $n$, a contradiction. So $B$ is open. $\blacksquare$
