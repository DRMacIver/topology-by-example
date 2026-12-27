---
name: Every point of the word tree has uncountable π-character
kind: general
concerns:
  properties: [countable-pi-character, t1]
  spaces: [tree-of-pointed-lines]
status: lean
lean: TopologyByExample.PointedWordTree.uncountable_localPiBase
---
## Statement

Let $o$ be a nonisolated point of a $T_1$ space $X$. At every
point of the [word tree](../spaces/tree-of-pointed-lines/index.md)
$T(X,o)$, every local $\pi$-base is uncountable.

## Proof

Fix a word $p$ and any sequence of nonempty open sets $U_n$.
Each [contains arbitrarily long words](pointed-word-tree-meagre.md).
Choose $p_n\in U_n$ of length greater than both $n$ and $|p|$.
The set of chosen points meets each branch in only finitely many
points since words on the branch at $q$ have length at most
$|q|+1$. Thus its preimage in each branch is closed by injectivity
and the $T_1$ assumption. The chosen set is closed, so its
complement is a neighbourhood of $p$ containing none of the $U_n$
as a subset. This excludes every countable local $\pi$-base,
enumerating a finite one with repetitions. $\blacksquare$
