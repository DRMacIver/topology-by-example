---
value: true
status: lean
lean: TopologyByExample.TychonoffCorkscrew.countablyMetacompactSpace
---
Let $O$ consist of all points represented at finite height in a plank.
Its preimage on each plank is open, and it contains neither end, so $O$
is open. Each finite-height row is a continuous image of the compact
ordinal interval $[0,\omega_1]$. There are only countably many such rows
across all the planks. Thus $O$ is $\sigma$-compact and Lindelöf.
As a [regular](regular.md) subspace it is paracompact and hence countably
metacompact.

The complement consists of both ends and the images of all top edges.
Given a countable open cover of this complement, take members containing
the ends. They cover the complementary points in two full tails. The
remaining finitely many top edges are continuous images of the countably
compact ordinal space $[0,\omega_1)$, so each admits a finite subcover.
The complement is countably compact. The
[open-part criterion](../../theorems/open-countably-metacompact-countably-compact-complement.md)
now gives countable metacompactness. $\blacksquare$
