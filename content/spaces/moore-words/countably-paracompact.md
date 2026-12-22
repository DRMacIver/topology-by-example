---
value: false
status: lean
lean: TopologyByExample.MooreWords.not_countablyParacompactSpace
---
The proof that the layered Moore space is [not countably paracompact](../layered-moore/countably-paracompact.md) gives a sequence of distinct vertices $p_n$ on level $0$ such that, for all open $W_n\ni p_n$, there is a point all of whose neighbourhoods meet infinitely many $W_n$. Map the layered Moore space to the space of words by sending a letter $a$ to the one-letter word $a$ and both ends to the empty word $o$. This map is [continuous](../../theorems/block-words-real-maps.md).

Every set $S$ of one-letter words given by vertices on level $0$ is closed. In fact the vertices concerned form a closed set, so there is $n$ such that the tails $P_n$ and $N_n$ do not contain any of them. Prepending a letter of $P_n$ or $N_n$ never gives a member of $S$, and the letters $a$ with $aw\notin S$ form an open set for every word $w$. So the complement of $S$ is open. The claim follows from the theorem on [tangled sequences](../../theorems/tangled-sequences-and-countable-paracompactness.md). $\blacksquare$
