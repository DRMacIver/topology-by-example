---
name: Bounded responses and loss of access to covers force countability
kind: general
status: lean
lean: TopologyByExample.CoverGames.WinsBounded.countable
concerns:
  properties: [t1, countable, strategically-menger, strategically-rothberger]
---
## Statement

Let $X$ be a [T₁](../properties/t1.md) space. Suppose the second player
wins the [Menger game](../properties/strategically-menger.md) on a
[prescribed schedule](menger-eventual-forgetting.md) which eventually
forgets each cover. If there is a function $m:\mathbb N\to\mathbb N$
bounding the number of sets selected at inning $n$ by $m(n)$ for every
play, then $X$ is [countable](../properties/countable.md).

## Proof

Suppose $X$ is uncountable. Partition the innings into finite
[blocks](menger-eventual-forgetting.md) so that only the current and
preceding blocks are visible. For a finite subset $b$ of $X$ let
$$
\mathcal U(b)=\{X\setminus(b\setminus\{x\}):x\in X\}.
$$
These sets are open, cover $X$ and meet $b$ in at most one point each.
Play this cover throughout a block, with $\mathcal U(a)$ in the
preceding block. The points of $b$ covered in inning $n$ of the
current block form a set $R_n(a,b)$ of size at most $m(n)$.
In the first block $a$ has no effect.

Take an ultrafilter on the finite subsets of $X$ containing each
tail $\{b:c\subseteq b\}$ for $c$ finite. Finite intersections of
tails are tails. Call members of this ultrafilter large. Put
$$
 E_n(a)=\{x:\{b:x\in R_n(a,b)\}\text{ is large}\},\qquad
 D_n=\{x:\{a:x\in E_n(a)\}\text{ is large}\}.
$$
The set $E_n(a)$ has at most $m(n)$ elements. Any $m(n)+1$ distinct
elements would occur simultaneously in some $R_n(a,b)$ by closure of
the ultrafilter under finite intersections. The same argument bounds
$D_n$.

Choose $x$ outside the union of the $D_n$. Initially pick a dummy $a$
with $x\notin E_n(a)$ for every $n$ in the first block. Each condition
holds on a large set of $a$. Given such an $a$ for the current block,
choose $b$ containing $x$ so that $x\notin R_n(a,b)$ for all $n$ in
this block and $x\notin E_n(b)$ for all $n$ in the next block.
Again each of the finitely many conditions holds on a large set.
Use this $b$ for the current block and as the predecessor for the
next one. The resulting play misses $x$ throughout.
$\blacksquare$
