---
name: Regular δ-spaces are ω-Rothberger
kind: implication
hypotheses: [delta-space, regular]
conclusion: omega-rothberger
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.omegaRothberger
lean_proof: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.omegaRothberger h1 h2
---
## Statement

Every [regular](../properties/regular.md) space with the
[Gerlits–Nagy δ property](../properties/delta-space.md) is
[ω-Rothberger](../properties/omega-rothberger.md).

## Proof

Each finite power retains the [δ property](delta-finite-powers.md) and
is [Lindelöf](omega-lindelof-finite-powers.md) since the original space
is [ω-Lindelöf](gerlits-nagy-delta-omega-lindelof.md). It is regular, so
it is [paracompact](regular-lindelof-implies-paracompact.md), hence
[metacompact](paracompact-implies-metacompact.md). Thus each finite
power is [Rothberger](delta-space-metacompact-implies-rothberger.md).

Partition a sequence of $\omega$-covers into disjoint infinite
subsequences, one for each positive integer $k$. In the subsequence for $k$,
replace each member $U$ by $U^k$. The resulting families cover $X^k$, since
each tuple involves only finitely many points. Use Rothberger selection in
$X^k$ and retain the original labels $U$. For each $k$ the choices in the
corresponding subsequence catch every $k$-element subset of $X$.
Together they give an $\omega$-cover. $\blacksquare$
