---
name: Bounded sets have least upper bounds
status: lean
lean: TopologyByExample.LongLine.exists_isLUB
order: 1
---
## Statement

Every nonempty subset of $\Lambda$ with an upper bound in $\Lambda$ has a least upper bound in
$\Lambda$.

## Proof

We apply the theorem on [least upper bounds in a lexicographic sum](../../../theorems/lexicographic-sum-conditionally-complete.md)
with $A = -M$ and $B = L$. The long ray $L$ has the least element $0$, and
[every nonempty subset of $L$ with an upper bound has a least upper bound](../../long-ray/results/conditionally-complete.md);
a nonempty subset $S$ of $L$ has a greatest lower bound, the least upper bound of its set of lower
bounds (which contains $0$ and is bounded above by any element of $S$). A nonempty subset of $M$ with
an upper bound in $M$ has a least upper bound in $L$, which lies in $M$ as it is at least an element
of the set; a nonempty subset of $M$ with a lower bound $c \in M$ has a greatest lower bound in $L$,
which is at least $c > 0$ and so lies in $M$. Reversing the order exchanges upper and lower bounds, so
$-M$ has the two properties as well. $\blacksquare$
