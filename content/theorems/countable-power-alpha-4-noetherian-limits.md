---
name: 'Finitely many sequences reach the closure of a countable set in a Noetherian space whose countable power has $\alpha_4$'
kind: general
concerns:
  properties: [alpha-4, noetherian, frechet-urysohn]
  operators: [countable-power]
status: lean
lean: TopologyByExample.Alpha.Joint.finite_sequences
---
## Statement

Let $X$ be [Noetherian](../properties/noetherian.md) and suppose
its [countable power](../operators/countable-power.md) has
[$\alpha_4$](../properties/alpha-4.md).
For each countable $S\subseteq X$ there is a finite family of
sequences in $S$ such that every point of $\overline S$ is a
limit of at least one sequence in the family.

## Proof

**Thinning.** Every infinite subset $W$ of $X$ has an infinite
subset $T$ converging to every point of $\overline T$. Indeed, take
a minimal closed $F$ meeting $W$ infinitely, using Noetherianity.
Put $T=W\cap F$. Every open set meeting $F$ misses only finitely
many points of $T$, by minimality.

**Maximal sets of limits.** Call $A\subseteq S$ attainable if a
single infinite $T\subseteq S$ converges to each point of $A$.
Every attainable set extends to a maximal one. Indeed, for a nonempty
chain of attainable sets, every finite subset of its union is
contained in a member of the chain. The union is countable, so the
[simultaneous limit theorem](countable-power-alpha-4-simultaneous-limits.md)
makes it attainable. Apply Zorn's lemma.

Let $M$ be maximal, and choose a witnessing set $T$. Thin $T$ as
above. The resulting set $V$ still converges to all points of $M$,
so $M\subseteq S\cap\overline V$. But $V$ also converges to every
point of $\overline V$, hence
$$
 S\cap\overline V=M.
$$
In particular, $M$ is closed in $S$, and *every* witnessing set
has an infinite subset contained in $M$.

**Counting the maximal sets.** Each maximal $M$ has a finite subset
$K$ contained in no other maximal set. Otherwise, for every finite
$K\subseteq M$, take a different maximal set $N$ containing $K$.
A witness for $N$ converges to some point of $N\setminus M$ and
hence meets $M$ finitely, since $M$ is closed in $S$. Removing
these finitely many points gives an infinite subset of $S\setminus M$
converging to all points of $K$. The simultaneous limit theorem,
now applied within $S\setminus M$ as the source of the witnesses,
gives a witness for $M$ disjoint from $M$. This contradicts the
preceding paragraph.

There are only countably many finite subsets of $S$, so there
are only countably many maximal sets.

**A finite cover.** Every infinite subset of $S$ has infinite
intersection with a maximal set. Indeed the thinning step gives
an infinite subset converging to each of its own points, and this
attainable set extends to a maximal one. Consequently finitely many
maximal sets cover $S$ apart from finitely many points. Otherwise
list the maximal sets, repeating them if necessary, and at step $n$
choose a fresh point outside the first $n$ sets. The selected points
would meet every maximal set finitely.

For each maximal $M$ in this finite cover take $V$ as above and
enumerate it without repetitions. Its enumeration converges to
every point of $\overline V$, hence to every point of $\overline M$.
Add the constant sequences at the remaining finitely many points.
Each constant sequence converges throughout the closure of its
singleton. Closure preserves finite unions, so these sequences
suffice. $\blacksquare$
