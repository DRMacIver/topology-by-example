---
value: false
status: lean
lean: TopologyByExample.Gustin.not_biconnected
---
## Proof

For a positive integer $a$, let $R_a \subseteq X$ consist of the word points beginning with $a$ together with the pair points $(n, \{s, t\})$ for which both $s$ and $t$ begin with $a$. The set $R_a$ is open in $X$, since every basic neighbourhood of a point in $R_a$ lies inside $R_a$.

We show that $R_a$ is connected. Let $A$ and $B$ be nonempty subsets open in $R_a$; since $R_a$ is open in $X$, $A$ and $B$ are open in $X$. Repeating the proof that [the closures of nonempty open sets meet](results/closures-meet.md), choose word points $s \in A$ and $t \in B$, both beginning with $a$. If $s = t$, then $s \in A \cap B$. Otherwise the pair point $z = (n, \{s, t\})$ (for sufficiently large $n$) belongs to $R_a$, and the even words $sqb \in A$ and $tqb \in B$ showing that $z$ lies in the closures of $A$ and $B$ also lie in $R_a$. Thus the closures of $A$ and $B$ in $R_a$ intersect, so $R_a$ cannot be written as the union of two disjoint nonempty subsets open in $R_a$.

The sets $R_1$ and $R_2$ are disjoint connected subsets of $X$, and each has at least two points (for instance $(a, 1)$ and $(a, 2)$ lie in $R_a$). Since [in a biconnected space at least one of any two disjoint connected subsets has at most one point](../../theorems/disjoint-connected-subsets-of-biconnected.md), Gustin's sequence space is not biconnected. $\blacksquare$
