---
name: 'Radial groups are Fréchet–Urysohn spaces or P-spaces'
kind: implication
hypotheses: [radial, admits-topological-group-structure, ~p-space]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.Alpha.RadialGroup.frechet
lean_proof: "@TopologyByExample.Alpha.RadialGroup.frechet X t h1 h2 h3"
---
## Statement

Every [radial](../properties/radial.md)
[topological group](../properties/admits-topological-group-structure.md)
is a [P-space](../properties/p-space.md) or a
[Fréchet–Urysohn space](../properties/frechet-urysohn.md).

## Proof

Assume $G$ is a radial group in which some $G_\delta$ set is not open.
We will use this set to recover an ordinary sequence at each closure
point of each subset of $G$.

*Separating a sequence from its limit.* Take $D=\bigcap_m U_m$ with
each $U_m$ open and choose $x\in D\setminus\operatorname{int}D$. Then
$x\in\overline{G\setminus D}$. The
[countable neighbourhood argument](radial-countable-neighbourhoods-sequence.md)
applied to the $U_m$ gives a sequence $y_n\to x$ outside $D$. For each
$n$ some $U_m$ misses $y_n$, so by
[regularity](admits-group-implies-completely-regular.md) there is a
closed neighbourhood $V_n$ of $x$ missing $y_n$.

*Recovering a sequence in an arbitrary set.* Let $p\in\overline A$.
Put
$$
B_n=(y_n p^{-1} A)\setminus V_n,\qquad B=\bigcup_n B_n.
$$
The translate $y_n p^{-1} A$ has $y_n$ in its closure, and removing
$V_n$ preserves this because $G\setminus V_n$ is a neighbourhood
of $y_n$. Hence $y_n\in\overline B$ for all $n$ and $x\in\overline B$.

Now $\bigcap_n V_n$ misses $B$. The same countable neighbourhood
argument gives $z_j\in B$ with $z_j\to x$. Choose $n_j$ and $a_j\in A$
with $z_j=y_{n_j}p^{-1}a_j\in B_{n_j}$. For each $m$ the terms $z_j$
eventually belong to $\bigcap_{i\le m} V_i$, so eventually $n_j>m$.
It follows that $y_{n_j}\to x$ and
$$
a_j=p y_{n_j}^{-1} z_j\longrightarrow p x^{-1} x=p.
$$
This proves the Fréchet–Urysohn property. $\blacksquare$

## Consequence

Every radial group has [$\alpha_4$](../properties/alpha-4.md).
A Fréchet–Urysohn group is
[strongly Fréchet–Urysohn](frechet-urysohn-group-implies-strongly-frechet-urysohn.md)
and hence [has $\alpha_4$](strongly-frechet-urysohn-implies-alpha-4.md).
A P-space [has $\alpha_1$](p-space-implies-alpha-1.md), which gives
[$\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md), then
[$\alpha_2$](alpha-1-5-implies-alpha-2.md),
[$\alpha_3$](alpha-2-implies-alpha-3.md) and
[$\alpha_4$](alpha-3-implies-alpha-4.md).
