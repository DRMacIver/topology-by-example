---
name: A product of two first countable spaces is first countable
kind: transfer
operator: product
rule: all-implies
property: first-countable
axioms: []
status: lean
lean: instance
---
## Statement

If $X$ and $Y$ are first countable, so is $X \times Y$.

## Proof

Let $(x, y) \in X \times Y$ and let $\{U_m\}$, $\{V_n\}$ be countable bases of
open neighbourhoods of $x$ in $X$ and of $y$ in $Y$. A neighbourhood $N$ of
$(x, y)$ contains an open box $U \times V \ni (x, y)$, and then
$U_m \subseteq U$ and $V_n \subseteq V$ for some $m, n$, so
$U_m \times V_n \subseteq N$. Hence the countably many boxes $U_m \times V_n$
form a neighbourhood base at $(x, y)$. $\blacksquare$
