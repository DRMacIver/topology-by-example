---
name: 'The either–or topology on $[-1, 1]$'
status: lean
lean: TopologyByExample.nonempty_homeomorph_eitherOrTopology
order: 1
---
## Statement

Give the interval $[-1, 1]$ the topology in which a set $U$ is open when $0 \notin U$ or
$(-1, 1) \subseteq U$. Then $E \sqcup D$ is homeomorphic to $[-1, 1]$ with this topology.

## Proof

These sets form a topology. The whole interval contains $(-1, 1)$. If $U$ and $V$ are open and
$0 \in U \cap V$, then both contain $(-1, 1)$, and so does $U \cap V$. If a union of open sets
contains $0$, then one of them contains $0$, hence contains $(-1, 1)$, and so does the union.

Let $P = (-1, 1) \setminus \{0\}$. The interval $(0, 1)$ lies in $P$ and has the cardinality
$\mathfrak{c}$ of the continuum, and $P$ lies in $\mathbb{R}$, so $P$ has cardinality
$\mathfrak{c}$; choose a bijection $g : \mathbb{R} \to P$. Define $h : E \sqcup D \to [-1, 1]$
by $h(p) = 0$, $h(r) = g(r)$ for $r \in \mathbb{R}$, and $h(-1) = -1$, $h(1) = 1$ on $D$. The
images of $\{p\}$, $\mathbb{R}$ and $D$ are $\{0\}$, $P$ and $\{-1, 1\}$, which partition
$[-1, 1]$, and $h$ is injective on each piece, so $h$ is a bijection.

A set $W \subseteq E \sqcup D$ is open exactly when $W \cap E$ is open in $E$, since every subset
of the discrete space $D$ is open; that is, exactly when $W$ contains all of $\mathbb{R}$ as soon
as it contains $p$. Let $U \subseteq [-1, 1]$. Since $h$ maps $p$ to $0$ and $\mathbb{R}$ onto
$P$, the set $h^{-1}(U)$ is open exactly when $P \subseteq U$ as soon as $0 \in U$. When
$0 \in U$, the inclusion $P \subseteq U$ is the inclusion $(-1, 1) \subseteq U$. So $h^{-1}(U)$
is open exactly when $U$ is open in the topology above, and $h$ is a homeomorphism.
$\blacksquare$
