---
name: 'Compact sets of words on alphabets with closed countable subsets'
kind: transfer
operator: short-words
clauses:
  - [~arg1.countable-sets-closed, result.anticompact]
status: lean
lean: TopologyByExample.ShortWord.anticompact
lean_proof: 'fun h ↦ TopologyByExample.ShortWord.anticompact h.out'
---
## Statement

If [countable subsets of $X$ are closed](../properties/countable-sets-closed.md),
the [space of finite words](../operators/short-words.md) $W(X)$ is
[anticompact](../properties/anticompact.md).

## Proof

Fix a countable set $D$ of words and let $T$ be the countable set of
all their letters. Given a word $w$ of length $n$ and support $A$, put
$V=X\setminus(T\setminus A)$. This is open by hypothesis. The open
neighbourhood $W_n(V)$ of $w$ meets $D$ in a subset of $W_n(A)$,
a finite set.

If a compact subset were infinite, take for $D$ a countably infinite
subset. Finitely many of these neighbourhoods cover the compact set,
so $D$ is finite, a contradiction. $\blacksquare$
