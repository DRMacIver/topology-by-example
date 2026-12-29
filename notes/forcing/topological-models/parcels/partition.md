# Closed partitions of Cantor space

Pa is stated for paths into spaces with the cofinite topology. In the
ordinary universe this is equivalent to a partition of the interval
into $\aleph_1$ nonempty closed sets. The exact forcing field instead
uses codes for a partition of Cantor space.

**Coding.** Show that `ClosedPartitionIn (Set.univ : Set ZFSet.{0})`
is equivalent to

```lean
∃ S : Set (Set (ℕ → Bool)), #S = ℵ₁ ∧
  (∀ s ∈ S, IsClosed s ∧ s.Nonempty) ∧ S.PairwiseDisjoint id ∧ ⋃₀ S = Set.univ
```

Read a tree as its set of branches. The nonempty pairwise disjoint
bodies determine their codes within the given family, so passing to the
bodies preserves the size of the partition. Conversely each closed set
is the body of its tree of finite prefixes. Start with `CantorTree` and
the cardinality lemmas in `Principles/Meagre`. Check both directions
in Lean under `Wip/PartitionCode`.

**Topology (coordinator).** A continuous surjection from Cantor space
pulls a partition of the interval back. In the converse direction first
restrict to the points every neighbourhood of which meets uncountably many
pieces. Remove countably many pieces with dense union. A closed copy of
Baire space in the remainder inherits a partition by compact sets. This
is the argument already used to bound the dominating number. For a binary
sequence that is not eventually constant, record for each index the first
later index with a different bit. This relation has a closed graph and a
unique value. Inverse images of compact sets are closed in Cantor space.
Adjoin the countably many singleton exceptions and use binary expansion.

These statements are targets until the kernel checks the proofs.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
