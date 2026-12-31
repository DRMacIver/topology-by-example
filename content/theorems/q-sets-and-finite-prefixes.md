---
name: Reading binary functions on Q-sets from finite prefixes
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.ExtremalTree.isQSubset_iff_readers
---
## Statement

A subset $Q$ of [Cantor space](../spaces/cantor-set/index.md)
$2^{\mathbb N}$ is a [$Q$-set](../axioms/uncountable-q-set.md) if and only if
every binary function $f$ on $2^{\mathbb N}$ admits a sequence of colourings
$r_n:2^n\to\{0,1\}$ with the following property. For each $x\in Q$,
$$
r_n(x|n)=f(x)
$$
for all sufficiently large $n$, where $x|n$ is the prefix of length $n$.

## Proof

Suppose $Q$ is a $Q$-set. Each colour class of $f$ is a relative
$F_\sigma$. List closed subsets $F_j$ of Cantor space, each labelled by a colour,
so that the traces $F_j\cap Q$ cover $Q$ and $f$ takes the value of the
label of $F_j$ on $F_j\cap Q$.
Give a word of length $n$ the label of the first $F_j$ meeting its
cylinder. Use colour $0$ if there is no such $F_j$.

For $x\in Q$ let $j$ be the first index with $x\in F_j$. The finitely many
earlier closed sets all miss $x$, so sufficiently long prefixes of $x$
have cylinders missing them all. These prefixes receive the label of
$F_j$, which is $f(x)$.

Conversely, for $A\subseteq Q$ take colourings that read its characteristic
function. The sets $B_n=\{x:r_n(x|n)=1\}$ are clopen in Cantor space, and
$$
A=Q\cap\bigcup_n\bigcap_{m\ge n}B_m.
$$
Thus all subsets of $Q$ are relative $F_\sigma$ sets. $\blacksquare$
