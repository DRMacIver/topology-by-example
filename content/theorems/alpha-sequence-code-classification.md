---
name: 'Exact complexity of convergent sequences under countable control'
kind: general
concerns:
  properties: [alpha-4, frechet-urysohn, t1]
  spaces: [baire-space]
status: lean
lean: TopologyByExample.Alpha.CountablyTested.sequence_cases
---
## Statement

Fix $x\in X$ and $f:\mathbb N\to X$, with repetitions allowed.
Write $D=f(\mathbb N)$ and let $L$ be the intersection of the
neighbourhoods of $x$. A set *converges* to $x$ if each neighbourhood
of $x$ misses only finitely many of its points.

Suppose that a subset of $D$ converges to $x$ exactly when it meets
each of a sequence of sets $E_i$ finitely. Let
$$
 \mathcal S=\{u\in\mathbb N^{\mathbb N}:f(u(n))\to x\}
$$
be the convergence codes in [Baire space](../spaces/baire-space/index.md).

If some infinite subset of $D\setminus L$ converges to $x$, then
$\mathcal S$ is $F_{\sigma\delta}$-complete. Otherwise exactly one of
the following holds.

1. $D\subseteq L$ and $\mathcal S$ is the whole of Baire space.
2. $D\cap L=\varnothing$ and $\mathcal S$ is empty.
3. $D$ meets both $L$ and its complement, and $\mathcal S$ is
   $F_\sigma$-complete.

Here [completeness](alpha-finite-row-codes.md) uses continuous
reductions from Baire space.

## Proof

*Upper bound.* Enlarge each $E_i$ by the singleton $\{f(i)\}$ and
remove $L$, obtaining
$$
 G_i=(E_i\cup\{f(i)\})\setminus L.
$$
A sequence $f(u(n))$ converges to $x$ exactly when it eventually
avoids each $G_i$. Indeed, if it converges to $x$, it has converging
range, so only finitely many of its values belong to $G_i$. Each
of these values eventually disappears.

Conversely, suppose $f(u(n))$ eventually avoids each $G_i$. Its range
meets $E_i\setminus L$ finitely, and $D\cap E_i\cap L$ is finite
because $D\cap L$ converges. The range therefore converges to $x$.
For any neighbourhood of $x$, each of the finitely many values missed
by it belongs to some $G_i$ by the singleton clause. Eventually all
these values disappear. This proves the criterion. Eventual avoidance
of one $G_i$ is a countable union of closed conditions on $u$,
giving the $F_{\sigma\delta}$ bound.

*An infinite converging subset of $D\setminus L$.*
Choose $e:\mathbb N\to\mathbb N$ such that $f\circ e$ takes distinct
values in this subset. The continuous map $u\mapsto e\circ u$ has
output in $\mathcal S$ exactly when $u$ is finite-to-one. In one
direction, each repeated value must disappear eventually.
In the other, only finitely many distinct values can lie outside a
given neighbourhood, and each occurs only finitely often.

Fix a bijection $b:\mathbb N^2\to\mathbb N$. For a binary matrix
$M\subseteq\mathbb N^2$ define
$$
 u_M(b(i,j))=
 \begin{cases}
  2i & \text{if }(i,j)\in M,\\
  2b(i,j)+1 & \text{otherwise}.
 \end{cases}
$$
Every output coordinate depends on a single bit. The map $u_M$ is
finite-to-one exactly when $M$ meets each row finitely. The
[completeness of that family](alpha-finite-row-codes.md) proves
$F_{\sigma\delta}$-hardness.

*No infinite converging subset of $D\setminus L$.*
A sequence $f(u(n))$ converging to $x$ has only finitely many
values outside $L$, and each eventually disappears. Conversely any
sequence eventually in $L$ converges to $x$. This gives the two
constant cases.
If $D$ meets both parts, eventual membership in $L$ is an $F_\sigma$
condition. Fix one index mapping into $L$ and another mapping outside
$L$. For $I\subseteq\mathbb N$, output the latter index on $I$ and
the former elsewhere. This reduces the
[family of finite sets](alpha-finite-row-codes.md) to $\mathcal S$,
giving $F_\sigma$-completeness. $\blacksquare$

## Scope of the classification

The countable tests exist in particular under
[$\alpha_4$](../properties/alpha-4.md) on $D$ at $x$ if $\mathcal S$
is analytic, by the [equivalence of the two analytic
conditions](alpha-convergence-definability.md) and
[countable control](alpha-four-analytic-convergence.md).

Only the $F_{\sigma\delta}$ upper bound uses countable control.
Thus in every space $\mathcal S$ is $F_\sigma$ exactly when no
infinite subset of $D\setminus L$ converges to $x$. Indeed, such a
subset gives $F_{\sigma\delta}$-hardness, which
[excludes $F_\sigma$](alpha-finite-row-codes.md).

For $D=X$ in a [$T_1$](../properties/t1.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space, this says
that $\mathcal S$ is $F_\sigma$ precisely at isolated points.
Indeed $L=\{x\}$. At a nonisolated point the Fréchet–Urysohn property
supplies a sequence in $X\setminus\{x\}$ converging to $x$. Its
range must be infinite, since $T_1$ makes each of its values
eventually disappear.
At an isolated point the neighbourhood $\{x\}$ rules out such a
range. $\blacksquare$
