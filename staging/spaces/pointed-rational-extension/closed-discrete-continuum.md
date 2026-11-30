---
value: true
status: lean
lean: TopologyByExample.PointedRationalExtension.exists_closed_discrete_continuum_le
references:
  - {source: steen-seebach-2e, locator: "Examples 66–69, item 9, p. 89"}
---
The set $\mathbb{P}$ is closed, since its complement $\mathbb{Q}$ is open. It is discrete: for
$x \in \mathbb{P}$ the generating set $\{x\} \cup \mathbb{Q}$ is open and meets $\mathbb{P}$ only in
$x$. And $\mathbb{P}$ has cardinality $\mathfrak{c}$, being the complement of a countable set in
$\mathbb{R}$. $\blacksquare$

Since the space is [separable](separable.md), it is not normal, by the theorem that
[a separable space with a closed discrete subset of cardinality $\mathfrak{c}$ is not normal](../../theorems/jones-lemma-implies-not-normal.md),
and not countably paracompact, by the theorem that
[a separable space with a closed discrete subset of cardinality $\mathfrak{c}$ is not countably paracompact](../../theorems/jones-lemma-implies-not-countably-paracompact.md).
It does not have countable extent, by the theorem that
[a space with a closed discrete subset of cardinality $\mathfrak{c}$ does not have countable extent](../../theorems/closed-discrete-continuum-implies-not-countable-extent.md),
so it is not Lindelöf, since
[Lindelöf spaces have countable extent](../../theorems/lindelof-implies-countable-extent.md).
