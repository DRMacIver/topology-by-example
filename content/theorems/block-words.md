---
name: A regular Hausdorff space of words from a block with two ends
kind: general
concerns: {properties: [regular-hausdorff, t1, functionally-hausdorff]}
status: lean
lean: TopologyByExample.BlockWords.Block.regular
---
## Statement

Take a [$T_1$](../properties/t1.md) space $B$ with distinguished points
$p,q$ at which every continuous real function takes equal values.
Give $p,q$ open neighbourhood bases $(P_n)$ and $(N_n)$, respectively,
indexed from zero, with
$$
P_0\cap N_0=\varnothing,\qquad
\overline{P_{n+1}}\subseteq P_n,\qquad
\overline{N_{n+1}}\subseteq N_n.
$$
Call the other points *letters* and assume each has a neighbourhood
base of clopen subsets of $B$ missing both ends.

Take all finite words in the letters, including the empty word $o$,
and add distinct points $d_i$ for $i\in\mathbb N$. Write $aw$ for
the child of $w$ formed by prepending the letter $a$.

Use as a base the sets $S$ satisfying the following conditions for
some common $n$.

* For each $w$, the set of letters $a$ with $aw\in S$ is open in
  the subspace of letters.
* If $w\in S$ and $a\in P_n$ is a letter, then $aw\in S$.
* If $o\in S$, then $S$ contains every $d_i$ for $i\ge n$
  and every $aw$ with $a\in N_n$, for arbitrary $w$.

These sets define a [regular Hausdorff](../properties/regular-hausdorff.md)
topology.

## Proof

The conditions hold for the whole space and pass to finite intersections
by taking the larger threshold. The $d_i$ are isolated. To see that
singletons are closed, take their complements. For a singleton
$\{aw\}$ choose the threshold high enough to exclude $a$ from both
tails. The first condition holds since letters form a $T_1$ subspace.
For $\{d_i\}$ take $n>i$, and for $\{o\}$ any $n$ works.

For a clopen set $G$ missing both ends, let $C_n(G,w)$ consist of
the words $aw$ with $a\in G$ and all their descendants obtained
by repeatedly prepending letters of $P_n$. Let $R_n$ consist of
$o$, the points $d_i$ for $i\ge n$, the words $aw$ with $a\in N_n$
and arbitrary $w$, and all words obtained from the listed words
by repeatedly prepending letters of $P_n$.

These are basic sets. In each family of siblings the allowed letters
are given by a union of some of the open sets $G,P_n,N_n$, restricted
to letters. The two propagation conditions hold by construction.
They give neighbourhood bases at $aw$ and $o$, respectively, with
$G$ running through clopen neighbourhoods of $a$ missing both ends.
Indeed, in any basic neighbourhood of $aw$ choose $G$ inside its
open set of letters above $w$. The propagation rules then supply
all of $C_n(G,w)$. At $o$ the rules supply all of $R_n$.

Inside either neighbourhood use the same construction replacing
$P_n,N_n$ by $\overline{P_{n+1}},\overline{N_{n+1}}$. This still
contains the corresponding basic neighbourhood at $n+1$. It is closed.
In fact each family of siblings now meets it in a relatively closed
set. In the complement of the modified $R_n$, prepending letters of
$P_n$ cannot enter it, since $P_n$ misses $\overline{N_{n+1}}$.
For the modified $C_n(G,w)$, take both tails far enough out to miss
$G$. Prepending a positive letter from that tail to a word outside
cannot enter the modified set, and negative letters from the other
tail can never lead into it, since they also miss
$\overline{P_{n+1}}$. Thus in each case the complement is basic.
This proves regularity and hence Hausdorffness. $\blacksquare$
