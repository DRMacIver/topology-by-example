---
value: false
status: lean
lean: TopologyByExample.Ellentuck.not_normalSpace
references:
- {source: plewik-completely-ramsey-1987, locator: "Proposition 4, p. 132"}
---
Let $O$ be the set of odd natural numbers and let $F$ consist of all infinite subsets of $\mathbb{N}$ containing $O$. This subspace is closed: if $B$ omits an odd number, every point of $[\emptyset, B]$ omits it too. It is separable, since the countably many sets $O \cup s$, for finite $s \subseteq \mathbb{N}$, meet every nonempty relative basic open set $[t, A] \cap F$ (take $s = t$).

Inside $F$, let $D$ consist of the sets containing exactly one of $4n$ and $4n+2$ for every $n \in \mathbb{N}$. The set $D$ is closed: if $B \in F \setminus D$ contains both $4n$ and $4n+2$ for some $n$, then $[\{4n, 4n+2\}, B]$ misses $D$; if $B$ omits both, then $[\emptyset, B]$ misses $D$. Distinct members of $D$ are incomparable under inclusion, so $[\emptyset, B]$ meets $D$ only at $B$ for each $B \in D$; thus $D$ is discrete. Independent binary choices in the pairs $\{4n, 4n+2\}$ give $|D| = \mathfrak{c}$.

By [Jones's lemma](../../theorems/jones-lemma.md), $F$ is not normal. Since [normality passes to closed subspaces](../../theorems/closed-subspace-normal.md), the whole space is not normal either. $\blacksquare$
