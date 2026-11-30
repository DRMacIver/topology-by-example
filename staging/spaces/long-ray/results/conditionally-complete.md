---
name: Bounded sets have least upper bounds
status: lean
lean: TopologyByExample.LongRay.exists_isLUB
order: 1
---
## Statement

Every nonempty subset of $L$ with an upper bound in $L$ has a least upper bound in $L$.

## Proof

Let $S \subseteq L$ be nonempty with an upper bound $(\mu, u)$. The set $A$ of first coordinates of
points of $S$ is a nonempty set of countable ordinals bounded by $\mu$; let $a = \sup A$, a countable
ordinal. Every point of $S$ has first coordinate at most $a$, and every upper bound of $S$ has first
coordinate at least $a$, since it bounds the first coordinates of $S$.

*Case $a \notin A$.* Every point of $S$ has first coordinate less than $a$, so lies below $(a, 0)$;
and an upper bound $(\beta, v)$ of $S$ has $\beta \ge a$ and $v \ge 0$, so it is at least $(a, 0)$. So
$(a, 0)$ is the least upper bound.

*Case $a \in A$.* Let $\tau$ be the supremum of the real numbers $t$ with $(a, t) \in S$; this set is
nonempty and contained in $[0, 1)$, so $0 \le \tau \le 1$. An upper bound of $S$ of the form $(a, v)$
satisfies $v \ge t$ for all such $t$, so $v \ge \tau$. If $\tau < 1$, the point $(a, \tau)$ bounds $S$
(points of $S$ have first coordinate below $a$, or are $(a, t)$ with $t \le \tau$), and every upper
bound $(\beta, v)$ has $\beta > a$, or $\beta = a$ and $v \ge \tau$, so it is at least $(a, \tau)$. If
$\tau = 1$, no upper bound has first coordinate $a$, since its second coordinate would be at least $1$;
so every upper bound has first coordinate at least $a + 1$ and is at least $(a + 1, 0)$, which itself
bounds $S$. In each case $S$ has a least upper bound. $\blacksquare$
