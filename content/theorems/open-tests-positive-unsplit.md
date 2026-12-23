---
name: 'Avoiding simultaneous splitting by open tests'
kind: general
concerns:
  properties: [polish, baire]
status: lean
lean: TopologyByExample.ParameterizedHL.DiagonalIdeal.unsplit
---
## Statement

Let $I$ be an ideal on $\mathbb N$ containing the finite sets and
[admitting positive diagonals](almost-disjoint-positive-diagonals.md),
and let $S\notin I$. For $b\in\{0,1\}$ and $n\in\mathbb N$ let
$G_{b,n}$ be open in a [Polish space](../properties/polish.md) $X$.
Say that $x$ *splits* $T$ if both sets
$\{n\in T:x\in G_{b,n}\}$ are infinite.

Suppose every infinite $Y\subseteq S$ has an infinite subset split
by no $x\in X$. Then some $R\subseteq S$ outside $I$ is split by no
$x\in X$.

## Proof

If $X$ is empty take $R=S$. Otherwise list a countable base as $(U_i)$,
allowing repetitions. Starting with $R_0=S$, take a positive subset
$R_{i+1}\subseteq R_i$ split by no point of $U_i$ whenever possible.
If there is none, put $R_{i+1}=R_i$. Choose a positive diagonal $R$.
It lies in every $R_i$ up to finitely many points.

Let $Z$ be the set of points splitting $R$. If $U_i$ meets $Z$, the
attempt to avoid splitting at step $i$ failed, since splitting persists
on passing from $R$ to $R_{i+1}$ up to finite errors. Thus every positive
subset of $R$ is split by some point of $U_i$, by first intersecting it
with $R_i$. For each bit $b$ the set
$$
E_{i,b}=\{n\in R: G_{b,n}\cap U_i\cap Z=\emptyset\}
$$
belongs to $I$. Otherwise a point of $U_i$ splitting $E_{i,b}$ would
belong to $Z$ and could never pass the test for bit $b$ on $E_{i,b}$.

Suppose $Z\ne\emptyset$. Choose successively larger points of $R$,
at step $m$ avoiding all $E_{i,b}$ with $i\le m$ and $U_i\cap Z\ne\emptyset$.
This is possible since finite unions of these sets belong to $I$.
Write $Y$ for the range and take an infinite $T\subseteq Y$ split by
no point. For either bit and every $m$, the open set
$\bigcup_{n\in T,\ n>m}G_{b,n}$ is dense relative to $\overline Z$.
Indeed every $U_i$ meeting $\overline Z$ meets $Z$, and for all
sufficiently large $n\in T$ the set $G_{b,n}$ meets $U_i\cap Z$.
The [Baire category theorem](completely-metrizable-implies-baire.md) on the nonempty completely metrizable space
$\overline Z$ gives a point in all these open sets. It splits $T$,
a contradiction. $\blacksquare$
