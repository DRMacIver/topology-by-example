---
name: Urysohn separation and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: urysohn
status: lean
lean: TopologyByExample.AlexandroffDuplicate.t25Space_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[Urysohn](../properties/urysohn.md) if and only if $X$ is Urysohn.

## Proof

*If $X$ is Urysohn.* Let $a, b \in D(X)$ be distinct. If $a = o(x)$, then $\{o(x)\}$ and
$D(X) \setminus \{o(x)\}$ are disjoint clopen neighbourhoods of $a$ and $b$, so their
closures are disjoint; the case $b = o(y)$ is symmetric. If $a = i(x)$ and $b = i(y)$
with $x \ne y$, choose neighbourhoods $U$ of $x$ and $V$ of $y$ in $X$ with
$\overline{U} \cap \overline{V} = \emptyset$. By continuity of $p$,
$\overline{p^{-1}(U)} \subseteq p^{-1}(\overline{U})$ and
$\overline{p^{-1}(V)} \subseteq p^{-1}(\overline{V})$, so $p^{-1}(U)$ and $p^{-1}(V)$
are neighbourhoods of $a$ and $b$ with disjoint closures.

*If $D(X)$ is Urysohn.* For distinct $x, y \in X$, choose neighbourhoods $U$ of $i(x)$ and
$V$ of $i(y)$ in $D(X)$ with disjoint closures. Pulling back along the continuous
inclusion $i$ gives neighbourhoods $i^{-1}(U)$ and $i^{-1}(V)$ of $x$ and $y$ whose
closures satisfy $i[\overline{i^{-1}(U)}] \subseteq \overline{U}$ and
$i[\overline{i^{-1}(V)}] \subseteq \overline{V}$, hence are disjoint. $\blacksquare$
