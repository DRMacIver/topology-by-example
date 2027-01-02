---
name: 'Finitary permutations of an infinite word'
kind: general
concerns:
  properties: [bihomogeneous, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.FinitaryWords.word_facts
---
## Statement

The elements of $\mathbb N\times\mathbb N$ are called *positions*. Let $H$ be
the group of *finitary* permutations of $\mathbb N\times\mathbb N$, that is,
those moving only finitely many positions. It acts on functions $w:\mathbb N\times\mathbb N\to\mathbb N$ by
$(gw)(s)=w(g^{-1}s)$. Let $W$ be the orbit of the function
$w_0(i,j)=i$. The elements of $W$ are called *words* and their values *letters*.

* Every element of $H$ has finite order.
* Every element of $H$ fixes some word.
* There are words $w,v$ such that no $g\in H$ has $gw=v$ and $gv=w$.
* There is an infinite set $D\subseteq W$ such that for each $g\ne1$ in $H$
  there are only finitely many $w\in D$ for which $gw$ and $w$ agree after
  the letters $0$ and $1$ are identified.

## Proof

*Prescribing letters.* Let $S$ be a finite set of positions and
$f:S\to\mathbb N$. We show that some word takes the value $f(s)$ at each
$s\in S$. Choose an injection $k:S\to\mathbb N\times\mathbb N$ such that
$k(s)$ has first coordinate $f(s)$, and extend it to a permutation $k$ of
the finite set $S\cup k(S)$, and by the identity to an element of $H$. Then
$k^{-1}w_0=w_0\circ k$ is such a word.

*Finite order.* An element of $H$ permutes the finite set of positions it
moves, and some positive power of this permutation is the identity.

*Fixed words.* Let $g\in H$ and let $w$ be a word with value $0$ at all
positions moved by $g$. If $g^{-1}s=s$ then $(gw)(s)=w(s)$. Otherwise $s$ and
$g^{-1}s$ are both moved by $g$, so $(gw)(s)=0=w(s)$.

*Two words that cannot be interchanged.* Let $k$ be the cyclic permutation
$(0,0)\mapsto(1,0)\mapsto(2,0)\mapsto(0,0)$, and let $v=w_0\circ k$. Then
$v$ has the letters $1,2,0$ at the positions $(0,0),(1,0),(2,0)$, where
$w_0$ has $0,1,2$, and the two words agree elsewhere. Suppose $gw_0=v$ and
$gv=w_0$. Put $s=(0,0)$ and $s'=g^{-1}s$. Then $w_0(s')=v(s)=1$ and
$v(s')=w_0(s)=0$. But at a position where $w_0$ has letter $1$, the word $v$
has letter $1$ or $2$.

*The set $D$.* Let $s_0,s_1,\dots$ list the positions without repetition,
and let $\langle\cdot,\cdot\rangle$ be an injection
$\mathbb N\times\mathbb N\to\mathbb N$. For each $n$ let $w_n$ be a word
with letter $\langle n,i\rangle+1$ at $s_i$ for all $i\le n$. These words
have different letters at $s_0$, so $D=\{w_n:n\in\mathbb N\}$ is infinite.
Let $g\ne1$, and take a position $s_i$ with $g^{-1}s_i=s_j\ne s_i$. For
$n\ge i,j$ the letters of $w_n$ and $gw_n$ at $s_i$ are
$\langle n,i\rangle+1$ and $\langle n,j\rangle+1$. They are distinct and
both at least $1$, so they remain distinct when $0$ and $1$ are identified.
$\blacksquare$
