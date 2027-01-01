---
name: Core-compact convergently strongly Choquet spaces are locally compact
kind: implication
hypotheses: [core-compact, convergently-strongly-choquet]
conclusion: locally-compact
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.locallyCompactSpace
---
## Statement

Every [core-compact](../properties/core-compact.md)
[convergently strongly Choquet](../properties/convergently-strongly-choquet.md)
space is [locally compact](../properties/locally-compact.md).

## Proof

Write $V\ll U$ if $V\subseteq U$ and every open cover of $U$ has a
finite subfamily covering $V$. Given $x$ in an open set $U$, take an
open neighbourhood $V$ of $x$ with $V\ll U$. Starting with $U_0=U$,
use [interpolation](way-below-interpolation.md) repeatedly to find
open sets satisfying $V\ll U_{n+1}\ll U_n$.

Fix a convergent strategy and shrink its replies by intersecting
them with $U$ whenever the marked point belongs to $U$. Every play
against this strategy still follows the original one. Build a tree
of plays, starting with the whole space as the root region. At level
$n$ the regions cover $U_n$. For each $y\in U_n$ choose one such
region containing $y$ and extend its play by marking $y$ there.
The replies cover $U_n$, so finitely many cover $U_{n+1}$. Keep
these as the regions at the next level.

Let $W_n$ be the union of the regions at level $n$. Then
$L=\bigcap_n W_n$ contains $V$ and lies in $W_1\subseteq U$.
As in the [proof of countable type](convergently-strongly-choquet-implies-countable-type.md),
$L$ is compact. Indeed, if an ambient open cover of $L$ had no finite
subcover, every level would contain a region with no finite subcover.
Such regions form a subtree. By König's lemma it has an infinite
branch. The strategy gives a point in all the regions along this branch,
hence in $L$, and some region lies inside a single cover member
containing that point. This contradiction proves that $L$ is a compact
neighbourhood of $x$ inside $U$. $\blacksquare$
