---
name: Ellis's theorem for compact Hausdorff spaces with separately continuous group multiplication
kind: general
status: lean
lean: TopologyByExample.HomeoGroups.isTopologicalGroup_of_compact_separatelyContinuousMul
concerns:
  properties: [compact, t2, admits-topological-group-structure]
---
## Statement

Let $G$ be a group with a [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) topology. Suppose that for each $a\in G$
the maps $x\mapsto ax$ and $x\mapsto xa$ are continuous.
Then multiplication is jointly continuous and inversion is continuous.

## Proof

We first control the variation of a separately continuous real function
on a compact product. Applying this to a function of the product $xy$
will give, for each neighbourhood $W$ of the identity, a neighbourhood
$V$ of the identity with $VV^{-1}\subseteq W$.

*Uniform control on an open set.* Let $X,Y$ be nonempty compact spaces
and $F:X\times Y\to\mathbb R$ continuous in each variable separately.
We claim that some nonempty open $U\subseteq X$ satisfies
$$
|F(a,y)-F(b,y)|<1\qquad(a,b\in U,\ y\in Y).
$$
Suppose no such $U$ exists.

For every nonempty open $V\subseteq X$ and finite $S\subseteq X$,
there must be $y,z\in Y$ such that
$$
|F(s,y)-F(s,z)|<1/8\quad(s\in S),\qquad
|F(a,y)-F(a,z)|>1/4\quad\text{for some }a\in V.
$$
Indeed, for each $z$ the points $y$ satisfying the first inequalities
form an open neighbourhood of $z$. Choose a finite set $T$ of centres
whose neighbourhoods cover $Y$. If the assertion fails, for each $y$
some $z\in T$ satisfies $|F(a,y)-F(a,z)|\le 1/4$ for every $a\in V$.
Fix $c\in V$ and shrink $V$ to the open neighbourhood of $c$ in $V$
where $|F(a,z)-F(c,z)|<1/8$ for all $z\in T$. For any $a,b$ there and
any $y$, comparing through $F(a,z),F(c,z),F(b,z)$ bounds the difference
by $1/4+1/8+1/8+1/4<1$, a contradiction.

Starting with $V_0=X$, at step $n$ use $V_n$ and
$S=\{a_i:i<n\}$ to choose $y_n,z_n,a_n$ as above. Let $V_{n+1}$ be
the nonempty open part of $V_n$ where the difference for $y_n,z_n$
exceeds $1/4$. By compactness choose $a$ in the closure of every tail
of $(a_n)$ and $(y,z)$ in the closure of every tail of $((y_n,z_n))$.
For each $i$, all $n>i$ give differences less than $1/8$ at $a_i$.
Continuity in the second variable gives $|F(a_i,y)-F(a_i,z)|\le 1/8$.
Continuity in the first then gives $|F(a,y)-F(a,z)|\le 1/8$.
But for fixed $n$, all $a_i$ with $i>n$ belong to $V_{n+1}$.
Passing first to $a$ and then to $(y,z)$ gives
$|F(a,y)-F(a,z)|\ge 1/4$. This contradiction proves the claim.

*Continuity of the group operations.* Given an open neighbourhood $W$
of the identity $1$, use [normality](compact-t2-implies-normal.md) and
[Urysohn's lemma](urysohns-lemma.md) to choose a continuous real function
$f$ with $f(1)=0$ and $f=1$ outside $W$. Apply the claim to $F(x,y)=f(xy)$
on $G\times G$. For $a,b$ in the resulting open set $U$, taking $y=b^{-1}$
gives $|f(ab^{-1})|<1$, so $ab^{-1}\in W$.

Choose $c\in U$. Then $V=Uc^{-1}$ is an open neighbourhood of $1$,
since translation in either direction is continuous, and
$VV^{-1}=UU^{-1}\subseteq W$. This proves continuity of division
$(a,b)\mapsto ab^{-1}$ at $(1,1)$, hence continuity of inversion at $1$
and of multiplication at $(1,1)$. Translations give continuity everywhere,
using $xy=a(a^{-1}x)(yb^{-1})b$ near $(a,b)$ and
$x^{-1}=(a^{-1}x)^{-1}a^{-1}$ near $a$. $\blacksquare$
