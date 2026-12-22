---
value: false
status: lean
lean: TopologyByExample.AlephWords.not_countablyTightSpace
---
Let $x=(0,0)$, a vertex of the incidence chain, and let $A$ be the set of the one-letter words given by the leaves $(0,d,\{x\},t)$ with $d\in\mathbb N$ and $t$ a constant function. A neighbourhood of the one-letter word $x$ contains the one-letter words given by the letters of some basic neighbourhood of $x$ in the incidence chain, which has a threshold $n$, a finite set $F\not\ni x$ and a countable set $D\subseteq\mathbb R$. It contains the leaf $(0,n,\{x\},t)$ if $t$ takes a constant value outside $D$. So the word $x$ lies in the closure of $A$.

Let $A'\subseteq A$ be countable, and let $L$ be the countable set of the leaves that give its members. A vertex $y$ has a basic neighbourhood that misses $L$, namely the one that excludes the countably many tags $t(y)$ of leaves in $L$, and as all leaves in $L$ have height $0$, the end $+\infty$ together with all points of height at least $1$, and the end $-\infty$ together with all points of height at most $-1$, are neighbourhoods of the ends that miss $L$. So $L$ is closed in the incidence chain. Hence there is $n$ such that $P_n$ and $N_n$ do not meet $L$. Prepending letters of $P_n$ or $N_n$ never gives a member of $A'$, and the letters $a$ with $aw\notin A'$ form an open set for every word $w$. So $A'$ is closed, and the word $x$ does not lie in its closure. $\blacksquare$
