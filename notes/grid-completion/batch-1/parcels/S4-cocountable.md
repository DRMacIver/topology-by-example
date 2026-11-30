# Parcel S4: the cocountable topologies, the double pointed cocountable space, the odd–even topology

Brief for one agent. Size: **medium** (a new type, a one-member family with 7 values, 2 constructed rows).
Depends on: the property phase being integrated; parcel T1 (`anticompact`, and T305 for total path
disconnectedness) and parcel T2 (products with an indiscrete factor) for the records, not for the Lean of
the family; parcel R for checking `double-pointed-cocountable` before the member is promoted. Starts at once.

Read: `CLAUDE.md`; `content/README.md` ("Families", "Adding a family or a member", "Values", "Results");
`content/STYLE.md`; `content/families/cofinite-topology/` (the model for this family) and
`lean/TopologyByExample/Theorems/CofiniteTopology.lean`; research §3.4, §1.2–§1.3, §4.

## The family `cocountable-topology` (new)

- Lean: define `TopologyByExample.CocountableTopology X` (a type synonym of `X` with the topology whose open
  sets are ∅ and the sets with countable complement), after Mathlib's `CofiniteTopology`, with its basic API
  (`isOpen_iff`, `isClosed_iff`: closed sets are the countable sets and X; the equivalence `of`). You own this
  definition. File: `lean/TopologyByExample/Wip/CocountableTopology.lean` (destined for `Theorems/`, like
  the cofinite file).
- Scaffold: `uv run tools/new_space.py cocountable-topology --new-family --name "Cocountable topologies" --parameters "a set $X$"`.
  Record: binders `(X : Type u)`, space `TopologyByExample.CocountableTopology X`; condition
  `{id: uncountable, statement: "$X$ is uncountable", lean: Uncountable X, property: "~countable"}`. The
  description says why countable X gives nothing new (the topology is then discrete).
- Member: `uv run tools/new_space.py cocountable-reals --family cocountable-topology --hypothesis uncountable --witness X=ℝ --example "the real line $\\mathbb{R}$" --pibase S000017 --book 20`.
  Name it "Cocountable topology on an uncountable set".
- Family values, `when: [uncountable]` unless marked (each a Lean theorem quantified over X, research §3.4):
  T₁ (all X); hyperconnected; Lindelöf; second category (a nowhere dense set is countable, and X is not a
  countable union of countable sets); ¬separable (countable sets are closed); *sequentially discrete* (a
  sequence with infinitely many distinct terms has a closed infinite set of terms missing the limit; the
  secondary property exists); *anticompact* (T1's secondary property; an infinite set contains a countably
  infinite closed discrete set). With T1's theorems these give total path disconnectedness, ¬σ-compact and
  ¬first countable; check with `remaining cocountable-reals` that nothing else is needed.
- Results: a sequence converges iff it is eventually constant; compact sets are finite; Lindelöf but not
  separable (the row says it; a result only if it says more).

## The constructed rows

| id | construction | π-Base / book | note |
|---|---|---|---|
| `double-pointed-cocountable` | `product(cocountable-reals, indiscrete-pair)` | S18, #21 | the book defines it as this product, for any uncountable set; the row holds for every uncountable X |
| `odd-even` | `product(discrete-naturals, indiscrete-pair)` | S5, #6 | result: homeomorphic to the book's odd–even topology on ℕ (base {2k − 1, 2k}; easy) |

With parcel T2's transfers both rows are fully derived (research §1.2: nothing asserted). If T2 has not
landed when you finish, do **not** prove its transfers yourself; leave the cells to the integrator and list
them (odd–even: limit point compact, extremally disconnected; double pointed: limit point compact,
¬countably paracompact, Lindelöf, second category, ¬separable).

## Done when

`uv run tools/new_space.py <id> --check` reports no unsettled cell for the member and (after T2 and R, or
promotion) the two products; the Wip files build clean; hand back family values / results → declarations.
Commit your files (staging, Wip) to `main` as checkpoints, with the session's trailer.
