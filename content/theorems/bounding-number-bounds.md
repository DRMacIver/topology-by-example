---
name: Bounds for the bounding number
kind: general
status: lean
lean: TopologyByExample.TodorcevicStrongS.boundingNumber_bounds
---
## Statement

The [bounding number](../axioms/bounding-number-aleph-one.md) satisfies $\aleph_1 \le \mathfrak{b} \le \mathfrak{c}$.

## Proof

Let $F \subseteq \mathbb{N}^{\mathbb{N}}$ be countable. If $F$ is empty, the zero function bounds it. Otherwise enumerate $F$ (with repetitions if finite) as $(f_i)_{i \in \mathbb{N}}$, and put $g(n) = \max_{i \le n} f_i(n)$; then $f_i(n) \le g(n)$ for all $n \ge i$, so $g$ eventually dominates every member of $F$. Thus every unbounded family is uncountable, giving $\aleph_1 \le \mathfrak{b}$.

On the other hand, $\mathbb{N}^{\mathbb{N}}$ itself is unbounded, since for every $g \in \mathbb{N}^{\mathbb{N}}$ the function $g + 1$ is not eventually dominated by $g$. Because $|\mathbb{N}^{\mathbb{N}}| = \mathfrak{c}$, this gives $\mathfrak{b} \le \mathfrak{c}$. $\blacksquare$
