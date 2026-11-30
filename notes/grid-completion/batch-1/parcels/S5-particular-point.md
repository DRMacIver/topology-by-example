# Parcel S5: the particular point topologies

Brief for one agent. Size: **small–medium** (a family of 3 members, about 6 family values, all short
because the space is an open extension). Depends on: the property phase being integrated; parcel T1
(`alexandrov`) for one fact. Starts at once.

Read: `CLAUDE.md`; `content/README.md` ("Families", "Adding a family or a member"); `content/STYLE.md`;
`content/families/discrete-spaces/` (its binder style `[DiscreteTopology X]`);
`lean/TopologyByExample/Operators/OpenExtension.lean` (the open extension: X plus a point p whose nonempty
open sets are U ∪ {p}); research §3.2, §1.2–§1.3, §4.

## The family `particular-point-topologies` (new)

The particular point topology on a set with a chosen point p: the open sets are ∅ and the sets containing p.
It is the open extension of a discrete space, so take

- Lean: binders `(X : Type u) [TopologicalSpace X] [DiscreteTopology X]`, space
  `TopologyByExample.OpenExtension X` (X is the set of ordinary points; say so in the definition, which
  may present the space as "a set with a chosen point p").
- Scaffold: `uv run tools/new_space.py particular-point-topologies --new-family --name "Particular point topologies" --parameters "a set $X$ of ordinary points"`.
- Conditions: `nontrivial` (`Nontrivial X`: the space has at least three points); `finite` (property
  `finite`); `countable` (`countable`); `infinite` (`~finite`); `uncountable` (`~countable`, implies
  `infinite`).
- Members:

| id | hypothesis | witness | example | π-Base / book |
|---|---|---|---|---|
| `particular-point-finite` | finite, nontrivial | `Bool` | a three-point set | S7, #8 |
| `particular-point-countable` | countable, infinite | `ℕ` | ℕ with a particular point | S8, #9 |
| `particular-point-uncountable` | uncountable | `WithDiscreteTopology ℝ` | ℝ with a particular point | S9, #10 |

  (`uv run tools/new_space.py <id> --family particular-point-topologies --hypothesis … --witness X=… --example "…" --pibase … --book …`.)
  The two-point instance is the Sierpiński space: it has its own page and is not a member; say so in the
  description, with a link.
- Family values (research §3.2), each a Lean theorem over all discrete X satisfying `when`, proved from the
  open-extension lemmas: hyperconnected (all; `OpenExtension` is preirreducible); scattered (all; open
  extension scattered iff X is, and discrete spaces are scattered); *Alexandrov* (all; T1's secondary
  property: an intersection of sets containing p contains p); ¬ultraconnected (`nontrivial`: two ordinary
  points have the disjoint closed closures {a}, {b}); ¬limit point compact (`infinite`: p is isolated and
  {x, p} meets the ordinary points in x alone, so the ordinary points have no accumulation point); ¬Lindelöf
  (`uncountable`: open-extension Lindelöf iff X is); and the conditions restated (finite, countable,
  ¬countable). Check with `remaining <member>` that each row is then complete.
- Results: p is dense and every proper closed set is a discrete subspace; compact iff X is finite (from the
  values; a result only if worth a page section).

Lean: `lean/TopologyByExample/Wip/ParticularPoint.lean` (the scaffold's family stub).

## Done when

`--check` reports no unsettled cell for each member; Wip file clean; hand back. Commit your files to `main`
as checkpoints, with the session's trailer.
