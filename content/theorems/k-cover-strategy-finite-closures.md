---
name: 'A criterion for choosing one set at a time in the $k$-cover game'
kind: general
concerns:
  properties: [strategically-k-menger, strategically-k-rothberger, compact]
status: lean
lean: TopologyByExample.CoverGames.strategicKRothberger_of_finite_dense
---
## Statement

Let $X$ be [strategically $k$-Menger](../properties/strategically-k-menger.md).
Suppose that a closed set $S\subseteq X$ is compact whenever every
open cover of $X$ has a finite subfamily whose union has closure
containing $S$. Then $X$ is
[strategically $k$-Rothberger](../properties/strategically-k-rothberger.md).

## Proof

The space is [$k$-Menger](strategically-k-menger-implies-k-menger.md),
hence [$k$-Lindelöf](k-menger-implies-k-lindelof.md) and therefore
[Lindelöf](k-lindelof-implies-lindelof.md).

Fix a winning strategy $F$ for the second player in the $k$-Menger
game. For each finite history $s$ of covers in this game, write
$F(s,\mathcal V)$ for the finite response to the next $k$-cover
$\mathcal V$. Put
$$
K_s=\bigcap_{\mathcal V}\overline{\bigcup F(s,\mathcal V)}.
$$
Each $K_s$ is compact. Indeed, given an open cover of $X$ with no
finite subcover, the finite unions of its members form a $k$-cover.
The union of the response to this $k$-cover is a finite union of
members of the original cover, and its closure contains $K_s$.

In the $k$-Rothberger game assign the empty history to turn $0$.
At a turn $i$ with assigned history $s$, choose a member $U$ of the
current $k$-cover containing $K_s$. The complements of the closed sets
in the intersection defining $K_s$ cover $X\setminus U$. This is a
nonempty closed subset of a Lindelöf space, so countably many suffice.
List the corresponding $k$-covers as $\mathcal V_j$ for
$j\in\mathbb N$, repeating if necessary. Fix a bijection
$b\colon\mathbb N^2\to\mathbb N$ with $b(i,j)\ge i$, for instance
by listing pairs in order of increasing sum. Assign the history
$s$ followed by $\mathcal V_j$ to turn $b(i,j)+1$. Every positive
turn now has exactly one assignment, made at an earlier turn.
Fixing all these choices in advance gives a strategy.

Suppose no chosen $U$ contains a particular compact set $C$. At each
assigned history $s$, some $x\in C\setminus U$ lies outside the
closure of $\bigcup F(s,\mathcal V_j)$ for some $j$. Thus the
response to $\mathcal V_j$ has no member containing $C$, and the
extended history is assigned to a later turn. Following such
extensions from the empty history gives a play defeating $F$.
$\blacksquare$
