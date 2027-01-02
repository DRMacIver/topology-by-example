---
name: 'Convergence on a grid with finitely many tags'
kind: general
concerns:
  properties: [partial-transversal-dichotomy, full-transversal-dichotomy, countably-infinite, t2, frechet-urysohn, almost-discrete]
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.Transversal.FiniteCutoffs.Model.converges_iff
---
## Statement

Fix an integer $k\ge 2$ and put $K=\{0,\ldots,k-1\}$. Use one
colour $\tau_a$ for each $a\in K$ and one colour $\sigma_\xi$ for
each $\xi<\mathfrak b$, all distinct. Here $\mathfrak b$ is the
[bounding number](bounding-dominating-splitting-numbers.md).
Let $\chi$ colour the paths $z\in Z=2^{\mathbb N}$ with these colours
and satisfy the [simultaneous colouring condition](transversal-cutoff-colouring.md).
Take a [$\mathfrak b$-scale](bounding-scales.md) $(f_\xi)_{\xi<\mathfrak b}$
with $f_\xi(0)>0$ for every $\xi$.

Use the [grid of binary words](transversal-path-tests.md)
$D=\{(p,m):p\text{ is a finite binary word},\ m\in\mathbb N\}$.
The cone of depth $n$ at $z$ is
$$
 C(z,n)=\{(p,m)\in D:|p|\ge n,\ p\restriction n=z\restriction n\}.
$$
Put $X=K\times D$. Write $(j,p,m)$ for the point with tag $j$,
word $p$ and height $m$. For each path $z$ put
$$
 V_z=
 \begin{cases}
   \{(j,p,m)\in X:j\ne a\} & \text{if }\chi(z)=\tau_a,\\
   \{(j,p,m)\in X:m\le f_\xi(|p|)\} & \text{if }\chi(z)=\sigma_\xi.
 \end{cases}
$$
A set $A\subseteq X$ is *good* if for every path $z$ there is an
$n$ such that
$$
 A\cap (K\times C(z,n))\subseteq V_z.
$$

Let $o$ be the point with tag $0$, empty word and height $0$.
Declare $U\subseteq X$ open if it misses $o$ or contains all but
finitely many points of every good set.

Then $A$ converges to $o$ if and only if $A$ is good. Here a set
converges to a point if every neighbourhood of the point contains
all but finitely many members of the set.

## Proof

The rule for open sets gives a topology. It includes $\varnothing$
and $X$. A union containing $o$ has a member containing $o$, and
a finite intersection containing $o$ misses only a finite union
of finite sets from any good set.

*Good sets converge.* Each neighbourhood of $o$ contains an open
set containing $o$, so this follows from the rule for open sets.

*Converging sets are good.* Suppose $A$ fails the condition at $z$.
The sets
$$
 H_n=(K\times C(z,n))\setminus V_z
$$
decrease to the empty set, since each point has finite word length.
Take $x_n\in A\cap H_n$. The range $B$ of these points is infinite
since every finite set misses some $H_n$. Every good set misses
some $H_n$ and hence meets $B$ only finitely. Thus
$(X\setminus B)\cup\{o\}$ is an open neighbourhood of $o$ omitting
infinitely many points of $A$. This rules out convergence to $o$.
$\blacksquare$

## The underlying space

For each fixed tag $j$ and word $p$, the set of all heights
$\{(j,p,m):m\in\mathbb N\}$ is good. At every path take depth
$|p|+1$. These sets are countably infinite and there are only
countably many of them, so $X$ is countably infinite.

The point $o$ is nonisolated since every neighbourhood of it must
contain almost all of one such infinite set. All other points are
isolated. Thus $X$ is [almost discrete](../properties/almost-discrete.md).
Every isolated singleton has open complement by the rule for open
sets, so $X$ is Hausdorff. It is also
[Fréchet–Urysohn](../properties/frechet-urysohn.md) by the theorem
on [topologies defined by converging sets](frechet-from-converging-sets.md).
