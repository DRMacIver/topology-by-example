---
name: 'A parallel game for preserving incidence ranks'
kind: general
status: lean
lean: TopologyByExample.Alpha.Overlap.erase
---
## Statement

Fix arrays $S=(S_n)$ and $T=(T_n)$ of subsets of
$D=\mathbb N^2$. Start with a set $C\subseteq D$ and an ordinal
budget $\alpha$. At a move the first player names a strictly
smaller budget and a finite bound $m$. The second player chooses
a number $N$. The first player then names a set $F$ of at most
$m$ indices at least $N$. Replace the current set $A$ by
$$
\{z\in A:z\in S_n\text{ for every }n\in F\}.
$$
The first player may stop whenever the desired condition holds,
including before any move. Strict budget decreases make every
play finite. Say the player *forces* a condition if there is a
strategy ensuring it.

Write $U(J)=\bigcup_{j\in J}T_j$. Suppose $\alpha$ is countable,
$T$ has [incidence rank](alpha-incidence-compact-rank.md) at most
$\omega\cdot\beta$, and $I\subseteq\mathbb N$ is infinite. Suppose
that for each infinite $J\subseteq I$ the first player can force
the final set inside $U(J)$ from $C$ at budget $\alpha$.

Then the first player can force the empty set from $C$ at budget
$(\alpha\oplus\beta)+1$, using the
[natural sum](alpha-incidence-game-cost.md).

## Proof

*Parallel play.* Strategies for finitely many conditions preserved
by shrinking the final set can run simultaneously at the same budget.
For unfinished strategies take the maximum of the proposed smaller
budgets and add the finite bounds. Give each strategy the same $N$
and take the union of its responses. Each strategy can continue
its own play with its own smaller budget. The current set is
contained in every one of the sets it tracks. In particular,
strategies eliminating two parts of the current set can eliminate
their union at the same cost.

Induct on $\alpha\oplus\beta$. If $C$ is empty the claim holds.
Otherwise fix $z\in C$ and discard from $I$ the finitely many $j$
with $z\in T_j$. This is possible by the rank condition. For $J$
inside the remaining set, immediate success is impossible.

*Fixing the first move.* For each pair $(\gamma,m)$ with
$\gamma<\alpha$ and $m<\omega$, the sets $J$ for which this pair
can begin a winning strategy form an upward closed family.
There are only countably many pairs. Apply the
[diagonal lemma](alpha-incidence-diagonal.md) to fix a pair
on all infinite subsets of a smaller infinite set, with a fixed
finite set of extra indices added to each subset.

In the game for emptiness announce the smaller budget
$\alpha\oplus\beta$ and the bound $m$. Once $N$ is known, apply
the same diagonal lemma to the countably many possible responses
$F$. This fixes one legal response over a further infinite set
$M$, with another finite set of extra indices. Let $E$ be the
union of both finite sets. After playing $F$, the current set $A$
has the following property. For every infinite $J\subseteq M$
the first player can force inclusion in $U(E\cup J)$ from $A$
at budget $\gamma$.

*Off the exceptional cover.* Starting on $A\setminus U(E)$ these
same strategies force inclusion in $U(J)$. By induction this part
can be eliminated with budget $(\gamma\oplus\beta)+1$, which is
at most $\alpha\oplus\beta$.

*On the exceptional cover.* Put $B=A\cap U(E)$. If it is nonempty,
take the largest rank among occurrences in $T_j$ of points of $B$
with $j\in E$. It exists because each row uses finitely many
values. Write it as $\omega\cdot b+r$ with $b<\beta$ and
$r<\omega$. Restrict $I$ to a tail above all of $E$. At every
remaining occurrence of a point of $B$ the rank is strictly below
$\omega\cdot b+r$.

Trim the rows to occurrences in $B$ of rank below $\omega\cdot b$.
For each infinite $J$ in the tail, inclusion in the corresponding
trimmed union can still be forced from $B$ at budget $\alpha$.
Partition $J$ into $r+1$ infinite sets and use the original
strategies on them in parallel. Each surviving point is in at
least $r+1$ distinct rows indexed by $J$. At most $r$ of those
occurrences could have been removed, since their ranks are
distinct. Thus induction eliminates $B$ at budget
$(\alpha\oplus b)+1\le\alpha\oplus\beta$.

The two eliminations can now run in parallel within the remaining
budget. $\blacksquare$
