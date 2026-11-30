---
name: Regular Lindelöf spaces are normal
kind: implication
hypotheses: [regular, lindelof]
conclusion: normal
status: lean
lean: instance
cross_ids:
  pi-base: [T000030, T000343, T000282, T000170, T000214, T000648, T000213]
  mathlib: NormalSpace.of_regularSpace_lindelofSpace
references:
  - {source: willard, locator: "16.8", note: "a regular Lindelöf space is normal"}
---
## Statement

Every [regular](../properties/regular.md) [Lindelöf](../properties/lindelof.md)
space is [normal](../properties/normal.md).

## Proof

Let $A$ and $B$ be disjoint closed sets. If one of them is empty, $\emptyset$
and $X$ separate them; otherwise we argue as follows.

*Countable covers.* For each $a \in A$ the open set $X \setminus B$ contains $a$,
so by the [equivalent form of regularity](../properties/regular.md) there is an open $U_a \ni a$ with
$\overline{U_a} \cap B = \emptyset$. The closed set $A$ is Lindelöf, as a closed
subset of a Lindelöf space, so countably many $U_a$ cover it; list them, with
repetitions, as $U_0, U_1, \dots$. In the same way there are open sets
$V_0, V_1, \dots$ covering $B$ with $\overline{V_n} \cap A = \emptyset$.

*Shrinking.* Put
$$U = \bigcup_n \Bigl(U_n \setminus \bigcup_{k \le n} \overline{V_k}\Bigr), \qquad V = \bigcup_n \Bigl(V_n \setminus \bigcup_{k \le n} \overline{U_k}\Bigr),$$
open sets. A point $a \in A$ lies in some $U_n$ and in no $\overline{V_k}$, so
$a \in U$; likewise $B \subseteq V$. If $z$ lies in the $n$-th set of the union
defining $U$ and the $m$-th of that defining $V$, then $n \le m$ gives
$z \in U_n \setminus \overline{U_n}$ and $m \le n$ gives
$z \in V_m \setminus \overline{V_m}$, both impossible. So $U \cap V = \emptyset$.
$\blacksquare$
