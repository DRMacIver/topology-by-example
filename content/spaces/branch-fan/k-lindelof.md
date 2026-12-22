---
value: false
status: lean
lean: TopologyByExample.BranchFan.not_kLindelof
---
Order the words by extension. Every antichain is closed and discrete.
Indeed, a branch meets it at most once, and each word is isolated.
In particular the immediate successors of a word form an infinite closed
discrete set, so every compact set misses some successor of each word.

For a compact set $K$, form $U_K$ by deleting from the fan all the
minimal words outside $K$. These words form an antichain, so $U_K$ is
open. It contains $K$ and is proper, since a shortest word outside $K$
is deleted. Thus the $U_K$ form a $k$-cover.

Given any sequence $(K_n)$ of compact sets, start at the empty word
and at step $n$ choose an immediate successor outside $K_n$. This
branch converges to $\infty$, so together they form a compact set.
For each $n$ the first word on the branch outside $K_n$ is missing from
$U_{K_n}$. Thus no countable subfamily is a $k$-cover. $\blacksquare$
