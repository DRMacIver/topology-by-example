---
name: Compact witnesses to adherence under PFA
kind: general
concerns: {properties: [countable-fan-tightness, k-lindelof, pseudoradial, k1-space]}
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.compact_witness
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Let $X$ be [$k$-Lindelöf](../properties/k-lindelof.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
Suppose that every subset meeting each compact set finitely is locally
finite. If $p\in\overline A$, there is a compact set $K$ with
$p\in\overline{A\cap K}$.

## Proof

Suppose no such $K$ exists. Choose a countable $B\subseteq A$ with
$p\in\overline B$, by [countable tightness](countable-fan-tightness-implies-countable-tightness.md).
Take an ultrafilter $q$ containing $B$ and converging to $p$.
For $E\in q$ take $E\cap B$ as its sample in the
[two ultrafilter tests](bisequential-compact-tests.md).

**The compact set test.** Suppose some countable family of samples
has no compact set meeting all of them. Enumerate the family and take
successive finite intersections $S_n$. Each belongs to $q$, so
$p\in\overline{S_n}$. Select finite $D_n\subseteq S_n$ with
$p\in\overline{\bigcup_n D_n}$. Each compact set misses some $S_n$
and hence all subsequent ones. Thus $D=\bigcup_n D_n$ meets each
compact set finitely and so is locally finite.

A neighbourhood of $p$ meets $D$ in a finite set $F$. Then
$p\in\overline F$, contradicting the assumption with $K=F$.
This proves the first test.

**The open cover test.** For a countable family in $q$ closed under
finite intersections, again form the successive intersections $S_n$
of its samples and make finite selections $D_n$ as above. Now the
union of the selections lies in no compact set by assumption.

Consider the open sets $U$ missing a point of $D_n$ for arbitrarily
large $n$. They form a $k$-cover. Otherwise some compact $C$ has every
open superset containing all sufficiently late $D_n$. This makes
$C\cup\bigcup_n D_n$ compact, since finitely many members of an open
cover suffice for $C$ and then only finitely many points remain.

Take a countable $k$-subcover. Each of its members misses a point in
every sample, as required for the second test. The two tests are
incompatible under PFA. $\blacksquare$
