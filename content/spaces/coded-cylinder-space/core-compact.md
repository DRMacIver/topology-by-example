---
value: true
status: lean
lean: instance
---
We first show that for every path $p$ and every rational $a<b$, there
are arbitrarily large $n$ with $a<q_n<b$ and $p\in S_{p|n}$.

If arbitrarily long initial words of heights in $(a,b)$ are missing from
$K_p$, use those words. Otherwise $(a,b)$ is full for $p$ from some $N$.
Choose $a<q<b$ rational. At every positive depth $n$ labelled $(q,b,N)$,
the interval $(q,b)$ is also full from $N$, so $p\in S_{p|n}$.
Such depths are unbounded.

We claim
$$
B(U,a,F)\ll B(U,b,F).
$$
Take an open cover of the larger set. For each $p\in U$ choose a word
$s=p|n$ as above, long enough to avoid $F$ and to have $[s]\subseteq U$.
Then $s$ belongs to the larger set. Choose a basic neighbourhood
$B(V,c,G)$ of $s$ inside some cover member $W_p$. We have $p\in V$
and $c>h(s)>a$. Choose $k$ so large that $[p|k]\subseteq V$ and no
word in $G$ has length greater than $k$.

Every word $t$ of length greater than $k$ and height below $a$ whose
support meets $[p|k]$ belongs to $W_p$. Indeed $[t]$ meets $[p|k]$
and hence lies in it, so $S_t\subseteq V$.

Finitely many of the cylinders $[p|k]$ cover the compact set $U$.
Since supports are nonempty, the corresponding $W_p$ cover all words
of $B(U,a,F)$ longer than every selected $k$. Only finitely many shorter
words or words of the boundary length remain. Cover them individually.

Finally, given a point in an open set, choose a basic neighbourhood
$B(U,b,F)$ inside it, then choose $a$ strictly between the point's
height and $b$. The smaller basic neighbourhood is way below the given
open set by the claim. $\blacksquare$
