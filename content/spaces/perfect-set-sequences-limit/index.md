---
name: Common limit of sequences in all perfect sets
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "⟨TopologyByExample.PrefixTreeEnd.new⟩"}
lean:
  type: TopologyByExample.PerfectSetSequences.Space
  module: TopologyByExample.Spaces.PerfectSetSequences
forms:
  subject: the space with a common limit of sequences in all perfect sets
---
## Definition

*The words.* Let $C=\{0,1\}^{\mathbb N}$ be the Cantor space of infinite binary words. For $e\in C$ and
$n\in\mathbb N$ let $e|n$ be the finite word formed by the first $n$ letters of $e$. Let $M$ be the set of all finite and
infinite binary words. Each finite word is isolated in $M$, and an infinite word $e$ has the basic neighbourhoods
$$
\{w\in M:e|n\text{ is a beginning of }w\},\qquad n\in\mathbb N.
$$
The space $M$ is homeomorphic to the closed subset $\{(e,k):e(i)=0\text{ for all }i\ge k\}$ of $C\times(\mathbb N\cup\{\infty\})$,
where a word is coded by its length $k$ and by the infinite word obtained by adding zeros. So $M$ is a compact
Hausdorff space with a countable base, and $C$ is a closed subspace of $M$. For a closed set $T\subseteq C$ the set
$$
T^{*}=T\cup\{e|n:e\in T,\ n\in\mathbb N\}
$$
is closed in $M$, because it corresponds to a continuous image of the compact space $T\times(\mathbb N\cup\{\infty\})$.

*The sequences.* The space $C$ has continuum many uncountable closed subsets $A$. Each of them contains a nonempty
closed set without isolated points, and such a set has cardinality continuum. By recursion of length continuum we
choose for every $A$ a point $x_A$ in such a subset of $A$, with $x_A\ne x_B$ for $A\ne B$. Then $x_A$ is a limit of other
points of $A$, and we choose a sequence $s_A$ of distinct points of $A\setminus\{x_A\}$ which converges to $x_A$.

*The space.* Let $X=M\cup\{\infty\}$ with $\infty\notin M$. A set $U\subseteq X$ is open if $U\cap M$ is open in $M$ and,
in case $\infty\in U$,

- $C\setminus U$ is countable, and
- for each $A$, almost all terms of $s_A$ lie in $U$.

These sets are closed under finite intersections and arbitrary unions. The space $M$ is an open subspace of $X$.

## Description

Two facts are used in the proofs.

(1) *If $F\subseteq X$ is closed and $\infty\notin F$, then $F\cap C$ is countable. In particular $F$ does not contain a nonempty
open subset of $C$.* The first part is the definition of the open sets, and nonempty open subsets of $C$ are uncountable.

(2) *Let $z_0,z_1,\dots$ be a sequence in $M$ which converges in $M$ to $x\in C$. If $x=x_A$ for some $A$, suppose also that no
$z_k$ is a term of $s_A$. Then $\{x,z_0,z_1,\dots\}$ is closed in $X$.* The set $S=\{x,z_0,z_1,\dots\}$ is compact, so it is closed in $M$, and it
is countable. Let $B$ be an uncountable closed set. If $x_B=x$, then no term of $s_B$ is in $S$. If $x_B\ne x$, then $x_B$ has a
neighbourhood that contains only finitely many points of $S$. Almost all terms of $s_B$ lie in this neighbourhood, and these
terms are distinct, so only finitely many of them are in $S$.

Each sequence $s_A$ converges both to $x_A$ and to $\infty$. Therefore $X$ is [not KC](kc-space.md) and
[not coherent](coherent.md). The space is [compact](compact.md) and [sober](sober.md), but it is
[not locally compact](locally-compact.md) at the point $\infty$. The sequences are numerous enough to make it
[sequential](sequential.md), and their limits are distinct, which is used to show that
[all retracts are closed](closed-retracts.md).
