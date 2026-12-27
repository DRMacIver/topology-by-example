---
name: 'Predicting the next bit from an interval separator'
kind: general
concerns:
  properties: [normal, completely-normal]
status: lean
lean: TopologyByExample.GammaTowers.Tree.Coding.not_normal
---
## Statement

Let $B$ be a [chain](../families/gamma-towers/index.md) and
$r_i\in 2^{\mathbb N}$ for $i<\omega_1$ sequences with infinitely
many zeros. Fix distinct even integer codes for all finite binary
words. Suppose that for each $i,j$, eventually
$$
 \operatorname{code}(r_i\upharpoonright n)\in B_j
 \quad\Longleftrightarrow\quad i<j .
$$
Colour the prefix of length $n$ on $r_i$ red when $r_i(n)=1$
and blue otherwise. Write $R_i$ for the set of red codes and put
$D_i=B_i\cup R_i$. Then $D$ is a chain and the
[successor subspace](../families/gamma-towers/results/successors.md)
of $X(D)$ is not normal.

## Proof

If $i<j$, almost all prefixes on $r_i$ have codes in $B_j$ but
outside $B_i$. Thus $D_i\subseteq^*D_j$, with the infinitely
many late blue codes witnessing strictness. The sequences $r_i$
are distinct, since the prefixes of $r_i$ and $r_j$ eventually
give opposite answers at $B_j$.

If the successor subspace were normal, take a
[partitioner](../families/psi-spaces/results/normality.md) $Z$
for the increments $D_{i+1}\setminus D_i$ indexed by nonzero
limit ordinals. Fix such a limit $i$. On the branch $r_{i+1}$,
all sufficiently late red codes lie in $D_{i+1}\setminus D_i$.
Indeed they avoid $B_i$ eventually and the branches $r_i$ and
$r_{i+1}$ share only finitely many prefixes. The late blue
codes lie in $D_{i+2}\setminus D_{i+1}$. Hence eventually
$$
 r_{i+1}(n)=1\quad\Longleftrightarrow\quad
 \operatorname{code}(r_{i+1}\upharpoonright n)\in Z.
$$
For fixed $Z$, any prefix from which this prediction is
always correct determines the whole branch by induction.
There are only countably many finite words and uncountably
many countable limit ordinals, a contradiction. $\blacksquare$
