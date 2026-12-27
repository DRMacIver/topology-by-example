---
name: 'Density below the bounding number'
order: 11
status: lean
lean: TopologyByExample.TodorcevicPairs.Threshold.density
when: [positive]
---
## Statement

For $n>0$ the density of $X_n$ is strictly less than $\mathfrak b$. The density of a space is the least infinite cardinal bounding the size of a dense subset.

## Proof

Suppose every subset of size less than $\mathfrak b$ fails to be dense. Recursively for $a<\Gamma$ choose $y_a$ outside the closure of $\{y_b:b<a\}$. The choice is possible since $|a|<\mathfrak b$. Let $V_a$ be the open complement of that closure.

In $X_n^n$ take the constant tuple at $y_a$ and require its first entry to lie in $V_a$. Such a coordinate exists since $n>0$. By [mutual membership](mutual-pair.md) there are $a<b$ with $y_a\in V_b$. This contradicts the definition of $V_b$. $\blacksquare$
