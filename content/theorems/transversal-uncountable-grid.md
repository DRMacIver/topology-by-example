---
name: 'Convergence on the grid with interleaved paths'
kind: general
concerns:
  properties: [partial-transversal-dichotomy, full-transversal-dichotomy, countably-infinite, t2, frechet-urysohn, almost-discrete]
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.Transversal.UncountableCutoff.Model.converges_iff
---
## Statement

Let $Z=2^{\mathbb N}$ be [Cantor space](../spaces/cantor-set/index.md).
Fix a set $I$, distinct paths $b_i\in Z$ for $i\in I$ and a function
$a:Z\to I$. Interleave the bits of $b_i$ and $z$ to form the path
$d(i,z)$ given by
$$
 d(i,z)(2j)=b_i(j),\qquad d(i,z)(2j+1)=z(j).
$$
For each $z$ call the path $w(z)=d(a(z),z)$ *exceptional*.
Assume the set $S=Z\setminus\{w(z):z\in Z\}$
satisfies the [condition on isolated points of fibres](transversal-uncountable-graph.md).

Let $\mathfrak b$ be the [bounding number](bounding-dominating-splitting-numbers.md).
Fix a [$\mathfrak b$-scale](bounding-scales.md) $(f_\xi)_{\xi<\mathfrak b}$
with each $f_\xi(0)>0$. Put $e_\xi(n)=f_\xi(2n)$ and let $z_\xi$
be the characteristic function of the range of $e_\xi$.

Write $|p|$ for the length of a word $p$. Take the
[grid of binary words and its cones](transversal-path-tests.md)
$$
 \begin{aligned}
 D&=\{(p,m):p\text{ is a finite binary word},\ m\in\mathbb N\},\\
 C(v,n)&=\{(p,m)\in D:|p|\ge n,\ p\restriction n=v\restriction n\}.
 \end{aligned}
$$
At a path $v$ the allowed points form the set
$$
 V_v=
 \begin{cases}
 D & v\in S,\\
 \{(p,m)\in D:m\le f_\xi(|p|)\} & v=w(z_\xi),\\
 \varnothing & \text{otherwise}.
 \end{cases}
$$
A set $A\subseteq D$ *passes the tests* if for every $v\in Z$
some depth $n$ satisfies $A\cap C(v,n)\subseteq V_v$.

Let $o$ be the empty word at height zero. Give $D$ the topology in
which $U$ is open if it omits $o$ or contains all but finitely
many points of every set passing the tests. Denote this space by $X$.

Then $A$ converges to $o$ in $X$ if and only if $A$ passes the tests.
Convergence of a set means that each neighbourhood of the limit
contains all but finitely many points of the set.

## Proof

The functions $e_\xi$ also form a positive $\mathfrak b$-scale.
Strict increase and the eventual inequalities persist on the even
arguments, and $f_\xi(n)\le e_\xi(n)$ preserves unboundedness.
Each $e_\xi$ is determined by its range since it is strictly
increasing. Thus the $z_\xi$ are distinct and each has infinitely
many ones. Reading odd bits recovers $z$ from $w(z)$, so the rule
for $V_v$ is unambiguous.

The open sets include $\varnothing$ and $D$. A union containing $o$
has a member containing $o$. A finite intersection containing $o$
misses only a finite union of finite subsets of any set passing the
tests. Thus the rule defines a topology.

*Sets passing the tests converge.* Every neighbourhood of $o$ contains
an open set containing $o$, so this follows from the definition.

*Converging sets pass the tests.* Suppose $A$ fails at $v$.
Choose $x_n\in A\cap C(v,n)$ outside $V_v$ for every $n$.
The set $B=\{x_n:n\in\mathbb N\}$ is infinite since its word lengths
are unbounded. Every set passing the tests misses all sufficiently
late $x_n$, since the cones at $v$ decrease. Thus
$(D\setminus B)\cup\{o\}$ is an open neighbourhood of $o$ missing
infinitely many points of $A$. This excludes convergence. $\blacksquare$

## The underlying space

The grid is countably infinite, since there are finitely many words
of each length and a copy of $\mathbb N$ over each word.
For each fixed word $p$ the entire fibre over $p$ passes the
tests by taking depth $|p|+1$. Thus $o$ is nonisolated. Every other
point has an open singleton with open complement, giving a Hausdorff
[almost discrete](../properties/almost-discrete.md) space. It is
[Fréchet–Urysohn](../properties/frechet-urysohn.md) by the theorem
on [topologies defined by converging sets](frechet-from-converging-sets.md).

This space [fails $\alpha_4$](../properties/alpha-4.md). Take $z$
constantly zero. Every $z_\xi$ has infinitely many ones, so
$V_{w(z)}=\varnothing$. Each fibre
$$
 R_n=\{(w(z)\restriction n,m):m\in\mathbb N\}
$$
is countably infinite and converges to $o$. Every set converging
to $o$ misses a cone at $w(z)$, so it misses all sufficiently late
$R_n$. $\blacksquare$

## Choosing the paths

The construction is possible whenever $\aleph_0<|I|<\mathfrak c$.
Indeed, take distinct $b_i$ since
[$|Z|=\mathfrak c$](../spaces/cantor-set/cardinality-c.md).
The even and odd bits recover $b_i$ and $z$ from $d(i,z)$, so $d$
is injective. The [graph avoidance theorem](transversal-uncountable-graph.md)
then supplies $a$ with the required condition on $S$. Take a
[$\mathfrak b$-scale](bounding-scales.md) and add one to every
value to ensure positivity. This preserves strict increase,
the eventual inequalities and unboundedness. $\blacksquare$
