---
name: 'Countable strong fan tightness in a power with incompatible diagonals'
kind: general
concerns:
  properties: [alpha-4, countable-strong-fan-tightness, sequential]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Crossed.Strong.realize
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
There exists a
[matrix space with incompatible diagonals](../families/paired-alpha-matrices/index.md)
$X$ whose countable power has
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

Use the notation of the [disjoint block lemma](alpha-4-incompatible-blocks.md).
Call side $0$ the left and side $1$ the right.
We construct two families of row-finite supports on $D=\mathbb N^2$.
Here *row-finite* means meeting each $R_n$ in a finite set. Distinct
left supports must meet finitely, as must any left and right support.
Treat all subsets $A\subseteq D$ and all pairs of a target tuple $x$
and a candidate array $(s_{nm})$ in order type the initial ordinal of
cardinality $\mathfrak c$. There are only $\mathfrak c$ tasks since
each is coded by countably many natural numbers. Each task adds at
most countably many supports, so at each stage there are fewer than
$\mathfrak c=\mathfrak p$ earlier supports.

*Construction.* For $A\subseteq D$ act only if $A$ is row-finite
and every finite union of earlier left supports misses infinitely
many points of $A$. The sets obtained from $A$ by deleting one
earlier left support then have the strong finite intersection
property. Choose an infinite pseudo-intersection inside $A$ and
add it as a right support. If there are no earlier left supports
use $A$ itself.

For $x,(s_{nm})$ act only if the finite requests of the block lemma
can be met for the earlier supports. Apply the lemma and add the
disjoint blocks $P_a$ as left supports. The conclusion of the lemma
ensures all required finite intersections with previously chosen
supports. Empty supports may be added on either side to use a common
index set at each stage.

*Tests.* Write $\mathcal F_b$ for the final family of supports on
side $b$. Take $\mathcal J_1=\mathcal F_0$ and let $\mathcal J_0$
consist of all row-finite sets meeting each left support finitely.
As in the [definition of the family](../families/paired-alpha-matrices/index.md),
a set is admissible on side $b$ if it meets each test in
$\mathcal J_b$ finitely. Each row is admissible on both sides, and
each support is admissible on its own side and a test on the other.
A row-finite set admissible on the right belongs to $\mathcal J_0$.
If it is also admissible on the left it must therefore be finite.

Suppose $U_b$ contains all but finitely many points of every set
admissible on side $b$. Then $D\setminus U_1$ is row-finite and meets each right
support finitely. Thus some finite union of left supports must cover all but
finitely many points of $D\setminus U_1$. Otherwise its stage would have put an infinite subset
of it among the right supports.

*Joint approximation.* On side $b$ isolate each point except $o$.
The neighbourhoods of $o$ are the sets containing $o$ that satisfy
the condition on $U_b$. Suppose a target and candidates meet the
finite feasibility hypothesis for the final supports. At their stage
the hypothesis held, so we selected $y_j=s_{n_j m_j}$ with $n_j$
strictly increasing. We claim that every product neighbourhood of
$x$ contains
$$
 y_{\langle a,t\rangle}\quad\text{for all but finitely many }a
 \text{ and, for each such }a,\text{ all but finitely many }t.
$$

It suffices to verify this for one coordinate, since the conclusion
survives finite intersections. If $x_i\ne o$ the singleton requests
force eventual equality. If $x_i=o$ they ensure eventual avoidance
of each finite set missing $o$. In the first alternative of the block
lemma the values eventually lie in an admissible set, so this gives
convergence at that coordinate.

In the second alternative the values eventually lie in $P_a$ as
$t$ increases with $a$ fixed. On the left every neighbourhood of
$o$ contains all but finitely many points of each $P_a$. On the
right the complement of a neighbourhood is covered modulo finite
by finitely many left supports. It therefore meets $P_a$ finitely
for all but finitely many $a$, since the blocks are disjoint and
distinct left supports meet finitely. Again the singleton requests
handle all the remaining exceptions for each such $a$.

*The two remaining family conditions.* Take the target constantly $o$.
For infinite admissible sets $S_n$ on one side, let $s_{nm}$ at a
single coordinate on that side enumerate $S_n\setminus\{o\}$ without
repetitions as $m$ varies. Put $o$ elsewhere. Every finite list of
requests can be met since the opposite supports are tests. The set $E$
of selected values at this coordinate has $o$ in its closure and
omits $o$. It must contain an infinite admissible subset. Otherwise
$D\setminus E$ would be a neighbourhood of $o$. Such a subset meets
infinitely many $S_n$ since we took at most one point from each row
of candidates.

Now enumerate $R_{n+1}$ at two coordinates on opposite sides, using
the same point at both and putting $o$ elsewhere. Again the finite
requests can be met. The selected points make a row-finite set
omitting $o$ and meeting $U_0\cap U_1$ whenever the $U_b$ satisfy
the stated conditions. Indeed one may first add $o$ to both $U_b$
and apply joint approximation. Thus all four conditions hold.

*The countable power.* Identify the corners of the two sides to give
$X$. Sending each point to its two retractions, one on each side,
embeds $X$ in their product. The retractions send the other side to
$o$. Each is continuous by the definition of the topology. Away from
the common corner the images are isolated in this subspace, and
neighbourhoods at the corner are given by one neighbourhood on each
side.

Suppose $z\in\overline{A_n}$ in $X^{\mathbb N}$ for every $n$.
This power has a [countable network](countable-power-countable-network.md)
since $X$ is countable, and hence has
[countable tightness](locally-countable-network-implies-countable-tightness.md).
In each $A_n$ choose a countable subset with $z$ in its closure,
enumerated by $m\in\mathbb N$ with repetitions allowed.

Apply the two retractions in each coordinate to encode $z$ and the
chosen points as the target $x$ and the candidates $s_{nm}$. Each
request describes a neighbourhood condition. At an isolated point it
requires equality, and at $o$ it excludes a singleton or an opposite
support except for $o$ itself. The closure hypothesis thus gives
finite feasibility in each row. By joint approximation the selected
points have $z$ in their closure. They come from distinct rows, so
we can finish by choosing arbitrarily in each unused row.
$\blacksquare$

Every such $X$ has [$\alpha_4$](../families/paired-alpha-matrices/values/alpha-4.md),
while its countable power is
[not sequential](../families/paired-alpha-matrices/results/nonsequential-power.md)
and [fails $\alpha_4$](../families/paired-alpha-matrices/results/power.md).
