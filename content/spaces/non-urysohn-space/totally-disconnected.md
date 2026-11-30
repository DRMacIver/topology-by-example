---
value: true
status: lean
lean: TopologyByExample.NonUrysohn.instTotallyDisconnectedSpace
---
We show that every connected subset $C \subseteq X$ has at most one point. Let
$J$ be the set of isolated points $x_{n,m}$, $y_{n,m}$. A set containing every
point of $J$ is open, since each condition in the definition of the topology
asks only for points of $J$ to belong to the set.

*If $C$ contains an isolated point $p$.* The set $\{p\}$ is open, and closed since
the space is [Hausdorff](t2.md). So $C$ lies in $\{p\}$, by the theorem that
[a preconnected set meeting a clopen set lies in it](../../theorems/preconnected-subset-clopen.md).

*If $C$ contains no isolated point.* Suppose that $C$ contains two points
$p \ne q$. The sets $U = \{p\} \cup J$ and $V = X \setminus \{p\}$ contain $J$, so
they are open. Every point of $C$ is $p$ or lies in $V$, so $C \subseteq U \cup V$.
The sets $C \cap U = \{p\}$ and $C \cap V$ are nonempty, the second containing $q$,
and they are disjoint, since $U \cap V = J$ misses $C$. So $C$ is the union of two
disjoint nonempty sets open in $C$, and is not connected. $\blacksquare$

The space is not totally separated, since
[totally separated spaces are Urysohn](../../theorems/totally-separated-implies-urysohn.md)
and it is [not Urysohn](urysohn.md).
