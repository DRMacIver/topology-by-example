---
name: A disjoint sum is first countable iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: first-countable
axioms: []
status: lean
lean: TopologyByExample.firstCountableTopology_sum_iff
---
## Statement

$X \sqcup Y$ is first countable if and only if $X$ and $Y$ are both first
countable.

## Proof

The sets $X$ and $Y$ are open in $X \sqcup Y$, and each carries its original
topology as a subspace. So for $x \in X$ a subset of $X$ is a neighbourhood of
$x$ in $X$ exactly when it is a neighbourhood of $x$ in $X \sqcup Y$. Every point
of $X \sqcup Y$ lies in $X$ or in $Y$, so it suffices to show that a point
$x \in X$ has a countable neighbourhood base in $X$ if and only if it has one in
$X \sqcup Y$; exchanging the roles of $X$ and $Y$ gives the same for points
of $Y$.

*A countable neighbourhood base in $X$ gives one in $X \sqcup Y$.* A countable
neighbourhood base of $x$ in $X$ consists of neighbourhoods of $x$ in
$X \sqcup Y$. It is a base there: if $N$ is a neighbourhood of $x$ in
$X \sqcup Y$, then $N \cap X$ is a neighbourhood of $x$ in $X$, so it contains a
member of the base.

*A countable neighbourhood base in $X \sqcup Y$ gives one in $X$.* Let
$\mathcal{N}$ be a countable neighbourhood base of $x$ in $X \sqcup Y$. Then
$\{N \cap X : N \in \mathcal{N}\}$ is a countable family of neighbourhoods of
$x$ in $X$. It is a base: a neighbourhood $M$ of $x$ in $X$ is a neighbourhood
of $x$ in $X \sqcup Y$, so it contains some $N \in \mathcal{N}$, and then
$N \cap X \subseteq M$. $\blacksquare$
