---
name: 'Lifting four $\alpha$-properties by a covering bound on a punctured fibre'
kind: general
concerns:
  properties: [alpha-1, alpha-2, alpha-3, alpha-4, t2, lindelof]
status: lean
lean: TopologyByExample.Alpha.Selects.lift_puncture
---
## Statement

Let $f:X\to Y$ be closed and continuous with
[Hausdorff](../properties/t2.md) domain. Fix $x\in X$, put
$F=f^{-1}\{f(x)\}$ and let $X'$ be the
[first derivative](../glossary/cantor-bendixson-derivative.md) of $X$.
Suppose
$$
L\bigl((F\cap X')\setminus\{x\}\bigr)<\mathfrak b.
$$
Here $L(Z)$ is the least infinite cardinal bounding the size of a
subcover of each open cover of $Z$, and $\mathfrak b$ is the
[bounding number](bounding-dominating-splitting-numbers.md).
In particular the hypothesis holds if this punctured subspace is
[Lindelöf](../properties/lindelof.md).

For $k\in\{1,2,3,4\}$, if $Y$ has $\alpha_k$ at $f(x)$ and $F$
has $\alpha_k$ at $x$, then $X$ has $\alpha_k$ at $x$.

## Proof

Let $S_n$ be countably infinite sets converging to $x$. For each
$z\in (F\cap X')\setminus\{x\}$ choose an open neighbourhood $U_z$
disjoint from a neighbourhood of $x$. Pass to fewer than $\mathfrak b$
such sets covering the punctured subspace. Every chosen $U_z$ meets
each $S_n$ finitely. Enumerate each $S_n$ without repetition and let
$g_z(n)$ exceed the last index lying in $U_z$, taking $0$ when
there are none.

A single function $g$ eventually dominates every $g_z$. Take $A$ to
be the union over $n$ of the tails of $S_n$ starting at $g(n)$.
Each chosen $U_z$ meets $A$ only finitely, since only finitely many
rows can contribute and each contributes finitely. Thus every point
of $F\setminus\{x\}$ has a neighbourhood meeting $A$ finitely.
For points isolated in $X$ use their singletons.

Now put
$$
C=\overline{\{x\}\cup(A\setminus F)}.
$$
We have $C\cap F=\{x\}$. Indeed, for any other point of $F$ the
neighbourhood just obtained meets the generating set in a finite
set missing the point, which can be removed in a Hausdorff space.
The [singleton-fibre argument](alpha-closed-map-fibres.md) applied
to $f|_C$ yields $\alpha_k$ at $x$ in $C$. Hence it holds at $x$
in $C\cup F$ by the [finite local cover theorem](alpha-finite-local-cover.md).

This suffices for the given rows, since $C\cup F$ contains $A$.
Intersect the rows with this subspace, solve there and keep the
same answer in $X$. A finite deletion in each row preserves all
the required conclusions. $\blacksquare$
