# One test for collapse of the third Borel class

Call a countable union of Gδ sets a Σ⁰₃ set. On a subspace S of
X, consider the assertion that the complement of each Σ⁰₃ set has
the same trace on S as some Σ⁰₃ set. This is equivalent to every
Borel set in S being Σ⁰₃ in S.

Indeed, each relative open set is the intersection of S with an
ambient open set. This representation extends to countable intersections
and countable unions. Under the complement hypothesis the traces
therefore form a σ-algebra containing the open sets. Conversely, apply
the rank bound in S to the relative complement, then extend the open
sets in its representation to X.

## The test

Write Σ⁰₃ for countable unions of Gδ sets. Use a binary sequence to
encode a list of lists of open sets, recording for each basic open set
whether it is included. The set of pairs (code, point) for which some
row contains the point in all its open sets is Σ⁰₃. Every Σ⁰₃ set
occurs as a section. Take the complement and combine code and point
into one sequence. This gives a single Π⁰₃ test set.

Every complement of a Σ⁰₃ set reduces continuously to the test set by
fixing the code. To approximate this complement on S, take an
approximation on the image of S and pull it back. Conversely any
principle covering all Π⁰₃ sets covers this one. On the whole Cantor
space the collapse fails by the diagonal argument. Otherwise the set
of codes not belonging to their own section would be a section and
would disagree with itself at its own code. In particular collapse on
every subspace of size at most ℵ₁ requires 𝔠 > ℵ₁.

[Universal](../../lean/TopologyByExample/Theorems/BorelTraces/Universal.lean)
gives the section theorem for every second-countable space.
[Test](../../lean/TopologyByExample/Theorems/BorelTraces/Test.lean)
specializes it to Cantor space. For any cardinal κ, representing the
test set on each S of cardinality at most κ is equivalent to collapse
on all those subspaces. Every continuous image used here has
cardinality at most κ. The diagonal argument gives κ < 𝔠.

This is the reduction used in the last part of A. W. Miller,
[On relatively analytic and Borel subsets](https://arxiv.org/abs/math/0305036),
Theorem 8.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
