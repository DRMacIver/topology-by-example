---
value: true
status: lean
lean: instance
---
## Proof

The closed sets are $\emptyset$, $\{0\}$ and $\{0, 1\}$, so the closure of every
nonempty set contains $0$. Let $A$ and $B$ be
[separated](../../properties/completely-normal.md): $\overline{A} \cap B = \emptyset$
and $A \cap \overline{B} = \emptyset$. We show that one of them is empty.
Suppose that both are nonempty. Then $0 \in \overline{A}$, so $0 \notin B$, and
$0 \in \overline{B}$, so $0 \notin A$. Hence $A = B = \{1\}$, and then
$A \cap \overline{B} \ne \emptyset$, a contradiction.

If $A$ is empty, the disjoint open sets $\emptyset \supseteq A$ and
$\{0, 1\} \supseteq B$ separate them; if $B$ is empty, exchange the roles of $A$
and $B$. $\blacksquare$
