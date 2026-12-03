---
value: false
status: lean
lean: TopologyByExample.Ellentuck.not_metacompactSpace
---
Consider the closed subspace $F$ consisting of all infinite subsets of $\mathbb{N}$ containing every odd natural number. It is separable: the countably many sets consisting of all odd numbers together with finitely many even numbers meet every nonempty open subset of $F$.

Inside $F$, let $D$ consist of the sets containing exactly one of $4n$ and $4n+2$ for every $n \in \mathbb{N}$. The set $D$ is closed in $F$: if $B \in F \setminus D$, then for some $n$ either $B$ contains both $4n$ and $4n+2$ (so $[\{4n, 4n+2\}, B]$ misses $D$) or $B$ omits both (so $[\emptyset, B]$ misses $D$). Distinct members of $D$ are incomparable under inclusion, so for each $B \in D$ the basic neighbourhood $[\emptyset, B]$ meets $D$ only at $B$; thus $D$ is discrete. Independent binary choices in the pairs $\{4n, 4n+2\}$ give $|D| = \mathfrak{c}$.

If the Ellentuck space were metacompact, its closed subspace $F$ would be metacompact (every open cover of $F$ extends to an open cover of the whole space by adding $F^c$, and restricting a point-finite open refinement to $F$ yields a point-finite open refinement on $F$). Since [separable metacompact spaces are Lindelöf](../../theorems/separable-metacompact-implies-lindelof.md) and [Lindelöf spaces have countable extent](../../theorems/lindelof-implies-countable-extent.md), the closed discrete subspace $D$ of $F$ would be countable, contradicting $|D| = \mathfrak{c}$. $\blacksquare$
