---
name: Bernstein and Luzin sets
aliases: [Bernstein set, Luzin set, Lusin set, Sierpiński set]
topics: [set-theory-and-cardinals, metric-and-polish]
summary: 'Pathological subsets of $\mathbb{R}$ constructed by transfinite recursion: Bernstein sets (meeting every perfect set and its complement) and Luzin sets (intersecting every nowhere dense set countably).'
---
## Bernstein sets

A subset $B \subseteq \mathbb{R}$ (or of any uncountable [Polish](../properties/polish.md) space $X$) is a **Bernstein set** if both $B$ and $X \setminus B$ intersect every uncountable closed (equivalently, every nonempty [perfect](cantor-bendixson-derivative.md)) subset of $X$.

Because an uncountable Polish space has $\mathfrak{c}$ closed subsets, each of cardinality $\mathfrak{c}$, a transfinite recursion of length $\mathfrak{c}$ constructs Bernstein sets in ZFC. Every compact subset of a Bernstein set is countable, and a Bernstein set is neither Lebesgue measurable nor has the [Baire property](meagre-and-nowhere-dense.md). Bernstein sets appear in constructions such as the [Bernstein connected set](../spaces/bernstein-connected-set/index.md) and the [Hofmann–Lawson core-compact non-locally-compact space](../spaces/hofmann-lawson-space/index.md).

## Luzin and Sierpiński sets

- A **Luzin set** (or **Lusin set**) is an uncountable subset $L \subseteq \mathbb{R}$ whose intersection with every [nowhere dense](meagre-and-nowhere-dense.md) (equivalently, every meagre) subset of $\mathbb{R}$ is countable. Every Luzin set is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md) and satisfies the [Rothberger](../properties/rothberger.md) property.
- Dually, a **Sierpiński set** is an uncountable subset $S \subseteq \mathbb{R}$ whose intersection with every Lebesgue measure-zero subset of $\mathbb{R}$ is countable.

Unlike Bernstein sets, the existence of Luzin sets is independent of ZFC: they exist under the [continuum hypothesis](../axioms/ch.md) (see [special Luzin set](../spaces/special-luzin-set/index.md)), whereas [Martin's axiom](../axioms/martins-axiom-aleph-one.md) ($\mathsf{MA}(\aleph_1)$) implies that no Luzin set exists.
