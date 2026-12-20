---
name: Coloured ladder fan with single selections
construction: base
requires: [diamond]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Coloured.Single.Space required_pos_diamond
  module: TopologyByExample.Spaces.SingleFan
forms:
  subject: the coloured ladder fan with single selections
---
## Definition

Assume [diamond](../../axioms/diamond.md). As in the
[coloured ladder fan](../coloured-ladder-fan/index.md), take
$I=\omega_1$ and distinct additional points $p_n$ for $n\in\mathbb N$.
For each $i\in I$ take a countable support $A_i\subseteq I$ of colour
$t_i\in\mathbb N$. Write $A(F)=\bigcup_{i\in F}A_i$. Call a set
*small* if it lies in $A(F)\cup B$ for finite $F,B\subseteq I$.

We [choose supports](results/system.md) with the following properties.

* Supports at distinct indices have finite intersection, and every uncountable
  subset of $I$ meets some support of each colour in infinitely many points.
* For each colour $n$, any countable set meeting every support of
  colour $n$ in only finitely many points is small.
* Let $\mathcal E_m$ for $m\in\mathbb N$ be families of small sets.
  Suppose that for every $m$ and every finite $F,B\subseteq I$ some
  member of $\mathcal E_m$ misses $A(F)\cup B$. Then one can choose
  $S_m\in\mathcal E_m$ so that for every finite $F,B\subseteq I$,
  arbitrarily late $S_m$ miss $A(F)\cup B$.

Declare $U$ open if and only if it contains all but finitely many
points of $A_i$ whenever $p_{t_i}\in U$.

## Description

An open set containing even one $p_n$ omits only a small subset
of $I$. This allows [one choice per compact cover](k-rothberger.md).
The isolated points are [relatively compact](sigma-relatively-compact.md),
yet [no countable family of compact sets covers them](sigma-compact.md).
