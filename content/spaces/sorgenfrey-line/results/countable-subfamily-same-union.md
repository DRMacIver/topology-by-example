---
name: Countably many members of any family of open sets have the same union
status: lean
lean: TopologyByExample.SorgenfreyLine.exists_countable_biUnion_eq
order: 7
---
## Statement

Let $(U_i)_{i \in J}$ be a family of open subsets of $\mathbb{S}$. Then there is a
countable set $J_0 \subseteq J$ with $\bigcup_{i \in J_0} U_i = \bigcup_{i \in J} U_i$.

## Proof

For $i \in J$ let $O_i$ be the set of $x \in \mathbb{R}$ having a neighbourhood in
the Euclidean topology that lies in $U_i$. It is open in the Euclidean topology,
and $O_i \subseteq U_i$. Let $\Omega = \bigcup_{i \in J} O_i$, with the subspace
topology of the Euclidean line. It is second countable, since
[subspaces of second countable spaces are second countable](../../../theorems/subspace-second-countable.md),
so it is Lindelöf, since
[second countable spaces are Lindelöf](../../../theorems/second-countable-implies-lindelof.md).
So there is a countable $J_1 \subseteq J$ with $\Omega = \bigcup_{i \in J_1} O_i$.

Let $R$ be the set of points of $\bigcup_{i \in J} U_i$ that are not in $\Omega$.
We show that $R$ is countable. Let $x \in R$, with $x \in U_i$. Since $U_i$ is open
in $\mathbb{S}$, there is $b > x$ with $[x, b) \subseteq U_i$. The interval
$(x, b)$ is open in the Euclidean topology and lies in $U_i$, so
$(x, b) \subseteq O_i \subseteq \Omega$. So $x$ is a point outside $\Omega$ for
which some $b > x$ has $(x, b) \subseteq \Omega$. The reverse of the usual order
of $\mathbb{R}$ is dense, it has the same open intervals as the usual order, so its
order topology is the Euclidean topology, and $\mathbb{R}$ is separable. In the
reverse order, $x$ is a point outside $\Omega$ that is the upper end of an interval
inside $\Omega$. By the theorem that
[only countably many points outside a set end an interval inside it](../../../theorems/interval-endpoints-countable.md),
applied to $\Omega$ for the reverse order, $R$ is countable.

For each $x \in R$ choose $i_x \in J$ with $x \in U_{i_x}$, and let
$J_0 = J_1 \cup \{i_x : x \in R\}$, a countable set. Every point
$x \in \bigcup_{i \in J} U_i$ lies in $\bigcup_{i \in J_0} U_i$: if $x \in \Omega$,
then $x \in O_i \subseteq U_i$ for some $i \in J_1$; otherwise $x \in R$ and
$x \in U_{i_x}$. $\blacksquare$
