---
name: 'Countably many bounds for blocks of moves in the compact-point game'
kind: general
concerns: {properties: [compact, metacompact]}
status: lean
lean: TopologyByExample.CompactPoint.Strategy.Wins.blocks
references:
  - source: qagt-v34n1-p1-clontz
    locator: 'Game 1.1, p. 1, Definitions 1.3–1.4, p. 2, and Lemma 3.7, pp. 8–9'
    note: 'For the game, memory restrictions and the use of intervening moves in a particular space. The countable coding argument here works for any noncompact space.'
---
## Statement

In **Gruenhage's compact-point game** on $X$, round $n\ge0$
starts with K playing a compact set $K_n$. Then P chooses
$$
p_n\in X\setminus\bigcup_{j\le n}K_j.
$$
K wins if P has no legal choice at some round, or if each point
of $X$ has a neighbourhood containing $p_n$ for only finitely many $n$. A **$k$-Markov strategy** for K can use
$n$ and the list of the last $k$ points, or the whole list so
far if $n<k$. A **$k$-tactic** uses just that list.

Suppose $X$ is noncompact and K has a winning $k$-Markov
strategy for some finite $k$. For a finite history $h$ of
points let $S(h)$ be the union of all the replies through the
one immediately after $h$, so $S(\varnothing)=K_0$.

There are compact-valued maps $R_i$ on $X$ for $i\in\mathbb N$
and a collection of legal histories, called boundaries, including
the empty history, with the following property. At each boundary
$h$ one can fix an index $i$ such that **every** legal next
point $y$ admits a continuation to a boundary $l$ with
$$
S(l)\subseteq S(h)\cup R_i(y).
$$
Every $R_i(y)$ contains $K_0$.

## Proof

A finite union of replies cannot exhaust $X$, so choose a legal
infinite play $(f_j)_{j\ge0}$. Since the strategy wins, every
compact set is visited only finitely often. Indeed, finitely many
neighbourhoods with finite visit sets cover it.

Use the $f_j$ as intermediate moves, called fillers. Take as
boundaries those legal histories whose visible entries are all
fillers. To describe the situation at $h$, record

- the round number,
- a list of filler indices giving the visible entries,
- the finite set $\{j:f_j\in S(h)\}$.

There are countably many such records. For each record $i$
that occurs choose one representative history $g$.

Given $y$, append $y$ to $g$ formally, even if $y$ was forbidden
there. The strategy specifies replies on all input lists. Append
$k$ fillers in succession, choosing each outside all replies so
far. At each step only finitely many filler indices are forbidden.
Let $R_i(y)$ be the union of $K_0$ and the $k+1$ replies following
these appended moves.

Starting from any boundary with this record and playing a legal
$y$, use the very same fillers. After each appended move the round
and visible entries still agree in the two histories. Hence the
new replies agree, and the sets of forbidden filler indices still
agree as well. All the added moves are therefore legal. The last
$k$ entries are fillers and the desired inclusion holds. $\blacksquare$
