---
value: false
status: lean
lean: TopologyByExample.LongCircle.not_sequentialSpace
---
Fix $p \in M$ and let $R = \{x \in M : x \ge p\}$. We show that $R$ is sequentially closed in $M^*$ but
not closed. A set is *sequentially closed* if it contains the limit of every convergent sequence of
its points.

*$R$ is sequentially closed.* Let $(x_n)$ be a sequence in $R$ converging to a point $q$ of $M^*$. Its
set of terms is countable, so it [has an upper bound $c \in M$](../open-long-ray/results/countable-sets-bounded.md).
The interval $[p, c]$ is compact, as a closed bounded interval of a conditionally complete linear
order, so it is compact in $M^*$, and closed there, since $M^*$ is
[Hausdorff](../../theorems/one-point-compactification-t2.md). Every $x_n$ lies in $[p, c]$, so the
limit $q$ does too, and $q \in R$.

*$R$ is not closed.* A basic neighbourhood $N(a, b)$ of $\infty$ contains the points of $M$ above
$\max(b, p)$, which lie in $R$; there are such points, since $M$ has no greatest element. So $\infty$
lies in the closure of $R$ but not in $R$. $\blacksquare$

Since [first countable spaces are Fréchet–Urysohn](../../theorems/first-countable-implies-frechet-urysohn.md)
and [Fréchet–Urysohn spaces are sequential](../../theorems/frechet-urysohn-implies-sequential.md),
the long circle is not first countable.
