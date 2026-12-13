---
name: Countable dispersion sets and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: has-countable-dispersion-set
status: lean
lean: TopologyByExample.AlexandroffDuplicate.hasCountableDispersionSet_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$
[has a countable dispersion set](../properties/has-countable-dispersion-set.md) if and
only if $X$ has a countable dispersion set.

## Proof

*If $X$ has a countable dispersion set.* Let $D \subseteq X$ be countable such that
$X \setminus D$ is totally disconnected. Then $i[D]$ is a countable subset of $D(X)$. Let
$C \subseteq D(X) \setminus i[D]$ be connected. If $C$ contains an outer point $o(x)$,
then $C \subseteq \{o(x)\}$ because $\{o(x)\}$ is clopen in $D(X)$, so $C$ has at most one
point. Otherwise $C \subseteq i[X \setminus D]$, so $p[C]$ is a connected subset of
$X \setminus D$, hence has at most one point; since $p$ is injective on $i[X]$, $C$ has at
most one point. Thus $D(X) \setminus i[D]$ is totally disconnected.

*If $D(X)$ has a countable dispersion set.* Let $S \subseteq D(X)$ be countable such that
$D(X) \setminus S$ is totally disconnected. Then $i^{-1}(S) \subseteq X$ is countable, and
$i$ maps any connected subset $C \subseteq X \setminus i^{-1}(S)$ continuously and
injectively into $D(X) \setminus S$, so $i[C]$ and hence $C$ have at most one point.
$\blacksquare$
