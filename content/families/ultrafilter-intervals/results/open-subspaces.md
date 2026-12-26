---
name: Nonclosed compact intervals in every open subspace
order: 9
status: lean
lean: TopologyByExample.UltrafilterIntervals.not_kc_open
---
## Statement

Every nonempty open subspace of $Y$ contains a compact subset that is
not closed in the subspace.

## Proof

By [density of the ordinary line](neighbourhoods.md), such a subspace
contains an ordinary $x$ and hence some $O(x;c,d)$. Choose $x<a<b<d$.
Then $K(a,b)$ is a [compact](segments.md) subset of the subspace.
The ordinary $a$ also belongs to the subspace. It lies outside
$K(a,b)$ and in the closure of its ordinary interval $(a,b)$. $\blacksquare$
