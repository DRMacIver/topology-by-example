---
name: 'Testing compactness with isolated marks'
kind: general
concerns:
  properties: [countably-compact, feebly-compact, sequentially-compact, sequentially-pseudocompact, totally-countably-compact, weakly-compact-bounded, omega-bounded, compact-bounded, kc-space]
status: lean
lean: TopologyByExample.MarkedCompactness.of_marks
---
## Statement

Let $f:X\to Y$ be continuous. Suppose that, apart from at most one
exception, each $y\in Y$ has some $f(x)$ below it in the
[specialisation preorder](../glossary/specialisation-preorder.md),
meaning that every neighbourhood of $f(x)$ contains $y$.
Suppose also that each $x\in X$ has a mark $m_x$ isolated in $Y$.
Assume there is a closed subspace $D\subseteq Y$ containing all marks
and a map $p:Y\to X$ continuous on $D$ with $p(m_x)=x$.

* Each of [countable compactness](../properties/countably-compact.md),
  [sequential compactness](../properties/sequentially-compact.md) and
  [total countable compactness](../properties/totally-countably-compact.md)
  passes from $X$ to $Y$.
* The corresponding hypotheses on $Y$ of [feeble compactness](../properties/feebly-compact.md),
  [sequential pseudocompactness](../properties/sequentially-pseudocompact.md)
  and [weak compact-boundedness](../properties/weakly-compact-bounded.md)
  imply these three properties of $X$, respectively.
* [ω-boundedness](../properties/omega-bounded.md) of $X$ implies
  [compact-boundedness](../properties/compact-bounded.md) of $Y$.
  The converse holds when $X$ is [KC](../properties/kc-space.md).

## Proof

*From $X$ to $Y$.* For each term $y_n$ of a sequence in $Y$ other
than the exceptional point, choose $x_n$ such that $f(x_n)\le_\tau y_n$.
If the exceptional point occurs infinitely often, a constant subsequence
suffices for the first three conclusions. Otherwise discard an initial
segment so that all $x_n$ are defined. A cluster point $x$ of the
$x_n$ gives the cluster point $f(x)$ of the $y_n$. Indeed each open
neighbourhood of $f(x)$ contains infinitely many $f(x_n)$, hence the
corresponding $y_n$. The same argument lifts convergence of a subsequence.

Given a compact set $K\subseteq X$, the intersection of the open
neighbourhoods of $f[K]$ is compact. In fact, from an open cover of
this intersection finitely many sets already cover $f[K]$. Their
union is an open neighbourhood of $f[K]$ and therefore contains the
whole intersection. If $x_n\in K$ for infinitely many indices $n$, this
intersection contains the corresponding $y_n$.

For ω-bounded $X$ use as $K$ the compact closure of the countable
set of all chosen $x_n$. Add the exceptional point, if any, to the
compact intersection just constructed. This compact set contains all
terms of the original sequence. Applying the argument to one point
from each of a sequence of nonempty open sets proves compact-boundedness.

*From $Y$ to $X$.* Given $(x_n)$ in $X$, use the open singletons
$\{m_{x_n}\}$ in $Y$. Feeble compactness gives a cluster point of
the marks and sequential pseudocompactness gives a convergent
subsequence. The respective cluster point or limit belongs to $D$,
so projection by $p$ gives the corresponding conclusion in $X$.

If a compact set $C$ meets $\{m_{x_n}\}$ for infinitely many indices $n$, the
compact set $p[C\cap D]$ contains the corresponding $x_n$.
If $C$ meets every singleton and $X$ is KC, this image is also
closed and contains the closure of the range of the sequence.
That closure is therefore compact. This handles every nonempty
countable subset of $X$ by enumeration, and the empty set already
has compact closure. $\blacksquare$
