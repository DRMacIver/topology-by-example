---
name: Compact neighbourhoods from fan tightness and the $k$-Menger property under PFA
kind: general
concerns:
  properties: [k1-space, pseudoradial, k-menger, countable-fan-tightness, weakly-locally-compact]
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.compact_neighbourhoods
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Suppose a
[$k$-Menger](../properties/k-menger.md) space $X$ has
[countable fan tightness](../properties/countable-fan-tightness.md).
If $X$ is a [$k_1$-space](../properties/k1-space.md) or is
[pseudoradial](../properties/pseudoradial.md), every point has a
[compact neighbourhood](../properties/weakly-locally-compact.md).

## Proof

Suppose $p\in X$ has no compact neighbourhood. Then the neighbourhoods
of $p$ and the complements of compact sets have the finite intersection
property, since a finite union of compact sets is compact. Extend this
family to an ultrafilter $q$.

Each $A\in q$ admits a countable subset $S_A$ with $p\in\overline{S_A}$
which lies in no compact subset of $X$. Indeed, $p\in\overline A$, so
[countable tightness](countable-fan-tightness-implies-countable-tightness.md)
gives the first condition. To arrange the second, enlarge the subset as
follows. The open sets missing at least one point of $A$ form a $k$-cover.
Otherwise some compact set would have $A$ in its saturation, the intersection
of its open supersets. This saturation is compact, since a finite union
of open sets covering the compact set covers its saturation as well.
Now use [$k$-Lindelöfness](k-menger-implies-k-lindelof.md) to take a
countable $k$-subcover and add to $S_A$ one point of $A$ missed by each member.

Let $\mathcal F\subseteq q$ be countable and set
$M=\bigcup_{A\in\mathcal F} S_A$. By the
[countable case](bisequential-local-countable.md), some neighbourhood $V$
of $p$ has $M\cap V$ contained in a compact set $K$. Thus $K$ meets
$S_A$ for every $A\in\mathcal F$.

For the other [ultrafilter test](bisequential-compact-tests.md),
suppose $\mathcal F$ is closed under finite intersections, including $X$
as the empty intersection. Enumerate its members with repetitions if
necessary, and let $E_n$ be the intersection through term $n$. Apply
the $k$-Menger property to the covers by open sets missing a point
of $S_{E_n}$. For each of the finitely many selected sets at step $n$,
put a missed point in a finite set $D_n\subseteq S_{E_n}$. No compact
set contains $\bigcup_n D_n$, since the selected sets form a $k$-cover.

Each compact set $C$ therefore has an open neighbourhood missing a point
of $D_n$ for infinitely many $n$. Otherwise $C\cup\bigcup_n D_n$ would
be compact. In any open cover a finite subfamily covering $C$ would
also cover all but finitely many blocks, leaving only finitely many
points. These neighbourhoods give a $k$-cover, so take a countable
$k$-subcover. Each of its members misses a point of $A\cap M$ for
each $A\in\mathcal F$, since eventually $D_n\subseteq A\cap M$.
The two tests together contradict the
[ultrafilter obstruction](bisequential-compact-tests.md). $\blacksquare$
