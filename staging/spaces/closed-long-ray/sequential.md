---
value: false
status: lean
lean: TopologyByExample.ClosedLongRay.not_sequentialSpace
---
We show that $L$ is sequentially closed in $L^*$ but not closed. A set is *sequentially closed* if it
contains the limit of every convergent sequence of its points.

*$L$ is sequentially closed.* Let $(x_n)$ be a sequence in $L$ converging to a point $q$ of $L^*$. Its
set of terms is countable, so it [has an upper bound $b \in L$](../long-ray/results/countable-sets-bounded.md).
The interval $[0, b]$ of $L$ is compact: it is
[homeomorphic to $[0, 1]$](../long-ray/results/closed-intervals-arcs.md) when $b > 0$, and a point
otherwise. So it is compact in $L^*$, and closed there, since $L^*$ is
[Hausdorff](../../theorems/one-point-compactification-t2.md). Every $x_n$ lies in $[0, b]$, so the limit
$q$ does too, and $q \in L$.

*$L$ is not closed.* An open set containing $\infty$ has the form $\{\infty\} \cup (L \setminus K)$
with $K$ compact. Since $L$ is [not compact](../long-ray/compact.md), $K \ne L$, so the open set meets
$L$. Hence $\infty$ lies in the closure of $L$ but not in $L$. So $L^*$ has a sequentially closed set
that is not closed, and is not sequential. $\blacksquare$

Since [first countable spaces are Fréchet–Urysohn](../../theorems/first-countable-implies-frechet-urysohn.md)
and [Fréchet–Urysohn spaces are sequential](../../theorems/frechet-urysohn-implies-sequential.md),
the space is not first countable.
