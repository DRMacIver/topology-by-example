---
name: Choosing Cantor antichains below a sequence independently of the open set
kind: general
concerns:
  properties: [first-countable, locally-compact, scott, d-space, contains-cantor-set]
status: lean
lean: TopologyByExample.FirstCountableScott.uniform_cantor_below
---
## Statement

Let $(p_i)$ be a sequence in a [first-countable](../properties/first-countable.md)
[locally compact](../properties/locally-compact.md)
[Scott](../properties/scott.md) [$d$-space](../properties/d-space.md)
$X$, and let $D\subseteq X$ be countable. The following are equivalent.

1. For every nonempty open $V$, for all sufficiently large $i$,
   there is an uncountable compact antichain in $V\cap\downarrow p_i$.
2. $X$ has a greatest point and there are a sequence $(a_i)$
   converging to every point and pairwise disjoint compact antichains
   $C_i\subseteq X\setminus D$ homeomorphic to
   [Cantor space](../spaces/cantor-set/index.md) such that
   $$
   a_i\le c\le p_i\qquad(c\in C_i)
   $$
   for all sufficiently large $i$. Every nonempty open set contains
   the whole of $C_i$ for all sufficiently large $i$.

In (1) the antichain can depend on $V$. In (2) the same $C_i$ work
for every $V$. One may take $D$ to contain all the terms $p_i$.

## Proof

Assume (1). Every nonempty open $V$ contains $p_i$ for all
sufficiently large $i$, by upperness. Thus $(p_i)$ converges to
every point. By [sobriety](first-countable-locally-compact-scott-d-space-implies-sober.md)
there is a greatest point $z$. Every nonempty open set contains $z$.

Take a decreasing open neighbourhood base $(B_j)$ at $z$. Choose
$N_j$ so that for every $i\ge N_j$ there is an uncountable compact
antichain in $B_j\cap\downarrow p_i$. For $i\ge N_0$ put
$$
k(i)=\max\{j\le i:N_j\le i\}.
$$
Then $k(i)$ tends to infinity, since $k(i)\ge j$ once
$i\ge\max\{j,N_j,N_0\}$.

Apply the [closure theorem](scott-cantor-antichain-closure.md)
to an antichain in $B_{k(i)}\cap\downarrow p_i$. It gives a Cantor
antichain there with a common lower bound $a_i\in B_{k(i)}$.
Repeat any of these choices at the finitely many earlier indices.
For each nonempty open $V$ there is some $B_j\subseteq V$.
Eventually $a_i\in B_{k(i)}\subseteq B_j$, so $(a_i)$ converges
to every point. By upperness, eventually the entire Cantor
antichain lies in $V$.

Finally [shrink the copies](disjoint-cantor-refinement.md) to
pairwise disjoint Cantor copies missing $D$. This preserves all
the required inclusions and inequalities. Conversely the $C_i$
in (2) witness (1), since a Cantor copy has cardinality
$\mathfrak c$. $\blacksquare$

The [Scott powerset of the naturals](../spaces/power-nat-scott/results/compact-antichains.md)
gives an explicit example. For each term the existence in (1)
can also be [tested using closed subspaces](scott-local-compact-antichains.md).
