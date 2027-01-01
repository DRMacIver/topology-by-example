---
name: 'Finite deletions in the countable power of the grid with interleaved paths'
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
  operators: [countable-power]
status: lean
lean: TopologyByExample.Alpha.Transversal.UncountableCutoff.Model.thin_power
---
## Statement

Let $X$ be the [grid with interleaved paths](transversal-uncountable-grid.md).
Fix $x\in X^{\mathbb N}$ and sets $(R_r)_{r\in\mathbb N}$ converging
to $x$. Thus each neighbourhood of $x$ misses only finitely many
points of each $R_r$. The sets may overlap and may be finite.

Suppose no set converging to $x$ meets infinitely many $R_r$ in
infinite sets. Then there are $R'_r\subseteq R_r$ with
$R_r\setminus R'_r$ finite for each $r$ such that every set
converging to $x$ meets $R'_r$ for only finitely many indices $r$.

## Proof

We express convergence to $x$ by [tests on labelled points](transversal-uncountable-deletions.md).
The labels record the paths, and an additional sequence of
neighbourhoods controls repetitions of a value in one coordinate.

*Labelling the grid.* Use the notation $Z,S,V_v,o$ of the
[grid](transversal-uncountable-grid.md). Each finite word $p$
has an extension $\ell(p)\in S$. Indeed, the map prepending $p$
to its input is a continuous injection $Z\to Z$. Apply the
[condition on isolated points of fibres](transversal-uncountable-graph.md)
to the constant sequence of copies of this map. Every nonempty
fibre is a singleton.

For each fixed $p$ use the label $\ell(p,m)=\ell(p)$ at every height.
Then $B\subseteq X$ converges to $o$ precisely when for each $v\in Z$
some depth $n$ satisfies
$$
 d\in B,\quad \ell(d)\restriction n=v\restriction n
 \quad\Longrightarrow\quad d\in V_v.
$$
This condition implies the cone test because labels extend words.
Conversely, if $B$ passes the cone test, it suffices to consider
$v\notin S$ since $V_v=X$ on $S$. Take a depth $k$ for that test
at $v$. Only finitely many words have length less than $k$, and
their labels lie in $S$. Take $n\ge k$ large enough to distinguish
$v$ from each of those labels. Agreement through the first $n$
bits now puts $d$ in $C(v,k)$, as required.

*Tests on tuples.* Fix an injection $h:X\to\mathbb N$. For
$y\in X^{\mathbb N}$ put $\lambda_i(y)=\ell(y_i)$, and use
$$
 \begin{aligned}
 L_{i,v}&=\{y:y_i\in V_v\},\\
 T_n&=\{y:\text{for every }i\le n,\ y_i=x_i
       \text{ or }(x_i=o\text{ and }h(y_i)>n)\}.
 \end{aligned}
$$
Each $T_n$ is a neighbourhood of $x$. It fixes the isolated
coordinates among $i\le n$ and excludes only finitely many values
different from $o$ at each remaining coordinate among them.

*Convergence implies the tests.* If $A$ converges to $x$, then
$A\setminus T_n$ is finite for each $n$. Each coordinate image of
$A$ converges to $x_i$ by continuity. When $x_i=o$, the label
condition follows from the one just proved for $B$. At an isolated
$x_i$ the coordinate image is finite, so it too converges to $o$
and satisfies that condition.

*The tests imply convergence.* Suppose $A$ passes the tests.
At an isolated $x_i$ only finitely many tuples in $A$ can disagree
with $x_i$, since each such tuple lies outside $T_i$. At $x_i=o$
the label condition gives convergence of the coordinate image to
$o$. Any neighbourhood of $o$ misses only finitely many values in
that image. For each missed value $d$, tuples with $y_i=d$ lie
outside $T_{\max(i,h(d))}$, so there are only finitely many in $A$.
A basic neighbourhood of $x$ restricts finitely many coordinates
and hence misses only finitely many points of $A$.

*Deleting points.* The hypothesis on $S$ gives
[positive boxes](transversal-uncountable-boxes.md), and $L_{i,v}$
is the whole power for $v\in S$. The
[finite deletion theorem](transversal-uncountable-deletions.md)
therefore applies with precisely the given rows. $\blacksquare$

In particular $X^{\mathbb N}$ satisfies the
[partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).
For disjoint countably infinite rows the remainders are still infinite.
When the first alternative fails, no converging set can meet
infinitely many of these remainders.
