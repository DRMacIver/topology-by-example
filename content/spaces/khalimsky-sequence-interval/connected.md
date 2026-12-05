---
value: true
status: lean
lean: TopologyByExample.KhalimskySequenceInterval.preconnectedSpace
---
Suppose $U$ and $V$ are disjoint open subsets of $X$ covering $X$ with both $U$ and $V$ nonempty;
we derive a contradiction.

*Claim 1: every line lies wholly in $U$ or wholly in $V$.* Fix $m \in M$ and suppose
$\mathrm{line}(m, k_0) \in U$. For any $k \in \mathbb{Z}$ with $\mathrm{line}(m, k) \in U$, we have
$\mathrm{line}(m, k + 1) \in U$: if instead $\mathrm{line}(m, k + 1) \in V$, then when $k$ is even
condition (1) for $V$ forces $\mathrm{line}(m, k) \in V$, and when $k$ is odd condition (1) for $U$
forces $\mathrm{line}(m, k + 1) \in U$, both contradicting $U \cap V = \emptyset$. The same parity
check gives $\mathrm{line}(m, k - 1) \in U$, so by induction $\mathrm{line}(m, k) \in U$ for every
$k \in \mathbb{Z}$. Exchanging the roles of $U$ and $V$ gives the same for $V$.

*Claim 2: points along each fibre agree on $U$ versus $V$.* Fix $m \in M$ and put $t = e(m)$. If
$\mathrm{line}(m, k) \in U$ for some $k$, then $\mathrm{line}(m, j) \in U$ for all
$j \in \mathbb{Z}$ by Claim 1; hence $\mathrm{top}(t) \notin V$ (otherwise condition (2) for $V$
would place a right tail of the line in $V$), so $\mathrm{top}(t) \in U$. Conversely, if
$\mathrm{top}(t) \in U$, condition (2) puts a right tail of the line in $U$, hence the entire line
lies in $U$ by Claim 1, and therefore $\mathrm{seq}(m) \notin V$ (otherwise condition (3) for $V$
would place a left tail of the line in $V$), giving $\mathrm{seq}(m) \in U$. Exchanging the roles
of $U$ and $V$ gives the same implications for $V$.

Now define $A = \{t \in I : \mathrm{top}(t) \in U\}$ and $B = \{t \in I : \mathrm{top}(t) \in V\}$.
Then $A$ and $B$ partition $I$. Both are nonempty: picking $x \in U$, if $x = \mathrm{top}(t)$ then
$t \in A$, if $x = \mathrm{line}(m, k)$ then $e(m) \in A$ by Claim 2, and if $x = \mathrm{seq}(m)$
then condition (3) gives a point $\mathrm{line}(m, k) \in U$, whence $e(m) \in A$; similarly $B$ is
nonempty.

We show that $A$ is closed in the Euclidean topology on $I$. Since $I$ is metrizable, it suffices
to check sequential closure. Let $(\sigma_n)$ be a sequence in $A$ converging to $t \in I$, and let
$\sigma \in \Sigma$ denote this convergent sequence. For every $n \in \mathbb{N}$,
$\mathrm{top}(\sigma_n) \in U$, so $\mathrm{seq}(\sigma, n) \in U$ by Claim 2. If
$\mathrm{seq}(\sigma, \infty) \in V$, then condition (4) for $V$ would give some $N \in \mathbb{N}$
with $\mathrm{seq}(\sigma, N) \in V$, contradicting $U \cap V = \emptyset$. Thus
$\mathrm{seq}(\sigma, \infty) \in U$, so condition (3) puts a point of the line
$(\sigma, \infty)$ in $U$, and Claim 2 gives $\mathrm{top}(t) \in U$, that is, $t \in A$.

Exchanging the roles of $U$ and $V$ shows that $B$ is also closed in $I$. Thus $A$ is a nonempty
proper clopen subset of the connected space $I$, a contradiction. $\blacksquare$
