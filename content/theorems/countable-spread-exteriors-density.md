---
name: A density bound from countable sets in the exteriors of regular open sets
kind: general
concerns:
  properties: [countable-spread, density-at-most-c, semiregular, semi-hausdorff]
status: lean
lean: TopologyByExample.SpreadDensity.of_regular_samples
---
## Statement

Let $X$ have [countable spread](../properties/countable-spread.md).
Suppose that for each $x\in X$ there is a countable set $B_x\subseteq X$
with the following properties.

- Every point outside $\overline{B_x}$ has a
  [regular open](../properties/semiregular.md) neighbourhood disjoint from $B_x$.
- For every regular open set $U$ disjoint from $B_x$, some countable
  subset of $X\setminus\overline U$ has $x$ in its closure.

Then $X$ has [density at most the continuum](../properties/density-at-most-c.md).

## Proof

If $X$ is empty the claim is immediate. We use the
[covering observation for countable spread](r1-countable-spread-implies-density-at-most-c.md).
Given a subset $S$ and an open neighbourhood $V_y$ of each $y\in S$,
there is a countable $D\subseteq S$ with
$$
S\subseteq\overline D\cup\bigcup_{y\in D}V_y.
$$

For each $x$ apply this observation to $X\setminus\overline{B_x}$,
using the regular open neighbourhoods in the first hypothesis.
Put $C_x=B_x\cup D$ and list the chosen neighbourhoods at points
of $D$ as $U_j(x)$ for $j\in\mathbb N$, padding with empty sets as
needed. Every point outside $\overline{C_x}$ lies in some $U_j(x)$.
Write $V_j(x)=X\setminus\overline{U_j(x)}$. By the second hypothesis
choose points $y_{j,n}(x)\in V_j(x)$ for $n\in\mathbb N$ with $x$
in the closure of their set, allowing repetitions.

Starting from a single point, form a set $H$ in $\omega_1$ stages.
For each point $x$ already chosen, add $C_x$ and all $y_{j,n}(x)$.
Given any sequence $(x_k,j_k,n_k)$ with the $x_k$ already chosen,
put $T=\{y_{j_k,n_k}(x_k):k\in\mathbb N\}$. Add one point $z$
satisfying
$$
y_{j_k,n_k}(z)\notin\overline T\cup V_{j_k}(x_k)
\quad\text{for every }k
$$
if such a point exists. Take unions at limits. Since
$\mathfrak c^{\aleph_0}=\mathfrak c$, the resulting set $H$ has size
at most $\mathfrak c$. Every sequence of points in $H$ occurs by some
countable stage, so both requirements hold in $H$.

Suppose $p\notin\overline H$. For each $x\in H$ choose $j$ with
$p\in U_j(x)$, possible since $C_x\subseteq H$. Then choose $n$ with
$$
y_{j,n}(p)\in U_j(x)\setminus\overline H.
$$
This is possible since the right-hand side is a neighbourhood of $p$.
Group the points of $H$ by their chosen pair $(j,n)$.

For each nonempty group $A$ with pair $(j,n)$, apply the covering
observation to $\{y_{j,n}(x):x\in A\}$, assigning to each value one
neighbourhood $V_j(x)$ from a point $x$ giving that value. Retain the
triples $(x,j,n)$ corresponding to the selected countable set of values.
List all retained triples as $(x_k,j_k,n_k)$, repeating if necessary.
Each nonempty group contributes at least one triple.

The point $p$ satisfies the displayed avoidance condition for this
list, since $T\subseteq H$ and $U_j(x)$ misses $V_j(x)$. Thus some
$z\in H$ also satisfies it. In the group containing $z$, the covering
observation puts $y_{j,n}(z)$ either in $\overline T$ or in one of
the retained neighbourhoods for that group. Both are impossible,
so $H$ is dense. $\blacksquare$
