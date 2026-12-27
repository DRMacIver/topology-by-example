---
name: 'Labelling words under a common gap bound'
order: 18
status: lean
lean: TopologyByExample.GammaTowers.Chain.read_exact
---
## Statement

Suppose $F\colon\mathbb N\to\mathbb N$ *bounds the gaps* of
the increments. That is, for each $i$ and all sufficiently
large $k\in E_i$ there is $j\in E_i$ with $k<j\le F(k)$.

Using distinct even codes for finite binary words, there is
a finite-to-one surjection $q\colon\mathbb N\to\mathbb N$
such that $B_i=q^{-1}(C_i)$ gives a chain with the same
prefix test as in the [threshold construction](scores.md).
For $r_j=\chi_{E_j}$ and each pair $i,j$, eventually
$$
 \operatorname{code}(r_j\upharpoonright n)\in B_i
 \quad\Longleftrightarrow\quad j<i.
$$

## Proof

For a word $s$ of length $n$, label its code by any $k<n$
with $s(k)=1$ and $n\le F(k)$ if possible. Otherwise label it
by the code itself. On integers $a$ unused as codes put
$q(a)=\lfloor a/2\rfloor$. The odd integers give surjectivity.
A label $k$ obtained by choosing a position occurs only among
words of length at most $F(k)$, and there are only finitely
many other occurrences. Thus $q$ is finite-to-one, so inverse
images preserve almost inclusion and strictness.

Fix $j$. On a sufficiently long prefix of $r_j$ take the last
one, at position $k$. It lies far enough in $E_j$ for the
gap bound to apply. The next member of $E_j$ is at least $n$,
so $n\le F(k)$. Thus a permitted label exists, and any such
label lies in $E_j$. If $j<i$ then $E_j$ is almost contained
in $C_i$, and otherwise $E_j$ meets $C_i$ only finitely.
Each exception affects finitely many words. This proves the test. $\blacksquare$
