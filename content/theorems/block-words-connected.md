---
name: Connectedness of the finite words
kind: general
status: lean
lean: TopologyByExample.BlockWords.Block.connected_words
concerns: {properties: [connected, has-dispersion-point]}
---
## Statement

In the [space of words](block-words.md) over a block $B$ with ends $p,q$ the set $W$ of all finite words is connected. Every connected subset of the space of words that does not contain the empty word $o$ has at most one point.

## Proof

*The set $W$ is connected.* Let $T$ be a subset of $W$ that is open and closed in $W$. For a word $w$ map $B$ to $W$ by sending $p$ to $w$, $q$ to $o$ and each letter $a$ to $aw$. This map is [continuous](block-words-real-maps.md). Its composition with the indicator function of $T$ is a continuous real function on $B$, so it takes the same value at $p$ and $q$. Hence $w\in T$ if and only if $o\in T$. As $w$ was arbitrary, $T=\varnothing$ or $T=W$.

*Endings.* Let $w$ be a word and let $G$ be a clopen subset of $B$ with $p,q\notin G$. Let $E(G,w)$ be the set of all words $vaw$ with $a\in G$ and $v$ any word. We show that $E(G,w)$ and its complement in the complement of $\{o\}$ are open. The letters $a$ with $au\in E(G,w)$ are those of $G$ if $u=w$, all letters if $u\in E(G,w)$, and none otherwise. In each case they form a clopen set of letters. Prepending any letter to a member of $E(G,w)$ gives a member of $E(G,w)$, and $o\notin E(G,w)$, so $E(G,w)$ is a basic open set. Since $G$ is closed and does not contain $p$, there is $n$ with $P_n\cap G=\varnothing$. If $u\notin E(G,w)$ and $a\in P_n$ is a letter, then $au\notin E(G,w)$. So the complement of $E(G,w)\cup\{o\}$ is a basic open set too.

*Sets without the empty word.* Let $C$ be a connected set with $o\notin C$. The points $d_i$ are isolated and closed, so if $d_i\in C$ then $C=\{d_i\}$. Suppose that $C$ contains two distinct words $v$ and $u$, where $v$ is not longer than $u$. Remove from both words their longest common ending $t$. As $v\neq u$, something remains of $u$, so $u=u'at$ for a letter $a$. Either $v=t$, or $v=v'bt$ with a letter $b\neq a$. Choose a clopen neighbourhood $G$ of $a$ that misses both ends and, in the second case, $b$. Then $u\in E(G,t)$ and $v\notin E(G,t)$, and $E(G,t)$ is open and closed in the complement of $\{o\}$. This contradicts the connectedness of $C$. $\blacksquare$
