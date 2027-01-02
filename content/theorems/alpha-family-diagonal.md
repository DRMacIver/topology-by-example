---
name: 'Uniform $\alpha_2$ and $\alpha_4$ agree for classes of membership sets'
kind: general
concerns:
  properties: [alpha-2, alpha-3, alpha-4, countable]
status: lean
lean: TopologyByExample.Alpha.Orthogonal.two_iff_four
---
## Statement

Let $\mathcal P$ be a class of subsets of a set $X$, closed under
nonempty finite unions. Test all families $A_x\subseteq\mathbb N$
for $x\in X$ with
$$
\{x:m\in A_x\}\in\mathcal P\qquad(m\in\mathbb N).
$$
Use the topology on $\mathbb N$ in which nonzero points are
isolated and a set containing $0$ is open if it almost contains
every set meeting each $A_x$ finitely. Thus convergence to $0$
means meeting each $A_x$ finitely, as in the
[compactified Ψ-space test](compact-psi-alpha-correspondence.md).
We allow arbitrary families here, including repetitions and finite
members.

The following conditions are equivalent.

1. Every such space has [$\alpha_2$](../properties/alpha-2.md).
2. Every such space has [$\alpha_4$](../properties/alpha-4.md).

## Proof

For the stated convergence test observe that the sets
$\{0\}\cup(\mathbb N\setminus A_x)$ are neighbourhoods of
zero. A convergent set therefore meets each $A_x$ finitely.
The converse is built into the topology.

*From $\alpha_2$ to $\alpha_4$.* Use
[$\alpha_2\Rightarrow\alpha_3$](alpha-2-implies-alpha-3.md) and
[$\alpha_3\Rightarrow\alpha_4$](alpha-3-implies-alpha-4.md).

*From $\alpha_4$ to a diagonal.* Suppose condition 2 holds.
Given $V_{i,k}\in\mathcal P$ such that each $x$ belongs to only
finitely many $V_{i,k}$ in each row $i$, we show that there is
$g:\mathbb N\to\mathbb N$ with each $x$ outside $V_{i,g(i)}$
for all sufficiently large $i$.

Identify $\mathbb N$ with the pairs $(n,k)$ of natural numbers.
Put
$$
(n,k)\in A_x\quad\Longleftrightarrow\quad
x\in\bigcup_{i\le n}V_{i,k}.
$$
The memberships have the required form, and each row with first
coordinate fixed meets each $A_x$ finitely. Apply $\alpha_4$ to
obtain a set $B$ converging to zero and meeting infinitely many
rows. For each $i$ take $(n_i,g(i))\in B$ with $n_i\ge i$.
Eventually this pair lies outside $A_x$ since $B\cap A_x$ is
finite. In particular $x\notin V_{i,g(i)}$ eventually.

*From a diagonal to $\alpha_2$.* Take infinite rows converging to
zero and choose from each row $i$ an injective sequence $a_{i,k}$.
Apply the diagonal assertion to the array indexed by $(i,j)$
with entry
$$
V_{(i,j),k}=\{x:a_{i,k+j}\in A_x\}.
$$
For fixed $(i,j)$ each $x$ belongs to only finitely many entries
by convergence of row $i$ and injectivity of its enumeration.
Hence the chosen points $a_{i,g(i,j)+j}$ meet each $A_x$ finitely.
For every $i$ their indices are unbounded as $j$ varies, so the
set of chosen points meets every row infinitely. $\blacksquare$

[Closed memberships](alpha-gamma-closed-tests.md) yield a selection
principle for open covers. [Open memberships](alpha-open-tests.md)
lead to Borel bounds.
