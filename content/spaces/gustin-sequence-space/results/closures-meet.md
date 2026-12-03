---
name: The closures of nonempty open sets meet
status: lean
lean: TopologyByExample.Gustin.closure_inter_closure_nonempty
order: 1
references:
  - {source: steen-seebach-2e, locator: "Example 125(2–3), p. 143"}
---
## Statement

If $A$ and $B$ are nonempty open subsets of Gustin's sequence space, then $\overline{A} \cap \overline{B} \ne \emptyset$.

## Proof

Every basic neighbourhood contains a word point: at a pair point $(n, \{s, t\})$ with $q = p(\{s, t\})^n$, appending any single letter $b \ge k$ to the odd-length word $sq$ gives an even-length word $sqb \in U_k(sq)$.

Choose word points $s \in A$ and $t \in B$. If $s = t$, then $s \in \overline{A} \cap \overline{B}$. Otherwise choose positive integers $k, l$ with $U_k(s) \subseteq A$ and $U_l(t) \subseteq B$, and pick $n \in \mathbb{Z}_{>0}$ large enough that $q = p(\{s, t\})^n \ge \max\{k, l\}$. We show that $z = (n, \{s, t\})$ lies in $\overline{A} \cap \overline{B}$. Given any basic neighbourhood $\{z\} \cup U_j(sq) \cup U_j(tq)$ of $z$, choose a letter $a \ge \max\{j, k, l\}$. Then the even-length word $sqa$ lies in $U_j(sq) \cap U_k(s) \subseteq U_j(sq) \cap A$, and $tqa$ lies in $U_j(tq) \cap U_l(t) \subseteq U_j(tq) \cap B$. Hence every basic neighbourhood of $z$ meets both $A$ and $B$, so $z \in \overline{A} \cap \overline{B}$. $\blacksquare$
