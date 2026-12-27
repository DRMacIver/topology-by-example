---
name: 'Scheduling the base digits and split bits'
status: lean
lean: TopologyByExample.SplitPower.schedulable
order: 13
---
## Statement

The base digits and split bits on $X$ satisfy the hypotheses
of the [matching theorem for countable powers](../../../theorems/split-powers-matching.md).

## Proof

The [binary representation](../values/compact.md) separates
points by continuous maps to $\{0,1\}$. For a countable
$S\subseteq X$, let $D$ be the saturation of $b[S]$. It is
countable since there are only countably many finite prefix
replacements. Take $H=b^{-1}[D]$.

*Moving points of $H$.* The [exchanges](exchange.md) between
points of $H$ preserve $H$. Away from their centres they only
replace finite prefixes. For any $p\in H$ and $q\in H\cap N(p,k)$
the disjoint neighbourhoods of distinct $p,q$ can be chosen
inside $N(p,k)$. When $p=q$ take the identity. This gives both
the local and global moves.

*Scheduling the tests.* Use the $\lambda^\prime$ property to cover
$Y\setminus D$ by closed sets $F_n$ in $C$ missing $D$, adding
empty sets as needed. Assign the digits and the split bits at
$Y\cap D$ distinct natural numbers as their times. For the other
split bits use the first $n$ with $y\in F_n$.

At $p\in H$ choose a cylinder about $b(p)$ missing
$F_0\cup\cdots\cup F_n$. Every split bit at a base in that
union is constant over this cylinder, by the first differing
digit. Intersect its preimage with the finitely many remaining
conditions of time at most $n$ to obtain the required
neighbourhood. $\blacksquare$
