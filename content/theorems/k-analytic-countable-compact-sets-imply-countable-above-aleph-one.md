---
name: K-analytic spaces with only countable compact subsets are countable when $\mathfrak b>\aleph_1$
kind: implication
hypotheses: [k-analytic, compact-sets-countable]
conclusion: countable
axioms: ['~bounding-number-aleph-one']
status: lean
lean: TopologyByExample.CompactlyAnalytic.countable_of_compactSetsCountable
references:
- source: banakh-bokalo-tkachuk-2020-scattered-compact-sets
  locator: Theorem 4
  note: 'the implication from (1) to (3)'
---
## Statement

Assume [$\mathfrak b>\aleph_1$](../axioms/bounding-number-aleph-one.md).
Every [K-analytic](../properties/k-analytic.md) space with
[only countable compact subsets](../properties/compact-sets-countable.md)
is [countable](../properties/countable.md).

## Proof

Let $(K_f)_{f\in\mathbb N^{\mathbb N}}$ be an upper semicontinuous cover
of $X$ by compact sets. Fix $g\in\mathbb N^{\mathbb N}$. For each
$m\in\mathbb N$, the box
$$
B_m=\prod_{n\in\mathbb N}\{0,\ldots,\max(m,g(n))\}
$$
is [compact](tychonoff.md), so [the union of the $K_f$ over this box](k-analytic-compact-unions.md)
is compact and hence countable. Every $f$ eventually dominated by $g$
lies in some $B_m$, since we may take $m$ larger than all the exceptional
values of $f$. Thus all the $K_f$ with $f\leq^*g$ together cover only
countably many points.

If $X$ were uncountable, choose $\aleph_1$ distinct points of $X$ and
for each point choose an index $f$ whose $K_f$ contains it. There are
fewer than $\mathfrak b$ chosen indices, so they have a common eventual
bound. This contradicts the preceding paragraph. $\blacksquare$
