---
value: false
status: lean
lean: TopologyByExample.AlephWords.not_countablyParacompactSpace
---
Let $p_n=(0,n)$ for $n\in\mathbb N$, a vertex of height $0$ of the incidence chain, and let $W_n$ be open sets of the incidence chain with $p_n\in W_n$. Choose basic neighbourhoods of $p_n$ in $W_n$ given by a threshold $k_n$, a finite set $F_n$ and a countable set $C_n$. Let $y=(0,r)$ be a vertex that is different from all $p_n$ and lies in no $F_n$. We show that every neighbourhood of $y$ meets $W_n$ for all but finitely many $n$. Let the neighbourhood contain the basic neighbourhood given by $k$, $F$ and $C$. If $p_n\notin F$, which holds for all but finitely many $n$, then the leaf of height $0$, depth $\max(k_n,k)$ and support $\{p_n,y\}$ whose tag at $p_n$ is not in $C_n$ and whose tag at $y$ is not in $C$ belongs to both sets.

The map from the incidence chain to the space of words that sends a letter $a$ to the one-letter word $a$ and both ends to the empty word is [continuous](../../theorems/block-words-real-maps.md). Every set $S$ of vertices of height $0$ is closed in the incidence chain, and the tails $P_n$ and $N_n$ do not meet it. So prepending a letter of these tails never gives a one-letter word from $S$, and the one-letter words from $S$ form a closed set. The claim follows from the theorem on [tangled sequences](../../theorems/tangled-sequences-and-countable-paracompactness.md). $\blacksquare$
