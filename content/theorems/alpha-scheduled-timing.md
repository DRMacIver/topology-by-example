---
name: 'The three bounds on a grid give optimal realisation at its corner'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.Triple.Scheduled.Solution.optimal
---
## Statement

Let $B\subseteq H\subseteq T$ be [ideals](transversal-single-ideal.md)
on $\mathbb N$, allowing full ideals. A point is an
*optimal realisation* of $(B,H,T)$ if it
[displays the triple](alpha-triple-tests.md) and satisfies all
the following requirements.

* It has [$\alpha_4$](../properties/alpha-4.md) if $T$ is tall.
* For every family $P\subseteq\mathcal P(\mathbb N)$ it satisfies
  the [tail rule](alpha-triple-tails.md) for $P$ if $P$ contains
  a finite set or if $H$ is full and $B$ admits disjoint subunions
  for $P$.
* For every such family $P$ it satisfies the
  [infinite-intersection rule](alpha-triple-infinite.md) for $P$
  if $H,T$ pass the mixed test for $P$.

Take a free P-point ultrafilter $p$ on $\mathbb N$ and a family
$\mathcal J$ of subsets of $\mathbb N^2$ satisfying the
[three conditions on $K=\mathcal J^\perp$](alpha-scheduled-matrix.md).
In the [topology defined by $K$](alpha-scheduled-traces.md),
the corner $o=(0,0)$ is an optimal realisation of $(B,H,T)$.

## Proof

The [standard fibres display the triple](alpha-scheduled-display.md).
Fix a converging array $s$ at $o$. Its terms belong to $K$.

*Hits on infinitely many rows.* If $T$ is tall, the third
condition on $K$ gives a converging set meeting infinitely many
$s_n$ by [the first clause of $Q_T$](alpha-scheduled-selections.md).
Intersect it with $\bigcup_n s_n$ and adjoin $s_0$. The result
still converges, is countably infinite and witnesses $\alpha_4$.

For the two other requirements the
[trace criterion](alpha-scheduled-traces.md) reduces the problem
to finding an allowed set. We use the
[fibre arguments for the two rules](alpha-triple-timing.md).
Write $s_{ni}=\{j\mid(i,j)\in s_n\}$. Call sets outside $p$ *small*.
They are closed under finite unions. Any sequence of small sets
is almost contained term by term in a single small set, by applying
the P-point property to their complements.

*Tails.* Here $s$ is disjoint. If $P$ contains a finite $E$,
take the union of the rows indexed by $E$. Otherwise suppose
$H$ is full and $B$ admits disjoint subunions for $P$. The sets
$$
 a_n=\{i\mid s_{ni}\in p\}
$$
belong to $B$ and are disjoint, since disjoint sections cannot
both belong to $p$. Choose $E\in P$ with $W=\bigcup_{n\in E}a_n\in B$.

Take entire fibres over $W$. At $i\notin W$ take a small set
almost containing every $s_{ni}$ with $n\in E$, then add the
sections $s_{ni}$ with $n\in E$ and $n\le i$. This is still small. The resulting
set is allowed since $W\in B$ and $H,T$ are full. For $n\in E$
only the finitely many labels $i<n$ can contribute omissions
from $s_n$, each contributing finitely many. This proves the
tail rule.

*Infinite intersections.* Put $b_n=\{i\mid s_{ni}\ne\emptyset\}$,
a member of $T$. If $b_n$ is finite, choose $g(n)$ with
$s_{n,g(n)}$ infinite, using infinitude of $s_n$. Otherwise set
$g(n)=0$. The mixed test gives $M\in H$, $L\in T$ and $E\in P$.

For each $i\in M$ take a small set meeting every infinite
$s_{ni}$ infinitely. To find it, take an infinite small subset
of each infinite section by splitting the section in two, and
use the empty set for finite sections. Almost contain these
chosen sets in one small set. The set with these small sections
on $M$ and empty sections elsewhere is allowed since $M\in H$
and $H\subseteq T$.

For each $i\in L$ take one point from each nonempty $s_{ni}$
with $n\le i$. These finite sections, with empty sections elsewhere,
give a second allowed set. For $n\in E$ the test gives either
$b_n$ finite with $g(n)\in M$, or $b_n\cap L$ infinite. In the
first case the first set meets $s_n$ infinitely. In the second
there are infinitely many $i\in b_n\cap L$ with $i\ge n$, so the
second set does. Their union is allowed and works throughout $E$.
$\blacksquare$

## Necessity and the five properties

At any optimal realisation both rules hold exactly for the
families passing their tests. Indeed, each rule implies its
corresponding condition on the displayed triple by the
[subunion criterion](alpha-triple-tails.md) and the
[mixed criterion](alpha-triple-infinite.md), respectively.
For the tail rule, if $P$ has no finite member then every
success uses infinitely many indices. This gives $\alpha_{1.5}$,
so $H$ is full by the [five tests](alpha-triple-tests.md).
$\blacksquare$

At any optimal realisation each of the
[five $\alpha$-properties](alpha-triple-tests.md) holds exactly
when the displayed triple passes its test. Necessity follows
from the tests on every displayed triple.

For sufficiency, if $B$ is full, so is $H$, and the tail rule
for $P=\{\mathbb N\}$ gives $\alpha_1$. The test for
$\alpha_{1.5}$ gives the tail rule for the family of infinite
sets. If $H$ is full then $T$ is full, and the mixed test
for $P=\{\mathbb N\}$ holds with $M=L=\mathbb N$. This gives
$\alpha_2$. The [mixed test for infinitely many indices](alpha-triple-infinite.md)
is exactly the test for $\alpha_3$. The condition for $\alpha_4$
is part of optimality. $\blacksquare$
