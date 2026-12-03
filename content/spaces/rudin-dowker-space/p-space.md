---
value: true
status: lean
lean: instance
references:
- source: rudin-1971-dowker
  locator: Lemma 4, p. 181
---
Let $\{U_k : k \in K\}$ be a countable family of open sets in $X$, and let $x \in \bigcap_{k \in K} U_k$. If $K$ is empty, the intersection is all of $X$, which is open. Otherwise, for each $k \in K$ choose a basic box $(a_k, x] \subseteq U_k$ with $a_k(n) < x(n)$ for all $n \ge 1$. Since every $x(n)$ has uncountable cofinality, the supremum $a(n) = \sup_{k \in K} a_k(n)$ satisfies $a(n) < x(n)$ for every $n \ge 1$. Then $x \in (a, x] \subseteq \bigcap_{k \in K} U_k$, so the intersection is open. $\blacksquare$
