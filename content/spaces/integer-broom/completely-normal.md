---
value: false
status: lean
lean: TopologyByExample.IntegerBroom.not_completelyNormalSpace
---
Let $A = \{(2, 0)\}$ and $C = \{(1, 1/k) : k \ge 1\}$. We show that $A$ and $C$ are separated but
have no disjoint open neighbourhoods, so $B$ is not
[completely normal](../../properties/completely-normal.md).

*$\overline{A} \cap C = \emptyset$.* The set $\mathbb{Z}_{>0} \times \{1/k\}$ is open for each $k$,
since $\{1/k\}$ is open in $T$, and it contains $(1, 1/k)$ but not $(2, 0)$. So no point of $C$ lies
in the closure of $A$.

*$A \cap \overline{C} = \emptyset$.* The set $\{n : n \ge 2\} \times T$ is open, contains $(2, 0)$ and
misses $C$.

*No disjoint neighbourhoods.* Let $U \supseteq A$ and $V \supseteq C$ be open. Then
$o \notin U$, since otherwise $U = B$ and $U$ meets $V$; so $U$ is open in $Y$ and contains a basic
set $\{n : n \ge m\} \times \{\theta \in T : |\theta| < \varepsilon\}$ with $m \le 2$. Choose $k$
with $1/k < \varepsilon$; then $(2, 1/k) \in U$. Likewise $o \notin V$, so $V$ is open in $Y$ and contains a basic set
$\{n : n \ge m'\} \times V'$ containing $(1, 1/k)$; so $m' = 1$ and $(2, 1/k) \in V$. So $U$ and $V$
meet. $\blacksquare$
