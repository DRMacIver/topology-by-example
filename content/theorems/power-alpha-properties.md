---
name: 'The bounding number and the five $\alpha$-properties of powers'
kind: general
status: lean
lean: TopologyByExample.WideDiscrete.alpha_iff
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, first-countable, t0]
---
## Statement

Let $X$ be a first-countable $T_0$ space with at least two points.
For each $k\in\{1,1.5,2,3,4\}$ the product $X^I$ has
[property $\alpha_k$](../properties/alpha-4.md) if and only if
$|I|<\mathfrak b$, where $\mathfrak b$ is the least cardinality of
a family in $\mathbb N^\mathbb N$ unbounded under eventual domination.

## Proof

*Below the bounding number.* Suppose $|I|<\mathfrak b$ and $S_n$ are sequences converging to $p$,
viewed as countably infinite sets. Enumerate each without repetition.
For each coordinate choose a countable neighbourhood base at the
corresponding value of $p$. Each inverse image of such a neighbourhood
determines a function sending $n$ to a position after which the
enumeration of $S_n$ stays in the inverse image. There are fewer than
$\mathfrak b$ functions. Choose an eventual bound $g$ for all of them.

The union of the tails starting at $g(n)$ contains all but finitely
many points of each $S_n$. Each chosen neighbourhood misses only
finitely many points of the union, since only finitely many rows
can contribute exceptions. Finite intersections give convergence.
This proves [$\alpha_1$](../properties/alpha-1.md).

*At or above the bounding number.* Take an unbounded family $F$ of size $\mathfrak b$
and reserve distinct coordinates for its members and for the pairs
$(n,k)$ of natural numbers. Choose $a,b\in X$ with a neighbourhood
of $b$ missing $a$. Starting from the constant point $b$, form
$x_{nk}$ by changing the coordinate $(n,k)$ to $a$, and also changing
each coordinate $f\in F$ for which $k\le f(m)$ for some $m\le n$.
For fixed $n$ the resulting row converges to the constant point.

If a set converging to that point met infinitely many rows, choose
from it points $x_{n(m),k(m)}$ with strictly increasing $n(m)\ge m$.
The pair coordinates make them distinct. For each $f\in F$ the
chosen points eventually have value $b$ in coordinate $f$. Thus
$k(m)>f(m)$ eventually, contradicting unboundedness. Even
[$\alpha_4$](../properties/alpha-4.md) fails. The other three
properties lie between these two. $\blacksquare$
