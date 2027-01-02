---
name: 'Convergence on the grid tested by restricted strips'
kind: general
concerns:
  properties: [countably-infinite, t2, almost-discrete, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.Transversal.DirectedIdeals.Bounds.converges
---
## Statement

On $D=\mathbb N^2$ let $o=(0,0)$ and $C_n=\{n\}\times\mathbb N$.
Fix [strips $B_\xi$ and a cofinal set $T$ of test indices](transversal-directed-strips.md)
with the properties stated there. Let $\mathcal J$ be a family of
subsets of $\mathbb N$ and $(L_\xi)_{\xi<\mathfrak b}$ a sequence
in $\mathcal J$ for which each $E\in\mathcal J$ satisfies
$E\subseteq^* L_\xi$ for all sufficiently large $\xi$. Here
$\subseteq^*$ denotes inclusion up to a finite set.

For $\xi\in T$ use the test
$$
 Q_\xi=\{(n,m)\in B_\xi\mid n\notin L_\xi\}.
$$
Let $\mathcal A$ consist of the sets having finite intersection
with every $Q_\xi$. Isolate the points other than $o$. Declare
a set $U$ containing $o$ open when $A\setminus U$ is finite for
every $A\in\mathcal A$. Write $Y$ for this space.

A set $A\subseteq D$ converges to $o$ in $Y$ if and only if
$A\in\mathcal A$. Convergence means that every neighbourhood of
$o$ contains all but finitely many points of $A$.

## Proof

The rule defines a topology. The whole space is open, a union
containing $o$ has a member containing $o$, and a finite intersection
of open sets containing $o$ misses only a finite union of finite
subsets of each $A\in\mathcal A$.

*Passing the tests gives convergence.* If $A\in\mathcal A$, the
rule for open sets applies to an open neighbourhood inside any
given neighbourhood of $o$.

*Convergence gives finite intersections.* For each $\xi\in T$,
the set $(D\setminus Q_\xi)\cup\{o\}$ is an open neighbourhood
of $o$, by the definition of $\mathcal A$. Thus $A\to o$ implies
that $A\cap Q_\xi$ is finite even if $o\in Q_\xi$. $\blacksquare$

## The columns and the corner

Each column $C_n$ converges to $o$ because every strip meets it
finitely. In particular $o$ is nonisolated. All other singletons
are open and closed, so the space is Hausdorff and
[almost discrete](../properties/almost-discrete.md).
It is [Fréchet–Urysohn](../properties/frechet-urysohn.md) by the
[criterion for topologies defined by converging sets](frechet-from-converging-sets.md).
$\blacksquare$
