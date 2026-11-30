---
value: true
status: lean
lean: TopologyByExample.RationalExtensionPlane.exists_closed_discrete_continuum_le
---
Let $P = \mathbb{R}^2 \setminus D$. It is closed, since $D$ is open, being a union of open
singletons. It is discrete: for $x \in P$ the generating set $\{x\} \cup D$ is open and meets $P$
only in $x$. And $P$ has cardinality $\mathfrak{c}$, being the complement of a countable set in
$\mathbb{R}^2$, which has cardinality $\mathfrak{c}$. $\blacksquare$

Since the space is [separable](separable.md), it is not normal, by the theorem that
[a separable space with a closed discrete subset of cardinality $\mathfrak{c}$ is not normal](../../theorems/jones-lemma-implies-not-normal.md),
and not countably paracompact, by the theorem that
[a separable space with a closed discrete subset of cardinality $\mathfrak{c}$ is not countably paracompact](../../theorems/jones-lemma-implies-not-countably-paracompact.md).
It does not have countable extent, by the theorem that
[a space with a closed discrete subset of cardinality $\mathfrak{c}$ does not have countable extent](../../theorems/closed-discrete-continuum-implies-not-countable-extent.md),
so it is not Lindelöf, since
[Lindelöf spaces have countable extent](../../theorems/lindelof-implies-countable-extent.md).
