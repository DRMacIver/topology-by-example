---
name: 'Homogeneous sets for compact traces in $k$-Menger spaces'
kind: general
concerns:
  properties: [k-menger, compact]
status: lean
lean: TopologyByExample.CoverGames.compactTraces.ramsey
---
## Statement

Let $f\colon\mathbb N\to X$ be a sequence in a
[$k$-Menger](../properties/k-menger.md) space. Call a set of indices
*positive* if its image lies in no compact subset of $X$.
For any two-colouring of the unordered pairs from a positive set $S$,
there is a positive $T\subseteq S$ all of whose pairs have the same colour.

## Proof

*Diagonal selection.* Let $P_0\supseteq P_1\supseteq\cdots$ be positive
sets. We seek a positive $C\subseteq P_0$ such that for $x<y$ in $C$
we have $y\in P_{x+1}$.

Deleting finitely many indices preserves positivity. By
[positive selection](compact-traces-select-k-menger.md), choose
$g(n)\in P_n$ with $g(n)\ge n$ and positive range. Take
$0=b_0<b_1<\cdots$ such that $g(n)<b_{i+1}$ whenever $n<b_i$.
The finite sets $F_i=g[[b_i,b_{i+1})]$ have positive union. By the
[finite block lemma](compact-traces-select-blocks.md), applicable since
[$X$ is $k$-Lindelöf](k-menger-implies-k-lindelof.md), choose
$a_i=g(u_i)\in F_i$ with $b_i\le u_i<b_{i+1}$ and positive range.

Keep the even or the odd terms so that the remaining range $C$ is
positive. This is possible since two compact sets have compact union.
For retained indices $i<j$ we have $a_i<b_{i+2}\le u_j\le a_j$.
Thus $a_j\in P_{u_j}\subseteq P_{a_i+1}$, as required.

*Homogeneity.* Extend the colouring arbitrarily to all pairs of natural
numbers. Starting with $P_0=S$, take a positive
$P_{i+1}\subseteq P_i\setminus[0,i]$ on which all pairs with first
element $i$ have the same colour $c_i$. At least one colour class is
positive. On the diagonal set $C$ the colour of any pair $i<j$ depends
only on $i$, since $j\in P_{i+1}$. Take a positive subset of $C$ on
which $c_i$ is constant. $\blacksquare$
