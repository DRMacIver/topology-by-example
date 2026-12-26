---
name: Two-sided gap space capturing every infinite set
aliases: [countably compact two-sided gap space]
family: two-sided-gaps
requires: [tower-number-aleph-one]
hypothesis: [captures]
order: 3
witness:
  G: '(TopologyByExample.TwoSidedGap.exists_captures_iff.mpr required_pos_tower_2d_number_2d_aleph_2d_one).choose'
witness_proofs:
  captures: '(TopologyByExample.TwoSidedGap.exists_captures_iff.mpr required_pos_tower_2d_number_2d_aleph_2d_one).choose_spec'
example: 'a capturing gap supplied by the existence theorem using the partition with empty initial layers'
example_name: the capturing gap space obtained from a tower
construction: base
lean:
  module: TopologyByExample.Spaces.TwoSidedGapExamples
references:
  - source: nyikos-vaughan-1983
    locator: 'whole paper'
    note: 'spaces built from gaps, and a separable, first countable, countably compact nonnormal example when $\mathfrak t=\aleph_1$'
forms:
  subject: a two-sided gap space capturing every infinite set
---
## Definition

Assume [the tower number is $\aleph_1$](../../axioms/tower-number-aleph-one.md).
Take a [two-sided gap space](../../families/two-sided-gaps/index.md) in
which every infinite subset of $\mathbb N$ meets some
$C_s(\alpha)\setminus C_s(0)$ in infinitely many points. The
[existence proof](../../families/two-sided-gaps/results/existence.md)
gives such a gap by partitioning shifted tower complements.

## Description

This [separable](../../families/two-sided-gaps/values/separable.md),
[first countable](../../families/two-sided-gaps/values/first-countable.md)
space is [countably compact](../../families/two-sided-gaps/values/countably-compact.md)
and [nonnormal](../../families/two-sided-gaps/values/not-normal.md).
It is [zero-dimensional](../../families/two-sided-gaps/values/zero-dimensional.md)
and [$T_1$](../../families/two-sided-gaps/values/t1.md), hence
[completely regular](../../theorems/zero-dimensional-implies-completely-regular.md).
Every Hausdorff compactification adds
[exactly one point](../../families/two-sided-gaps/results/remainders.md),
in particular the [Stone–Čech compactification](../../families/two-sided-gaps/results/stone-cech.md).
