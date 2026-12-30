---
name: An uncountable grid with locally finite thinnings rules out a 2-Markov Menger strategy
kind: general
concerns: {properties: [2-markov-menger, strategically-menger]}
status: lean
lean: TopologyByExample.CoverGames.ThinGrid.not_two_markov
---
## Statement

Suppose a space $X$ contains points $x_{ij}$ indexed by two uncountable
sets $I,J$. Write $R_i=\{x_{ij}:j\in J\}$. An indexed family of sets is
*locally finite* if every point of $X$ has a neighbourhood meeting the
sets with only finitely many indices. Assume that

* every infinite subfamily of the indexed rows $R_i$ has an infinite
  locally finite subfamily, and
* for each $i$, every infinite subfamily of the indexed singletons
  $\{x_{ij}\}$ has an infinite locally finite subfamily.

Then $X$ is not [2-Markov Menger](../properties/2-markov-menger.md).

## Proof

Suppose the second player has such a strategy. Write $F_n(C,D)$ for the
union of its finite response in inning $n$ to the current cover $D$ and the preceding cover $C$. In inning zero the preceding cover has no effect.

Fix $k$. Call a row $i$ **available** if there is a cover $A$ with the
following property. For every cover $C$ and infinite $D\subseteq J$
some cover $B$ satisfies
$$
R_i\cap F_{2k+1}(B,A)=\varnothing,
\qquad
x_{ij}\notin F_{2k}(C,B)\quad\text{for some }j\in D.
$$

Only finitely many rows are unavailable. Otherwise choose infinitely
many of them forming a locally finite family. Take $A$ to consist of
all open sets meeting just finitely many of these rows. On each chosen
row $i$, choose $C_i$ and $D_i$ witnessing failure for $A$. Thin the
points indexed by $D_i$ to an infinite locally finite subfamily on each
row. Take $B$ to consist of the open sets meeting only finitely many of
these selected points on each row. This covers $X$. At any point first
choose a neighbourhood meeting finitely many chosen rows, then shrink
it for each of those rows. The finite response to $(B,A)$ misses some
chosen row $i$. The finite response to $(C_i,B)$ misses one of its
selected points, contradicting the witnesses.

Since $I$ is uncountable, some $i$ is available for every $k$. Choose
corresponding covers $A_k$.
Put $A_{-1}=A_0$. For each $k$ let $C=A_{k-1}$. The definition with
arbitrary infinite $D$ says that only finitely many $j$ fail the two
displayed requirements for every $B$. Since $J$ is uncountable, there is a single $j$ outside all these
finite exceptional sets. Take such a $j$, and choose the corresponding $B_k$.
The play $B_0,A_0,B_1,A_1,\ldots$ misses $x_{ij}$ throughout. $\blacksquare$
