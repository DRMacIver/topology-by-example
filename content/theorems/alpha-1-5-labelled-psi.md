---
name: 'The first $\alpha$-gap in a compactified Ψ-space with Cantor labels'
kind: general
concerns:
  properties: [alpha-1-5, alpha-1, compact, t2, separable, hereditarily-realcompact, finite-cantor-bendixson-rank, strictly-frechet-urysohn]
  operators: [one-point-compactification]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.BranchPromises.exists_family
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
There is a [compactified Ψ-space with Cantor labels](labelled-psi-compactification.md)
having [$\alpha_{1.5}$](../properties/alpha-1-5.md) and failing
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Write $D=\mathbb N^2$, $R_m=\{m\}\times\mathbb N$. Give the points of
each row a labelling $\ell$ in Cantor space that visits every nonempty
open set infinitely often. For instance, use integer codes for all
finite binary strings and label each code by an extension of its string.

By the [criterion on the isolated points](compact-psi-alpha-correspondence.md),
we need an almost disjoint family of traces $A_x\subseteq D$ such that
the sets meeting every trace finitely have the required selection
properties. Call such sets *orthogonal*. We construct the traces along
with sets $C$ that we promise to keep orthogonal.

**Two choices used at each stage.** Suppose there are fewer than
$\mathfrak c$ earlier promises. Maintain the following condition. For
every finite union $F$ of promises, nonempty open set $U$ of labels and
$k\in\mathbb N$, there is an $m\ge k$ such that
$$
(R_m\cap\ell^{-1}(U))\setminus F
\quad\text{is infinite}.
$$
Call a set safe if adding it as a promise preserves this condition.

Given $g:\mathbb N\to\mathbb N$, put
$T_g=\{(m,j):j>g(m)\}$. We can choose an infinite trace in $T_g$
over any unused label $x$, meeting each row and each current promise
only finitely. Require the points to avoid any particular promise,
to lie in rows of arbitrarily large index and to have labels agreeing
with $x$ on arbitrarily long initial segments. Each finite list of
requirements leaves infinitely many choices, by the condition above
and the finiteness of the excluded heights on a fixed row. A
pseudo-intersection supplies the trace.

If a set $H$ is unsafe, we can even put the trace inside $H$. In
fact some $F,U,k$ as above make
$(R_m\cap\ell^{-1}(U))\setminus(F\cup H)$ finite for every $m\ge k$.
Take an unused label in $U$, which has size $\mathfrak c$. In the
preceding argument include $F$ among the exclusions, use rows of
index at least $k$ and shrink the neighbourhoods of $x$ inside $U$.
Only finitely many points in the chosen row are lost by requiring
membership in $H$.

The second choice concerns a disjoint sequence $(S_n)$. Write
$S[J]=\bigcup_{n\in J} S_n$. If every finite block $S[J]$ is safe,
then some infinite block is safe. To see this, use the continuum many
pairwise almost disjoint infinite sets $J$ given by the prefix codes
of branches of the binary tree. It suffices to test safety for a
countable base of $U$'s. There are fewer than $\mathfrak c$ tests
$(F,U,k)$, and each test rules out at most one of our candidates.
Indeed, given $J\ne J'$, the block on $J\cap J'$ is safe. The test
therefore supplies a row on which infinitely many points survive
removal of $F$ and $S[J\cap J']$. Since the $S_n$ are disjoint,
$S[J\cap J']=S[J]\cap S[J']$. Infinitely many of the surviving
points must avoid one of $S[J],S[J']$.

**Recursion.** In $\mathfrak c$ stages enumerate all pairs $(g,(S_n))$,
where the $S_n$ are subsets of $D$. Also schedule each Cantor label
once, on a task with a nondisjoint sequence. At every stage add one
trace inside $T_g$ and a promise as follows.

* If the sequence is not disjoint or some $S_n$ meets an earlier
  trace infinitely, make the promise empty. Take the scheduled label
  if unused, or any fresh label.
* If some finite block is unsafe, make the promise empty and choose
  the trace inside that block. Some $S_n$ then meets the trace
  infinitely.
* Otherwise choose a safe infinite block $S[J]$. Trim each $S_n$ by a
  finite set so their union meets each earlier trace only finitely.
  Indeed each earlier trace yields a function bounding its finitely
  many points on each $S_n$, using integer codes for $D$. There are
  fewer than $\mathfrak p\le\mathfrak b$ such functions, so a
  [common eventual bound](pseudo-intersection-number-le-bounding-number.md)
  suffices. Take the union of the trimmed sets with $n\in J$ as the
  promise. It is safe by containment in $S[J]$. Choose the trace
  with this new promise included.

The condition on promises holds initially, and at limit stages because
each test involves only finitely many promises. Every label is used
exactly once. The traces are almost disjoint by convergence of their
labels to distinct points. Every promise meets every trace finitely,
including those chosen later.

**Selection.** For a disjoint matrix of infinite orthogonal sets the
first two cases could not have applied. The promise at its stage
therefore witnesses $\alpha_{1.5}$. Yet the original rows $R_m$ are
orthogonal, and any common almost union of them contains $T_g$ for
some $g$, hence contains an entire trace. This rules out $\alpha_1$.
$\blacksquare$

By the [labelling theorem](labelled-psi-compactification.md)
this is a separable, hereditarily realcompact Hausdorff compactum
of finite Cantor–Bendixson rank. It is strongly Fréchet–Urysohn
and has [$\alpha_2$](alpha-1-5-implies-alpha-2.md), hence is
[strictly Fréchet–Urysohn](frechet-urysohn-alpha-2-implies-strictly-frechet-urysohn.md).
