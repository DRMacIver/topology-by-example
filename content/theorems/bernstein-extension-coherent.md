---
name: Coherent Bernstein extensions
kind: transfer
operator: bernstein-extension
clauses:
  - [~result.coherent, arg1.coherent]
  - [~result.coherent, arg2.coherent]
  - [~arg1.t1, ~arg1.well-filtered, ~arg1.coherent, ~arg1.cardinality-at-most-c, ~arg2.coherent, result.coherent]
status: lean
lean: TopologyByExample.BernsteinExtension.coherentSpace
lean_proof: >-
  ⟨fun h ↦ let _ := h; (TopologyByExample.BernsteinExtension.coherentSpace_reflect (X := X) (N := Y)).1,
  fun h ↦ let _ := h; (TopologyByExample.BernsteinExtension.coherentSpace_reflect (X := X) (N := Y)).2,
  fun t w h c k ↦ let _ := t; let _ := w; let _ := h; let _ := k; TopologyByExample.BernsteinExtension.coherentSpace c⟩
---
## Statement

If the [Bernstein extension](../operators/bernstein-extension.md) $\mathcal B(X,N)$ is [coherent](../properties/coherent.md), then so are $X$ and $N$. If $X$ is a coherent, [well-filtered](../properties/well-filtered.md) [$T_1$](../properties/t1.md) space with [at most $\mathfrak c$ points](../properties/cardinality-at-most-c.md) and $N$ is coherent, then the extension is coherent.

## Proof

*The spaces $X$ and $N$.* The set $X$ and the copies of $N$ are saturated, since copies are open and have open complements. So
compact saturated subsets of $X$ or of a copy are compact and saturated in the extension, and their intersections are compact.

*The extension.* Let $K$ and $L$ be compact saturated subsets of the extension. Every subset of the $T_1$ space $X$ is saturated. The
traces of $K$ and $L$ on the closed subspace $X$ and on the copies are compact and saturated. So the traces of $K\cap L$ on $X$ and on
each copy are compact.

*Claim: an open set $O\supseteq K\cap L\cap X$ misses only finitely many of the copies that meet both $K$ and $L$.* Suppose first that it
misses infinitely many such shared copies. Then there are distinct $\alpha_n$ among their indices such that $r(\alpha_n)$ converges to
some $y$. By fact (B) on [compact sets](../operators/bernstein-extension.md), $y\in P_{f(x)}$ and $y\in P_{f(z)}$ for some
$x\in K\cap X$ and $z\in L\cap X$. The sets $P_c$ are disjoint and $f$ is injective, so $x=z\in O$. Hence the set of all $\alpha$ for
which $O$ misses $N_\alpha$ is small for $f(x)$, and it contains no $\alpha_n$ with $n$ large. This is a contradiction.

Now let $\mathcal J$ be the set of private copies that meet $K$ and $L$ and are missed by $O$. For each $x\in X$ only finitely many
private copies of $x$ are in $\mathcal J$. If $x\in K\cap L$, this holds because $x\in O$. Otherwise it follows from fact (D). Let $S$
be the set of all $x\in X$ with a private copy in $\mathcal J$, and suppose that $S$ is infinite. The compact set $K\cap L\cap X$ is
covered by finitely many open sets $W\subseteq X$ such that $O$ misses only finitely many private copies of points of $W$. Let $V$ be their
union. Then $S\cap V$ is finite, so $S'=S\setminus V$ is infinite.

Every $A\subseteq S'$ is compact. Indeed, $(K\cap X)\cup A$ and $(L\cap X)\cup A$ are compact by fact (C). Their intersection
$(K\cap L\cap X)\cup A$ is compact, since $X$ is coherent. Removing the open set $V$ leaves the compact set $A$. So the sets
$S'\setminus F$ with $F$ finite form a filtered family of compact saturated sets with empty intersection. As $X$ is
well-filtered, one of them is empty, and $S'$ is finite. This contradiction proves the claim.

*Conclusion.* Let $\mathcal U$ be an open cover of $K\cap L$. Finitely many members cover the compact set $K\cap L\cap X$. Let $O$ be their
union. By the claim, all but finitely many copies that meet $K\cap L$ are contained in $O$. The trace of $K\cap L$ on each of the remaining copies is
compact. So finitely many further members of $\mathcal U$ suffice. $\blacksquare$
