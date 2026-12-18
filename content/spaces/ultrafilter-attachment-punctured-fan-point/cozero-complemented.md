---
value: false
status: lean
lean: TopologyByExample.UltrafilterCap.fanPoint_not_cozeroComplemented
---
## Proof

Let $f$ be the function equal to $\max(0, 1/4 - y)$ at $(c, y) \in P$ and to $0$ on $A \cup R$. It
is continuous, as shown in the proof that the space is
[not strongly connected](strongly-connected.md), and it vanishes on $A \cup K$, since $y \ge 1/4$ on
$H$. Let $U = \{x \in X : f(x) \ne 0\}$, a cozero set. We show that no cozero set $V$ is disjoint
from $U$ with $U \cup V$ dense.

*Every continuous $h \colon X \to \mathbb{R}$ is constant on $A \cup K$.* The open subsets of the
subspace $A$ are $\emptyset$ and members of $F$, since an open set of $X$ that meets $A$ has trace
on $A$ in $F$; any two members of $F$ meet. If $h$ took two distinct values $s$ and $t$ on $A$,
then for disjoint open intervals $I \ni s$ and $J \ni t$ the sets $h^{-1}(I)$ and $h^{-1}(J)$ would
be disjoint open sets meeting $A$, with disjoint traces in $F$, which is impossible. So $h$ is
constant on $A$, with value $s$ say. Let $k \in K$, and suppose $h(k) \ne s$. Take disjoint open
intervals $I \ni h(k)$ and $J \ni s$. The open set $h^{-1}(I)$ meets $K$, so its trace on $A$ lies
in $F$ and is nonempty, and $h$ takes a value in $I$ at a point of $A$. That value is $s \notin I$,
a contradiction. So $h(k) = s$.

*No cozero set complements $U$.* Suppose $V = \{x : h(x) \ne 0\}$, with $h \colon X \to \mathbb{R}$
continuous, is disjoint from $U$ and $U \cup V$ is dense in $X$. The set $A$ is open in $X$, since
its trace on $D$ is empty and $A \in F$, and it is nonempty and disjoint from $U$. So the dense set
$U \cup V$ meets $A$ in a point of $V$, and $h$ is nonzero at some point of $A$. By the previous
part, $h$ is a nonzero constant on $A \cup K$. Let $c$ be a point of the set $E$ of endpoints of deleted
intervals, as on the page of the [punctured Knaster–Kuratowski fan](../punctured-knaster-kuratowski-fan/index.md),
for instance $c = 1/3$. The point $(c, 1/4)$ lies in $P$, since $1/4$ is rational, and in $H \subseteq K$, so it lies in $V$. The
points $(c, y')$ with $y'$ rational and $0 \le y' < 1/4$ lie in $P$ and in $U$, because
$f(c, y') = 1/4 - y' > 0$, and they converge to $(c, 1/4)$ in $P$ as $y' \to 1/4$. Since
$V \cap P$ is open in $P$, it contains one of them, so $V$ meets $U$, a contradiction.
$\blacksquare$
