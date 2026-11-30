---
name: Closed intervals have countable dense subsets
status: lean
lean: TopologyByExample.LongLine.exists_countable_dense
order: 2
---
## Statement

For all $a, b \in \Lambda$ there is a countable set $D \subseteq \Lambda$ such that whenever
$a \le x < y \le b$, some element of $D$ lies strictly between $x$ and $y$.

## Proof

We apply the theorem on
[countable order-dense sets in a lexicographic sum](../../../theorems/lexicographic-sum-countable-dense.md)
with $A = -M$ and $B = L$. Both are nonempty, and $-M$ has no greatest element, since $M$ has no least
element (between $0$ and a point $(\alpha, t)$ of $M$ lies $(0, s)$ for small $s > 0$).

For $b \in L$, [the result on countable dense subsets of the long ray](../../long-ray/results/countable-dense-subsets.md),
applied to the interval $[0, b]$, gives a countable $D \subseteq L$ with a point strictly between any
$x < y \le b$. For $-a \in -M$, the same result applied to $[0, a]$ gives a countable $D \subseteq L$
with a point strictly between any $x < y \le a$; if $x, y \in M$, such a point lies in $M$. So the set
$-(D \cap M)$ has a point strictly between any $-a \le -y < -x$, as the hypothesis on $A$ requires.
$\blacksquare$
