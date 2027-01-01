---
name: Convergent play from countable families near compact neighbourhoods
kind: general
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.of_countable_tests
concerns:
  properties: [convergently-strongly-choquet, quasi-sober, locally-compact]
---
## Statement

Let $X$ be [quasi-sober](../properties/quasi-sober.md). Suppose that for
every point $x$ in an open set $U$ there are a compact neighbourhood
$K$ of $x$ and a sequence $(T_j)$ of subsets of $X$ with the following
property. For each $y\in K$ there is some $f\in U$ such that every
neighbourhood of $f$ contains some $T_j$ with $y\in\operatorname{int}T_j$.

Then $X$ is [convergently strongly Choquet](../properties/convergently-strongly-choquet.md).

## Proof

*The strategy.* For each move $x_i\in U_i$ choose $K_i$ and $(T_{ij})_j$
as in the hypothesis. At turn $n$, reply with the intersection of
$U_n\cap\operatorname{int}K_n$ and all $\operatorname{int}T_{ij}$
with $i,j<n$ that contain $x_n$. This is a finite intersection of
open neighbourhoods of $x_n$.

*Points approached by the moves.* Fix $i$. All later marks lie in the
compact set $K_i$, so some $y_i\in K_i$ is a cluster point of the marks.
Let $f_i\in U_i$ be the point supplied by the hypothesis for $y_i$.
Given any neighbourhood $W$ of $f_i$, choose $j$ with
$$y_i\in\operatorname{int}T_{ij}\subseteq T_{ij}\subseteq W.$$
For some $n>\max\{i,j\}$ the mark $x_n$ lies in $\operatorname{int}T_{ij}$.
The reply then forces $U_{n+1}\subseteq W$.

*Convergence.* Any two open sets meeting $A=\{f_i:i\in\mathbb N\}$ each
contain a move. By nesting their intersection contains some $U_m$, hence
$f_m$. Thus $A$ is irreducible. Quasi-sobriety gives a point $z$ with
$\overline{\{z\}}=\overline A$. Every $U_i$ contains $f_i$ and hence
$z$. Conversely every open neighbourhood of $z$ meets $A$, so it
contains a move. This proves convergence. $\blacksquare$
