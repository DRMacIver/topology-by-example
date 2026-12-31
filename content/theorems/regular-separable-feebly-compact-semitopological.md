---
name: 'Regular separable feebly compact semitopological groups are topological groups'
kind: general
concerns:
  properties: [regular, separable, feebly-compact, admits-topological-group-structure]
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.topological_of_feeble
---
## Statement

If a [regular](../properties/regular.md)
[separable](../properties/separable.md)
[feebly compact](../properties/feebly-compact.md) group has
separately continuous multiplication, it is a topological group.

## Proof

We check the [two continuity conditions](regular-semitopological-continuity.md).
For the density condition repeat the
[neighbourhood assignment argument](cluster-covers-and-neighbourhood-assignments.md)
with the trivial covers. Keep the open sets $B_n$ themselves.
Feeble compactness gives a point $a$ each of whose neighbourhoods
meets arbitrarily late $B_n$. As before $a\in A_n$ for every $n$,
so $P(a)$ misses all $B_n$, a contradiction.

For the product condition suppose a nonempty open $A$ contains no
such product. Take nonempty open $B,C$ with
$\overline C\subseteq B$ and $\overline B\subseteq A$.
Choose a countable dense set $\{d_0,d_1,\ldots\}$ in $C$, allowing
repetitions. Let
$$
V_n=\{g:g d_i\in C\text{ for }i\le n\},\qquad
E_n=\{b\in C:\exists g\in V_n,\ gb\notin\overline B\}.
$$
The $V_n$ are decreasing open neighbourhoods of $1$ and $E_n$ is open
by separate continuity. Every nonempty open $W\subseteq C$ meets
$E_n$ since $V_nW$ is not contained in $A$.

Regular feebly compact spaces are Baire. Indeed, given dense open
sets, successively shrink a nonempty open set so the closure at each
step lies inside the previous set and the next dense open set.
A point of accumulation of the resulting sequence of open sets lies
in the required intersection. Thus some $b\in C$ lies in all $E_n$.

The open sets $\{g\in V_n:gb\notin\overline B\}$ are nonempty,
so they accumulate at some $x$. Then $xb\notin B$ by continuity.
But $xd_i\in\overline C$ for each $i$ by the definition of $V_n$.
Density and continuity give $xb\in\overline C\subseteq B$,
a contradiction.
$\blacksquare$
