---
name: 'Small subcovers in the lower power'
order: 13
status: lean
lean: TopologyByExample.TodorcevicPairs.Threshold.small_subcover
---
## Statement

Let $n\geq0$ and $S\subseteq X_n^n$. Suppose $(U_i)_{i\in I}$ is a family of open subsets of $X_n^n$ covering $S$. There is a set $J\subseteq I$ with $|J|<\mathfrak b$ such that $S\subseteq\bigcup_{i\in J}U_i$.

## Proof

Suppose there is no such $J$. Recursively for $a<\Gamma$ choose $x(a)\in S$ outside $\bigcup_{b<a}U_{i_b}$ and then choose $i_a$ with $x(a)\in U_{i_a}$. Each choice is possible since $|a|<\mathfrak b$ and the whole family covers $S$. By [mutual membership](mutual-pair.md) there are $a<b$ with $x(b)\in U_{i_a}$, contrary to the choice at $b$. $\blacksquare$
