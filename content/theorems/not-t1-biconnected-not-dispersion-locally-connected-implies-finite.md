---
name: Non-T₁ biconnected locally connected spaces without a dispersion point are finite
kind: implication
hypotheses: [~t1, biconnected, ~has-dispersion-point, locally-connected]
conclusion: finite
status: lean
lean: TopologyByExample.finite_of_not_t1_biconnected_not_dispersion_locallyConnected
---
## Statement

Every non-[T₁](../properties/t1.md), [biconnected](../properties/biconnected.md),
[locally connected](../properties/locally-connected.md) space that
[has no dispersion point](../properties/has-dispersion-point.md) is
[finite](../properties/finite.md).

## Proof

Let $X$ be a non-T₁, biconnected, locally connected space without a dispersion point. Because $X$
is not T₁, there exist distinct points $a \ne b$ with $b \in \overline{\{a\}}$. Then $\{a, b\}$ is
a nondegenerate connected subset of $X$, so by biconnectedness its complement $X \setminus \{a, b\}$
is totally disconnected.

Write $x \sim y$ if $y \in \overline{\{x\}}$ or $x \in \overline{\{y\}}$; whenever $x \sim y$,
the pair $\{x, y\}$ is connected. We show that every $x \notin \{a, b\}$ satisfies $x \sim a$ or
$x \sim b$. If $x \notin \overline{\{a\}} \cup \overline{\{b\}}$, then
$V = X \setminus (\overline{\{a\}} \cup \overline{\{b\}})$ is an open neighbourhood of $x$
contained in $X \setminus \{a, b\}$. By local connectedness the connected component $C$ of $x$ in
$V$ is open in $X$, and by total disconnectedness of $X \setminus \{a, b\}$ we have $C = \{x\}$.
Thus $\{x\}$ is open in $X$. Because $X$ is connected and $x \ne a$, the singleton $\{x\}$ is not
closed, so there is $y \in \overline{\{x\}} \setminus \{x\}$. If $y \notin \{a, b\}$, then
$\{x, y\}$ would be a nondegenerate connected subset of $X \setminus \{a, b\}$, impossible; hence
$y \in \{a, b\}$ and $x \sim y$.

We now show that $X \setminus \{a, b\}$ has at most one point, whence $|X| \le 3$ and $X$ is
finite. Suppose for contradiction that there exist distinct points $c, d \in X \setminus \{a, b\}$.
No two distinct points $u, v \notin \{a, b\}$ can satisfy $u \sim a$ and $v \sim b$, since
$\{u, a\}$ and $\{v, b\}$ would be disjoint nondegenerate connected subsets of $X$. Therefore one
point $p \in \{a, b\}$ (with $\{p, q\} = \{a, b\}$) satisfies $x \sim p$ for every
$x \notin \{p, q\}$.

Because $p$ is not a dispersion point, $Y = X \setminus \{p\}$ contains a nondegenerate connected
subset $C$. For every $x \notin \{p, q\}$, the pair $\{x, p\}$ is a nondegenerate connected set
disjoint from $C$ unless $x \in C$, so $X \setminus \{p, q\} \subseteq C$. Since
$X \setminus \{p, q\}$ is totally disconnected, $C$ must also contain $q$, giving $C = Y$; thus
$Y$ is connected. Moreover, for $c \notin \{p, q\}$, the pair $\{c, p\}$ is nondegenerate and
connected, so biconnectedness forces $Y \setminus \{c\} = X \setminus \{c, p\}$ to be totally
disconnected. On the other hand, $Y \setminus \{q\} = X \setminus \{p, q\}$ contains the distinct
points $c$ and $d$ and is totally disconnected, hence disconnected; write
$Y \setminus \{q\} = U \cup V$ as a union of nonempty disjoint sets closed in $Y \setminus \{q\}$.
Since $Y$ is connected, both $U \cup \{q\}$ and $V \cup \{q\}$ are connected. Whichever of $U, V$
does not contain $c$ yields a nondegenerate connected subset of $Y \setminus \{c\}$, a
contradiction. $\blacksquare$
