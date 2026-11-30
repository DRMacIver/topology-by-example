---
value: true
status: lean
lean: TopologyByExample.StrongUltrafilter.exists_closed_discrete_continuum_le
---
We show that $M$ is closed and discrete and has cardinality at least $\mathfrak{c}$.

*$M$ is closed*, since its complement $\mathbb{N}$ is open: it contains no point of $M$.

*$M$ is discrete.* For $F \in M$ the set $\mathbb{N} \cup \{F\}$ is open, since $F$ contains
$\mathbb{N}$, and it meets $M$ exactly in $\{F\}$.

*$M$ has cardinality at least $\mathfrak{c}$.* The construction of
[a discrete subspace of cardinality $\mathfrak{c}$ of the Stone–Čech compactification of the natural numbers](../stone-cech-naturals/results/discrete-subspace-continuum.md)
gives, for each $f : \mathbb{N} \to \{0, 1\}$, an ultrafilter $u_f$ on $\mathbb{N}$ that contains
no finite set, with $u_f \ne u_g$ for $f \ne g$. Each $u_f$ is free, so $f \mapsto u_f$ is an
injection of a set of cardinality $2^{\aleph_0} = \mathfrak{c}$ into $M$. $\blacksquare$
