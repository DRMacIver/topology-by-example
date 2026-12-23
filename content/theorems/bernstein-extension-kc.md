---
name: Bernstein extensions that are KC spaces
kind: transfer
operator: bernstein-extension
clauses:
  - [~arg1.cardinality-at-most-c, ~result.kc-space, arg1.kc-space]
  - [~arg1.cardinality-at-most-c, ~result.kc-space, arg2.kc-space]
  - [~arg1.cardinality-at-most-c, ~arg1.kc-space, ~arg2.kc-space, result.kc-space]
status: lean
lean: TopologyByExample.BernsteinExtension.kcSpace_iff
lean_proof: >-
  ⟨fun c h ↦ ((TopologyByExample.BernsteinExtension.kcSpace_iff c).mp h).1, fun c h ↦ ((TopologyByExample.BernsteinExtension.kcSpace_iff c).mp h).2,
  fun c h k ↦ (TopologyByExample.BernsteinExtension.kcSpace_iff c).mpr ⟨h, k⟩⟩
---
## Statement

Let $X$ have [at most $\mathfrak c$ points](../properties/cardinality-at-most-c.md). The [Bernstein extension](../operators/bernstein-extension.md) $\mathcal B(X,N)$ is a [KC space](../properties/kc-space.md) if and only if $X$ and $N$ are.

## Proof

Subspaces of KC spaces are KC spaces, and $X$ and $N$ are homeomorphic to subspaces of the extension.

Conversely, let $X$ and $N$ be KC spaces, and let $K$ be a compact subset of the extension. The space $X$ is $T_1$, since points are
compact. The set $X$ and the copies of $N$ are
closed, so the traces of $K$ on them are compact and hence closed. So the complement of $K$ has open traces. It remains to check the
two conditions of the [definition](../operators/bernstein-extension.md) for the complement at a point $x\in X\setminus K$. The copies missed by the
complement are those that meet $K$. By fact (D) on [compact sets](../operators/bernstein-extension.md), the set of all $\alpha$ for
which $K$ meets $N_\alpha$ is small for $f(x)$, and $K$ meets only finitely many private copies of $x$.

Let $A$ be the set of all points $z\ne x$ of $X$ such that $K$ meets a private copy of $z$. Then $(K\cap X)\cup A$ is compact by
fact (C), and hence closed in $X$. Its complement $W$ in $X$ is a neighbourhood of $x$. Among the private copies of points of $W$, only
private copies of $x$ meet $K$, and these are finitely many. $\blacksquare$
