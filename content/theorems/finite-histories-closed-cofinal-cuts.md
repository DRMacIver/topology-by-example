---
name: A closed cofinal set respecting bounds on finite sequences
kind: general
concerns: {properties: [linearly-orderable]}
status: lean
lean: TopologyByExample.ChartWGroup.closed_cofinal_bounds
---
## Statement

Let $L$ be a nonempty linear order without a greatest element, with
the [order topology](../properties/linearly-orderable.md). Assume
that each nonempty set bounded above has a supremum and every
countable set is bounded above.

Give the members of a set $M$ ranks $\rho:M\to L$ so that
$\{m:\rho(m)<b\}$ is countable for each $b\in L$. Assign to every
finite sequence $s$ of members of $M$ a bound $f(s)\in L$, including
a bound for the empty sequence. There is a closed cofinal set
$C\subseteq L$ such that for $c\in C$, if every entry of $s$ has
rank less than $c$, then $f(s)<c$.

## Proof

Choose $g(s)>f(s)$ for every $s$. Let $C$ consist of all $c$ such
that $g(s)\le c$ whenever all entries of $s$ have rank less than
$c$. Each failure is witnessed by finitely many strict inequalities
in $c$, so $C$ is closed.

Starting at any $x_0\in L$, choose $x_{n+1}\ge x_n$ bounding the
$g(s)$ for all sequences whose entries have rank below $x_n$.
There are only countably many such sequences. The supremum
$c=\sup_n x_n$ exists. Each sequence with all ranks below $c$
already has all ranks below some $x_n$, hence $g(s)\le x_{n+1}\le c$.
This gives $c\in C$ above the prescribed starting point. $\blacksquare$
