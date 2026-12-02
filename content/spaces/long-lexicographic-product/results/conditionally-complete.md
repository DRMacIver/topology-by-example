---
name: Bounded sets have least upper bounds
status: lean
lean: TopologyByExample.LongLexicographicRay.exists_isLUB
order: 1
---
## Statement

Every nonempty subset of $L$ with an upper bound in $L$ has a least upper bound in $L$.

## Proof

Let $S \subseteq L$ be nonempty with an upper bound $(\mu, u)$. The set $A$ of first coordinates of points of $S$ is a nonempty set of countable ordinals bounded by $\mu$; let $a = \sup A$, a countable ordinal. Every point of $S$ has first coordinate at most $a$, and every upper bound of $S$ has first coordinate at least $a$, since it bounds the first coordinates of $S$.

*Case $a \notin A$.* Every point of $S$ has first coordinate less than $a$, so lies below $(a, m)$; and an upper bound $(\beta, v)$ of $S$ has $\beta \ge a$ and $v \ge m$, so it is at least $(a, m)$. So $(a, m)$ is the least upper bound.

*Case $a \in A$.* [Every subset of $K$ has a least upper bound](../../lexicographic-hilbert-cube/complete-linearly-orderable.md) in the lexicographic order. Let $\tau \in K$ be the least upper bound of the nonempty set $T$ of points $x \in B$ with $(a, x) \in S$. An upper bound of $S$ of the form $(a, v)$ satisfies $v \ge x$ for all $x \in T$, so $v \ge \tau$.

If $\tau < M$, then $\tau \in B$ and the point $(a, \tau)$ bounds $S$, since points of $S$ have first coordinate below $a$ or are of the form $(a, x)$ with $x \le \tau$. Every upper bound $(\beta, v)$ has $\beta > a$, or $\beta = a$ and $v \ge \tau$, so it is at least $(a, \tau)$. Thus $(a, \tau)$ is the least upper bound.

If $\tau = M$, no upper bound has first coordinate $a$, since its second coordinate $v \in B$ would satisfy $v \ge M$. So every upper bound has first coordinate at least $a + 1$ and is at least $(a + 1, m)$, which itself bounds $S$. Thus $(a + 1, m)$ is the least upper bound. $\blacksquare$
