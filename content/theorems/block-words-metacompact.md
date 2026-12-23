---
name: Metacompactness of spaces of words
kind: general
status: lean
lean: TopologyByExample.BlockWords.Block.metacompactSpace
concerns: {properties: [metacompact]}
---
## Statement

Let $B$ be a block with two ends as in the definition of the [space of words](block-words.md). Suppose that each letter $a$ has an open neighbourhood $O(a)$ in $B$ such that every letter lies in $O(a)$ for only finitely many letters $a$. Then the space of words over $B$ is [metacompact](../properties/metacompact.md).

## Proof

To each point $d_i$ assign the open set $\{d_i\}$, to the empty word the whole space, and to a word $aw$ the set of all words $vbw$, where $b\in O(a)$ is a letter and $v$ is any word. This set is open, because the letters that can be prepended to a word $u$ to give one of its members are those of $O(a)$ if $u=w$, all letters if $u$ is a member, and none otherwise, and the empty word is not a member.

A word $u$ lies in the set assigned to $aw$ only if $u=vbw$ with $b\in O(a)$. There are finitely many ways of writing $u$ as $vbw$, and for each of them there are finitely many such $a$. So $u$ lies in finitely many of the assigned sets. The point $d_i$ lies only in the sets assigned to $d_i$ and the empty word. The claim follows from the theorem on [point-finite neighbourhood assignments](point-finite-neighbourhoods-metacompact.md). $\blacksquare$
