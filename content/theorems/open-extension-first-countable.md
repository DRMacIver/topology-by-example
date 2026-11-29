---
name: An open extension is first countable iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: first-countable
status: lean
lean: TopologyByExample.OpenExtension.firstCountableTopology_iff
---
## Statement

$X^+$ is [first countable](../properties/first-countable.md) if and only if $X$
is first countable.

## Proof

*If $X$ is first countable.* The open set $\{p\}$ is contained in every
neighbourhood of $p$, so it is a neighbourhood base at $p$. Let $x \in X$, and let
$U_0, U_1, \dots$ be open sets of $X$ containing $x$ that form a neighbourhood
base at $x$ in $X$ (the interiors of the members of a countable neighbourhood
base). The sets $U_n \cup \{p\}$ are open neighbourhoods of $x$ in $X^+$. Every
neighbourhood of $x$ in $X^+$ contains an open set $U \cup \{p\}$ with $U$ open in
$X$ and $x \in U$, and some $U_n$ lies in $U$, so $U_n \cup \{p\}$ lies in it. So
$X^+$ is first countable.

*If $X^+$ is first countable.* By the theorem that
[a space is a closed subspace of its open extension](open-extension-closed-subspace.md), $X$ is a subspace of $X^+$. A subspace $S$ of a first countable
space is first countable: if $\mathcal{B}$ is a countable neighbourhood base at
$s \in S$, the sets $B \cap S$, $B \in \mathcal{B}$, form one in $S$.
$\blacksquare$
