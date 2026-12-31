---
name: 'Coding discrete sets of sequential limits by $Q$-sets'
kind: general
concerns:
  properties: [completely-normal]
status: lean
lean: TopologyByExample.GammaTowers.codes_of_seqClosure
---
## Statement

Suppose $X$ is [completely normal](../properties/completely-normal.md),
$C\subseteq X$ is countable and $D\subseteq X$ is discrete. If each
point of $D$ is a limit of a sequence from $C$, then $D$ admits
an injection into Cantor space whose image is a
[$Q$-set](../axioms/uncountable-q-set.md).

## Proof

Choose an injection $f\colon C\to\mathbb N$. For each $d\in D$ choose
$u_d\colon\mathbb N\to C$ converging to $d$. Code $d$ by the
characteristic function of the graph
$$G_d=\{(n,f(u_d(n)))\mid n\in\mathbb N\},$$
using a fixed pairing of $\mathbb N^2$ with $\mathbb N$.

For $A\subseteq D$, discreteness implies that $A$ and $D\setminus A$
each miss the closure of the other. Take disjoint open neighbourhoods
$U,V$ of these two sets. Put $Z=\mathbb N\times f[U\cap C]$.
For $d\in A$ the graph $G_d$ is almost contained in $Z$. For
$d\in D\setminus A$ the graph meets $Z$ only finitely often, since
$u_d$ is eventually in $V$. Thus
$$d\in A\quad\Longleftrightarrow\quad G_d\cap Z\text{ is infinite}.$$

Taking singleton sets $A$ shows that the code is injective. The test
on the right defines a $G_\delta$ set of codes, since for every $k$
some bit at a position in $Z$ beyond $k$ must be one. As $A$ was
arbitrary, every subset of the image is relatively $G_\delta$. $\blacksquare$
