---
name: Continuous functions at the two ends
status: lean
lean: TopologyByExample.ThomasCorkscrew.ideal_values_eq
order: 20
references:
  - {source: steen-seebach-2e, locator: 'Example 94, items 3–4'}
---
## Statement

Every continuous map $f : X \to M$ into a metric space $M$ satisfies $f(a^-) = f(a^+)$.

## Proof

Let $d$ be the metric on $M$, and for each $n \in \mathbb{Z}$ set $f_n = f \circ q_n : P \to M$.

*Choosing a common column.* Fix $n \in \mathbb{Z}$, $j \in \mathbb{N}$ and a positive integer $k$. By continuity of $f_n$ at $(\infty, j)$, the open ball of radius $1/k$ around $f_n(\infty, j)$ pulls back to a neighbourhood of $(\infty, j)$ in $P$, which contains a cofinite subset of the row $(\mathbb{R} \cup \{\infty\}) \times \{j\}$. Thus all but finitely many $r \in \mathbb{R}$ satisfy $d(f_n(r, j), f_n(\infty, j)) < 1/k$. Since there are only countably many triples $(n, j, k) \in \mathbb{Z} \times \mathbb{N} \times \mathbb{Z}_{>0}$, the union of these finite exceptional sets is countable. Because $\mathbb{R}$ is uncountable, we may choose $r \in \mathbb{R}$ outside this union. Then $d(f_n(r, j), f_n(\infty, j)) < 1/k$ for every $k \ge 1$, so $f_n(r, j) = f_n(\infty, j)$ for all $n \in \mathbb{Z}$ and $j \in \mathbb{N}$.

*Constancy along the corkscrew.* For each $n \in \mathbb{Z}$, put $c_n = f_n(r, \omega)$. In the plank $P$, the sequence $(r, j)$ converges to $(r, \omega)$ as $j \to \infty$, so by continuity of $f_n$,
$$\lim_{j \to \infty} f_n(\infty, j) = \lim_{j \to \infty} f_n(r, j) = c_n.$$
We show that $c_n = c_{n+1}$ for every $n \in \mathbb{Z}$. If $n$ is even, then $(r, \omega) \in H$ is identified between $P_n$ and $P_{n+1}$, so $c_n = f_n(r, \omega) = f_{n+1}(r, \omega) = c_{n+1}$. If $n$ is odd, then $(\infty, j) \in K$ is identified between $P_n$ and $P_{n+1}$ for every $j \in \mathbb{N}$, so $f_n(\infty, j) = f_{n+1}(\infty, j)$ for all $j$, and uniqueness of limits in the metric space $M$ gives $c_n = c_{n+1}$. By induction in both directions, $c_n = c_0$ for all $n \in \mathbb{Z}$.

*Passing to the ends.* Every open neighbourhood of $a^+$ in $X$ pulls back to an open neighbourhood of $a^+$ in $Z$, which contains $P_n$ for all sufficiently large $n$ and therefore contains $q_n(r, \omega)$ for all sufficiently large $n$. Thus $q_n(r, \omega) \to a^+$ as $n \to \infty$, so continuity of $f$ yields $f(a^+) = \lim_{n \to \infty} f(q_n(r, \omega)) = c_0$. Similarly, $q_n(r, \omega) \to a^-$ as $n \to -\infty$, giving $f(a^-) = c_0 = f(a^+)$. $\blacksquare$
