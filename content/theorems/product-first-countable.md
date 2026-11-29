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

If $X$ and $Y$ are first countable, then so is $X \times Y$.

## Proof

Let $(x, y) \in X \times Y$. Let $\{U_m\}$ be a countable base of open
neighbourhoods of $x$ in $X$, and $\{V_n\}$ one of $y$ in $Y$. We show that the
countably many open boxes $U_m \times V_n$ form a neighbourhood base at
$(x, y)$. Let $N$ be a neighbourhood of $(x, y)$. It contains an open box
$U \times V$ with $(x, y) \in U \times V$. Then $U_m \subseteq U$ and
$V_n \subseteq V$ for some $m$ and $n$, so $U_m \times V_n \subseteq N$.
$\blacksquare$
