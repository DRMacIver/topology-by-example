---
name: Compact neighbourhoods from the Menger game and second category
kind: implication
hypotheses: [paracompact, strategically-menger, second-category]
conclusion: ~nowhere-locally-compact
status: lean
lean: TopologyByExample.SatE.not_nowhereLocallyCompact_of_paracompact_strategicallyMenger
---
## Statement

A [paracompact](../properties/paracompact.md)
[strategically Menger](../properties/strategically-menger.md) space of
[second category](../properties/second-category.md) has a point with a
compact neighbourhood, so it cannot be
[nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

Fix a winning strategy for the second player. For a finite history $h$
of covers let $R(h,\mathcal U)$ be the union of the sets selected in
response to the next open cover $\mathcal U$. The
[locally finite refinement argument](strategically-menger-paracompact-hereditarily-lindelof-implies-sigma-compact.md)
shows that
$$K_h=\bigcap_{\mathcal U}\overline{R(h,\mathcal U)}$$
is compact. Suppose every compact set has empty interior. Then every
nonempty open set contains a nonempty open subset missed by some next
response, since it meets the complement of $K_h$.

Start with $X$ labelled by the empty history. Inside each open set at
the current level, labelled $h$, choose a maximal disjoint family of
nonempty open subsets each missed by some response $R(h,\mathcal U)$.
Label each of these subsets by $h$ extended by its chosen $\mathcal U$.
Their union is dense in the parent, since any nonempty open set left
over would admit another such subset.

Each level now consists of disjoint open sets with dense union. By
second category some point belongs to all these unions. The unique
sets containing it at successive levels are nested, so their labels
give a single play. Every response misses the point, contradicting the
winning strategy. $\blacksquare$
