---
name: 'Scattered $k$-Rothberger spaces are $\omega$-Rothberger'
kind: implication
hypotheses: [scattered, k-rothberger]
conclusion: omega-rothberger
status: lean
lean: TopologyByExample.CoverGames.omegaRothberger_of_scattered_kRothberger
---
## Statement

Every [scattered](../properties/scattered.md)
[$k$-Rothberger](../properties/k-rothberger.md) space is
[$\omega$-Rothberger](../properties/omega-rothberger.md).

## Proof

Each compact subspace is scattered. It is also Lindelöf and countably
metacompact, since every open cover has a finite subcover. Thus the
second player has a
[winning Rothberger strategy](countably-metacompact-lindelof-scattered-implies-strategically-rothberger.md)
on this subspace. Playing it against any prescribed sequence of covers
shows the subspace is
[Rothberger](strategically-rothberger-implies-rothberger.md).

Now the [whole space is Rothberger](rothberger-on-compact-subspaces.md).
Together with the $k$-Rothberger property this gives the
[$\omega$-Rothberger property](rothberger-k-rothberger-implies-omega-rothberger.md).
$\blacksquare$
