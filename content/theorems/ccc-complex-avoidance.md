---
name: Outside a countable set, every face of a ccc complex has uncountably many extensions avoiding finite lists
kind: general
concerns: {properties: [countable-chain-condition, corson-compact, countably-metacompact]}
status: lean
lean: TopologyByExample.Independence.Punctured.avoid
---
## Statement

Let $\mathcal C$ be a [ccc complex](punctured-ccc-complex-extent.md) on
an uncountable set $E$. Give each vertex $i$ a finite forbidden list
$F(i)\subseteq E$. There is a countable $S\subseteq E$ such that for every
face $p$ disjoint from $S$ there are uncountably many $i\in E$ for which
$p\cup\{i\}$ is a face and $F(i)\cap p=\varnothing$.

## Proof

Call a face bad if there are only countably many such $i$. The
empty face is good. It suffices to rule out an uncountable disjoint
family of bad faces. Indeed the union of a maximal disjoint family of
bad faces then serves as $S$.

Suppose such an uncountable family exists. In each member $p$ choose
$i_p\in p$. Thin the finite sets $p\cup F(i_p)$ to an uncountable
Δ-system, indexed by the faces, and discard the finitely many faces
meeting its root. For distinct remaining faces $p,q$ we now have
$p\cap F(i_q)=\varnothing$.

Some remaining $p$ is compatible with uncountably many $q$, meaning
$p\cup q$ is a face. Indeed a maximal family of pairwise incompatible
faces is countable by ccc and every face is compatible with a member
of this family. Thus uncountably many distinct $i_q$ give extensions
of $p$ avoiding its vertices, contradicting badness. $\blacksquare$
