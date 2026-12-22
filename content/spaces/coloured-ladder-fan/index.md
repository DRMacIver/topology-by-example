---
name: Coloured ladder fan
construction: base
requires: [diamond]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Coloured.Space required_pos_diamond
  module: TopologyByExample.Spaces.ColouredLadder
forms:
  subject: the coloured ladder fan
---
## Definition

Assume [diamond](../../axioms/diamond.md). Let $I=\omega_1$.
Choose countable sets $A_i\subseteq I$ and colours $t_i\in\mathbb N$
for $i\in I$. Call the sets supports. Distinct indices give supports
with finite intersection. Require the following conditions.

* Every uncountable subset of $I$ meets some support of each colour
  in infinitely many points.
* If a countable subset of $I$ meets each support of colour greater
  than $n$ in only finitely many points, then finitely many supports
  cover all but finitely many points of that subset.
* The supports have the simultaneous choice property below.

Write $A(F)=\bigcup_{i\in F}A_i$. Say that a family of sets avoids
$D$ if some member is disjoint from $D$. For the simultaneous choice
property, let $(\mathcal E_m)_{m\in\mathbb N}$ be families of countable
subsets of $I$. Suppose that for every $m$ and every finite
$F\subseteq I$ some finite subfamily of $\mathcal E_m$ avoids
$A(F)\cup B$ for every $B\subseteq I$ of size at most $m$.
We require that one can choose finite $\mathcal S_m\subseteq\mathcal E_m$
so that for every finite $F\subseteq I$ and every $k,N\in\mathbb N$
there is an $m\ge N$ for which $\mathcal S_m$ avoids $A(F)\cup B$
for every $B\subseteq I$ of size at most $k$.

[Such supports exist](results/system.md). Adjoin distinct points
$p_n$ for $n\in\mathbb N$ to $I$. A set $U$ is open if and only if,
whenever $p_n\in U$, it contains all but finitely many points of
each support of colour $n$.

## Description

The isolated points form an uncountable
[relatively compact set](sigma-relatively-compact.md), but each
[compact set](sigma-compact.md) contains only countably many of
them. The fan is [Fréchet–Urysohn](frechet-urysohn.md).
The simultaneous choice property gives the
[$k$-Menger property](k-menger.md) by applying it to the sets of
isolated points omitted by members of the given covers.
