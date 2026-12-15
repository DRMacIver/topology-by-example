---
name: Recovering the number of punctures
kind: general
concerns: {properties: [compact, t2, connected]}
status: lean
lean: TopologyByExample.PuncturedTori.card_eq
---
## Statement

Let $X$ and $Y$ be [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) spaces. Suppose each point $x$ in
either space has a basis of open neighbourhoods $U$ for which
$U\setminus\{x\}$ is preconnected.
Let $A\subseteq X$ and $B\subseteq Y$ be finite sets with dense
complements. If $X\setminus A$ and $Y\setminus B$ are homeomorphic
then $|A|=|B|$.

## Proof

Fix a homeomorphism $h:X\setminus A\to Y\setminus B$. Choose
pairwise disjoint open neighbourhoods $V_a$ of the points $a\in A$.
The complement $K$ of their union is compact and lies in the domain
of $h$. Thus $h(K)$ is closed in $Y$ and misses $B$.

For each $b\in B$ take an open neighbourhood $W_b$ missing $h(K)$
and $B\setminus\{b\}$ with $W_b\setminus\{b\}$ preconnected. Then
$$
T_b=h^{-1}(W_b\setminus\{b\})
$$
is preconnected and lies in the union of the $V_a$, so meets at most
one of them.

The complement in $Y$ of the union of the $W_b$ is compact and
contained in $Y\setminus B$. Its inverse image is closed in $X$
and misses $A$. Hence each $a\in A$ has an open neighbourhood
inside $V_a$ avoiding this inverse image. By density such a
neighbourhood meets $X\setminus A$, and therefore meets some $T_b$.
Choosing one such $b$ for each $a$ gives an injection $A\to B$.
Applying the same argument to $h^{-1}$ proves equality. $\blacksquare$
