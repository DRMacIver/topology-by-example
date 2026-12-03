---
name: Coordinates outside a compact set lie in one basic set
status: lean
lean: TopologyByExample.FranklinRajagopalan.exists_isCompact_forall_exists_mem_basic
order: 12
---
## Statement

Use the formula for $B(\gamma, \delta, F)$ for any two indices $\gamma$ and
$\delta$. Let $E$ be a set of indices such that every index is at most some
element of $E$, let $\gamma$ be an index, and let $F$ and $T$ be finite subsets of
$\mathbb{N}$. Then there is a compact set $K \subseteq X$ such that every sequence
$x = (x_j)_{j \in \mathbb{N}}$ of points of $X$ with $x_j \notin K$ for all
$j \in T$ has, for some $\delta \in E$, $x_j \in B(\gamma, \delta, F)$ for every
$j \in T$.

## Proof

Say that a sequence $x$ is *good* if $x_j \in B(\gamma, \delta, F)$ for every
$j \in T$, for some $\delta \in E$. For a sequence $x$ let $V(x)$ be the finite set
of natural numbers $n$ with $x_j = n$ for some $j \in T$. We show that there is a
finite set $M \subseteq \mathbb{N}$ such that every sequence $x$ with
$x_j \notin D_\gamma \cup F \cup M$ for all $j \in T$ is good. Then
$K = D_\gamma \cup F \cup M$ will do: $D_\gamma = B(-1, \gamma, \emptyset)$ is
[compact](basic-sets-compact-clopen.md), and so is the finite set $F \cup M$.

Suppose that there is no such $M$. Then we may choose sequences
$x^0, x^1, \dots$ recursively such that no $x^k$ is good and, for $j \in T$,
$x^k_j \notin D_\gamma \cup F \cup V(x^0) \cup \dots \cup V(x^{k-1})$. The sets
$V(x^k)$ are then pairwise disjoint.

*The indices are bounded.* Only countably many indices occur as coordinates $x^k_j$,
so by the theorem that
[every countable set of indices of a tower is bounded](../../../theorems/tower-countable-sets-bounded.md)
there is an index $\rho$ greater than all of them.

*The natural numbers lie in one $C_d$ at each coordinate.* We find an infinite set
$J \subseteq \mathbb{N}$ and, for each $j \in T$, an index $d_j$ such that
$x^k_j \in C_{d_j}$ whenever $k \in J$ and $x^k_j$ is a natural number. Treat the
coordinates $j \in T$ one at a time, starting from $J = \mathbb{N}$ and shrinking
$J$ to an infinite subset at each step. If only finitely many $k \in J$ have
$x^k_j \in \mathbb{N}$, remove them from $J$ and let $d_j$ be any index. Otherwise
the values $x^k_j \in \mathbb{N}$ for these $k$ are distinct, since the sets
$V(x^k)$ are pairwise disjoint, so they form an infinite set. By property 4 of the
sets $C_\alpha$ it meets some $C_{d_j}$ in an infinite set; keep in $J$ only the
$k$ with $x^k_j \in C_{d_j}$. A coordinate treated earlier keeps its property when
$J$ shrinks.

*A good term.* Choose an index $\beta$ greater than $\rho$ and every $d_j$, again
because countable sets of indices are bounded, and then $\delta \in E$ with
$\beta \le \delta$. By property 2, the set
$Z = \bigcup_{j \in T} (C_{d_j} \setminus C_\delta)$ is finite. The sets $V(x^k)$
are pairwise disjoint, so only finitely many of them meet $Z$; choose $k \in J$
with $V(x^k) \cap Z = \emptyset$. Let $j \in T$.

- If $x^k_j$ is an index $i$, then $i > \gamma$, since $i \notin D_\gamma$, and
  $i < \rho < \delta$, so $x^k_j \in B(\gamma, \delta, F)$.
- If $x^k_j$ is a natural number $n$, then $n \notin C_\gamma$ (as
  $n \notin D_\gamma$) and $n \notin F$. Also $n \in C_{d_j}$, as $k \in J$, and
  $n \notin Z$, so $n \in C_\delta$. Hence
  $n \in (C_\delta \setminus C_\gamma) \setminus F \subseteq B(\gamma, \delta, F)$.

So $x^k$ is good, a contradiction. $\blacksquare$
