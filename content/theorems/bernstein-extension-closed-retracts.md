---
name: Closed retracts in a Bernstein extension
kind: transfer
operator: bernstein-extension
conditions: [arg2.nonempty]
clauses:
  - [~result.closed-retracts, arg2.closed-retracts]
  - [~arg1.kc-space, ~arg1.k1-space, ~arg1.cardinality-at-most-c, ~arg2.closed-retracts, result.closed-retracts]
status: lean
lean: TopologyByExample.BernsteinExtension.closedRetracts
lean_proof: >-
  ⟨TopologyByExample.BernsteinExtension.closedRetracts_right,
  fun h k c r ↦ let _ := h; let _ := k; let _ := r; TopologyByExample.BernsteinExtension.closedRetracts c⟩
---
## Statement

Let $N$ be nonempty. If the [Bernstein extension](../operators/bernstein-extension.md) $\mathcal B(X,N)$ [has closed retracts](../properties/closed-retracts.md), then so does $N$. If $X$ is a [KC space](../properties/kc-space.md) and a [$k_1$-space](../properties/k1-space.md) with [at most $\mathfrak c$ points](../properties/cardinality-at-most-c.md) and $N$ has closed retracts, then the extension has closed retracts.

## Proof

*The space $N$.* Each copy of $N$ is a retract of the extension. A retract $A$ of the copy is therefore a retract of the extension. So $A$ is
closed.

*The extension.* Let $g$ be a retraction of the extension onto a subset $A$, and let $B$ be the complement of $A$. We show that $B$ is
open.

Let $N_j$ be a copy of $N$. If $A\cap N_j$ is empty, then $B\cap N_j$ is open. Otherwise fix $p\in A\cap N_j$, and let $h$ be the
retraction of the extension onto $N_j$ that sends all points outside $N_j$ to $p$. For $q\in N_j$ the point $h(g(q))$ is either
$g(q)$ or $p$, so it lies in $A\cap N_j$. If $q\in A\cap N_j$, then $h(g(q))=q$. So $A\cap N_j$ is a retract of $N_j$ and hence closed,
and $B\cap N_j$ is open.

*Traces on compact sets.* Let $K$ be compact, and let $x\in K\cap B\cap X$. We show that $B\cap K$ is a neighbourhood of $x$ in $K$. The set $g(K)$
is compact and contained in $A$, so $x\notin g(K)$. The set $g(K)\cap X$ is compact, hence closed in $X$. Let $O$ be the union of
$X\setminus g(K)$ and all copies that do not meet $g(K)$. This set is open, by the argument for
[KC spaces](bernstein-extension-kc.md): at each point of $X\setminus g(K)$ the copies meeting $g(K)$ satisfy the two conditions for
missed copies. That argument uses only that $X$ is a KC space with at most $\mathfrak c$ points. So $O$ is a neighbourhood of
$x$ disjoint from $g(K)$. A point $q\in O\cap K\cap A$ would satisfy $q=g(q)\in g(K)$. So $O\cap K\subseteq B$.

*Conclusion.* The space $X$ is $T_1$, since points are compact. The proof for [$k_1$-spaces](bernstein-extension-k-spaces.md) applies to $B$ at the points of $X$: the
traces of $B$ on compact sets are neighbourhoods of the points of $X$ that they contain. It uses this only for points of $X$, for the
images of compact subsets of $L(X)$ and for convergent sequences with their limits. In $L(X)$ the added points are isolated, so nothing
has to be checked there. Hence $B\cap X$ is open, and $B$ satisfies the two conditions of the definition at the points of
$B\cap X$. So $B$ is open. $\blacksquare$
