---
name: 'A matrix supporting every parallel game below an ordinal'
kind: general
status: lean
lean: TopologyByExample.Alpha.Overlap.rich_ranked
---
## Statement

Fix a countable infinite
[additively indecomposable ordinal](alpha-incidence-game-cost.md)
$\lambda$. For an array $S=(S_n)$ on $D=\mathbb N^2$ call
$C\subseteq D$ *rich* if for every $i<\omega$ and $\alpha<\lambda$
the first player in the [parallel game](alpha-incidence-game.md)
with $S$ and budget $\alpha$ cannot force emptiness from
$\{z\in C:z_1\ge i\}$, where $z_1$ is the first coordinate.

There is an array $S$ of
[incidence rank](alpha-incidence-compact-rank.md) at most
$\omega\cdot\lambda$ for which $D$ is rich. Each $S_n$ is infinite
and contained in the union of the first $n+1$ standard rows
$\{j\}\times\mathbb N$, $0\le j\le n$.

## Proof

*The array.* Choose a surjection $e:\mathbb N\to\lambda$. Let the
second coordinate of a cell code a finite set of triples $(n,a,r)$
of natural numbers, each such set having infinitely many codes.
Assign a triple the value $\omega\cdot e(a)+r$. Put $z\in S_n$ if
$z_1\le n$ and its code includes some $(n,a,r)$ with $a,r\le n$
whose value is strictly below the values of all the coded triples
with first entry less than $n$.

Singleton records $\{(n,0,0)\}$ give infinitely many points of
$S_n$ in the zeroth row. Use the value of any witnessing triple as
the occurrence rank. The bounds on $a,r$ give only finitely many
possible ranks in $S_n$. The comparison with earlier labels gives
strict decrease. All ranks are below $\omega\cdot\lambda$.

*Survival.* Fix the starting row threshold $i$ and use row $i$
itself. Whenever the first player decreases the budget to $\gamma$
and announces a bound $m$, choose $a$ with $e(a)=\gamma$. Give a
threshold at least $i,a,m$ and above all labels used in preceding
moves. For the response $F$ record
$$
(n,a,|\{j\in F:j>n\}|)\qquad(n\in F).
$$
The last coordinate is at most $m$ and decreases strictly within
the move. Across moves the ordinal $e(a)$ decreases strictly.
Thus after every finite play the cell in row $i$ whose column
codes exactly the record so far has survived every move. No
strategy can force emptiness. $\blacksquare$
