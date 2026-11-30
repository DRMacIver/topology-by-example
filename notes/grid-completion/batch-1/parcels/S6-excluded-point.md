# Parcel S6: the closed extension (as a Lean type) and the excluded point topologies

Brief for one agent. Size: **medium** (a new type with its API, a family of 2 members, about 5 family
values). Depends on: the property phase being integrated; parcel T1 (`alexandrov`, `almost-discrete`).
Starts at once.

Read: `CLAUDE.md`; `content/README.md` ("Families", "Adding a family or a member"); `content/STYLE.md`;
`lean/TopologyByExample/Operators/OpenExtension.lean` (the model); research §3.3, §1.2–§1.3, §4. The book's
closed extension topology is Example 12 (definition only; read it in `work/refs/steen-seebach-2e-text/`
for the conventions, never copy its words).

## The closed extension (you own the type)

`TopologyByExample.ClosedExtension X`: X with one new point p; the open sets are the open sets of X and the
whole space. Mirror `OpenExtension`'s implementation and API: X embeds as an open dense subspace (when
X is nonempty), the new point lies in every nonempty closed set, and the only neighbourhood of p is the
whole space. File
`lean/TopologyByExample/Wip/ClosedExtension.lean`, destined for `Operators/` (batch 2 makes it an operator
with transfer theorems for the prime ideal topology; you do not write those, nor an operator record).

## The family `excluded-point-topologies` (new)

- Lean: binders `(X : Type u) [TopologicalSpace X] [DiscreteTopology X]`, space
  `TopologyByExample.ClosedExtension X`. Open sets: the sets not containing p, and the whole space.
- Scaffold: `uv run tools/new_space.py excluded-point-topologies --new-family --name "Excluded point topologies" --parameters "a set $X$ of ordinary points"`.
- Conditions: `nontrivial` (the space has at least three points, as the book requires); `countable`;
  `uncountable` (`~countable`).
- Members:

| id | hypothesis | witness | example | π-Base / book |
|---|---|---|---|---|
| `excluded-point-countable` | countable, nontrivial | `Bool` | a three-point set | S11, S12; #13, #14 (the finite and the countably infinite cases have the same row) |
| `excluded-point-uncountable` | uncountable | `WithDiscreteTopology ℝ` | ℝ with an excluded point | S13, #15 |

  Name the first "Excluded point topology on a countable set" (its example is the three-point space; the
  countably infinite one is covered too). The two-point instance is the Sierpiński space (own page; not a
  member; link it).
- Family values (all X unless marked): compact (the only open set containing p is the whole space);
  ultraconnected (p is in every nonempty closed set); semiregular (an open set U not containing p has
  closure U ∪ {p} with interior U, so it is regular open, and these with the whole space form a base);
  *almost discrete* and *Alexandrov* (T1's secondary properties); countable / ¬countable restated;
  ¬subsingleton from `nontrivial`. Check with `remaining <member>` that each row is complete (the rest is
  derived: scattered, completely normal, T₀ but not T₁, second category, ¬ccc when uncountable, …).
- Results: the closed sets are ∅ and the sets containing p; p lies in the closure of every nonempty set.

## Done when

`--check` reports no unsettled cell for each member; Wip files clean; hand back. Commit your files to `main`
as checkpoints, with the session's trailer.
