# Powers of the directional interval

The introduction to Rodrigo Hernández-Gutiérrez,
[*Countable dense homogeneity and the double arrow space*](https://arxiv.org/abs/1809.06816v1),
recalls the split interval and its projection. In
[the directional interval](../../content/families/directional-interval-powers/index.md)
the one-sided labels still give an embedded copy of this ordered
space. A third label at each interior level gives a dense copy of
the usual compact interval. Each copy determines a different part
of the topology.

## Paths and arcs

An open interval with inward labels at its ends and finitely many
one-sided labels removed in its interior gives a compact open
neighbourhood. The ordinary labels let a path cross each interior
level. Joining prescribed labels requires approaching each on a
permitted side. A single coordinate can force a path to revisit a
label, but in a product the two level projections allow a polygonal
detour. Even when the two endpoints have the same projected levels,
the labels distinguish the two ends of that detour. A closed-set
separation argument is necessary here because the target is not
Hausdorff.

The resulting arcs in products apply in particular to the
[continuum power](../../content/spaces/directional-interval-continuum/index.md).
Its countably supported points are dense and sequentially closed
but do not fill the space. This gives another witness to TBE-OP-11465,
already addressed by the cofinite cube in #1838.

## Convergence

For fewer than $\mathfrak s$ factors, the tests of level membership
in rational intervals and of equality with individual sequence terms
admit a common infinite almost homogeneous set of indices. This gives
a convergent subsequence in every coordinate at once. Conversely, the
two endpoints in each factor suffice to encode a splitting family.
In particular, sequential compactness of the power on $\aleph_1$
coordinates depends on whether $\mathfrak s>\aleph_1$.

This note was written by Codex (OpenAI’s AI model) working under the
direction of David R. MacIver.
