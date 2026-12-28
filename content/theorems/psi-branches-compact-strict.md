---
name: Strict Fréchet selection from eventual selection on the branches
kind: general
concerns: {properties: [strictly-frechet-urysohn, compact, t2]}
status: lean
lean: TopologyByExample.PsiPartitions.branches.compact_strict
---
## Statement

Suppose $T\subseteq 2^{\mathbb N}$ has the
[eventual selection property for open arrays](psi-branch-selecting-family.md).
Then the [one-point compactification](../operators/one-point-compactification.md)
of the [Ψ-space](../families/psi-spaces/index.md) of its branches is
[strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

The original points are first countable. Write $\infty$ for the new
point, and let $A_n$ be sets with $\infty\in\overline{A_n}$ for every
$n$. By [strong Fréchet selection](psi-branches-compact-strong.md)
applied to a constant sequence of sets, choose for each $n$ a sequence
$(p_{n,m})_m$ in $A_n$ converging to $\infty$. Discard an initial
segment so that row $n$ avoids the first $n$ natural numbers.

For $x\in T$ let $K_x$ consist of its tip and all its prefixes.
For a fixed point $p$, the condition $p\notin K_x$ is open in $x$.
Indeed, the branches for which $p\in K_x$ form a singleton for a tip,
a relative clopen cylinder for a prefix, and the empty set for an
unused code or $\infty$.

Each $K_x$ is compact. Thus for each $x$ the condition
$p_{n,m}\notin K_x$ holds eventually in every row. Apply eventual
selection to these relatively open sets, extending them to open sets
of Cantor space. The resulting sequence $p_{n,g(n)}$ eventually misses
each $K_x$ and each isolated natural number. These compact open sets
and singletons cover the Ψ-space, so every compact subset is covered
by finitely many of them. This proves convergence to $\infty$.
$\blacksquare$
