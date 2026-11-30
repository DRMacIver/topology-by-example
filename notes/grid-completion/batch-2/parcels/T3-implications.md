# Parcel T3: implications the batch's rows need

Brief for one agent. Size: **medium** (five implications, two of them medium, two optional easy ones).
Depends on: nothing. **Starts at once.**

Read: `CLAUDE.md`; `content/README.md` ("Theorems", "Factoring", "Lean"); `content/STYLE.md`; existing
implication records citing π-Base (e.g. `content/theorems/countable-first-countable-implies-second-countable.md`)
and the secondary properties involved (`linearly-orderable`, `countable`, `almost-discrete`, `alexandrov`,
`hereditarily-connected`); research §2 (items 5–10).

## The implications (one owner: you), in order of value to this batch

| id (proposed) | statement | π-Base | batch-2 cells | notes |
|---|---|---|---|---|
| `linearly-orderable-path-connected-implies-locally-path-connected` | linearly orderable ∧ path connected ⇒ locally path connected | T523 | 3 (long ray, open long ray, long line) | **medium**; π-Base cites Math.SE question 4965472: read it. Idea: in a path connected LOTS every interval (a, b) is path connected (a path between two points of it can be pushed into it by the order-convexity, or every closed interval is a continuous image of [0, 1]) and the open intervals form a base. If it resists, report early: parcel S10 can prove the three cells from its path lemma instead |
| `compact-countable-implies-sequentially-compact` | compact ∧ countable ⇒ sequentially compact | T439 | 2 (OPC of the Arens–Fort space, OPC of the sequential fan) | **medium–hard**: no separation axiom; π-Base cites Math.SE question 4851117: read it first. Fallback: parcel S8 proves the two cells directly; report early if you drop it |
| `linearly-orderable-connected-implies-locally-connected` | linearly orderable ∧ connected ⇒ locally connected | T522 | 1 (closed long ray) | small–medium: in a connected LOTS (dense, complete) open intervals are connected; Mathlib's order-topology connectedness of intervals helps |
| `t1-first-countable-almost-discrete-implies-completely-metrizable` | T₁ ∧ first countable ∧ almost discrete ⇒ completely metrizable | T643 | 1 (metric fan) | **medium**: a decreasing clopen neighbourhood base Uₙ at the non-isolated point p (the complement of a neighbourhood of p is clopen); d(x, y) = max(2^{-n(x)}, 2^{-n(y)}) for x ≠ y, n(x) the last n with x ∈ Uₙ (∞ for p): a complete ultrametric inducing the topology. π-Base cites Math.SE answer 4987443 |
| `t0-alexandrov-second-countable-implies-countable` | T₀ ∧ Alexandrov ∧ second countable ⇒ countable | T557 | 0–1 (interlocking interval, as an alternative) | easy: every minimal neighbourhood belongs to every base, and T₀ makes them distinct |
| `hyperconnected-completely-normal-implies-hereditarily-connected` | hyperconnected ∧ completely normal ⇒ hereditarily connected | T548 | 0 (optional) | easy: two points with neither in the other's closure give separated singletons |
| `almost-discrete-not-semiregular-implies-extremally-disconnected` | almost discrete ∧ ¬semiregular ⇒ extremally disconnected | T671 | 0 (optional) | easy; take it only if it is cheap |

Check each against our unbundled definitions (`content/properties/*.md`); π-Base's may differ. Records in
`staging/theory/T3-implications/theorems/`; Lean in `lean/TopologyByExample/Wip/BatchTwoImplications.lean`
(destined for the matching `Theorems/` files). The secondary properties needed all exist; add a
`conditions.yaml` entry only if a statement needs a side condition (none should).

## Working conditions (every theory parcel of batch 2)

- **No commits.** The coordinator commits. List every file you created or changed in your hand-back.
- **Records only under `staging/theory/<parcel>/`** (`properties/`, `theorems/`, `operators/` once parcel R
  lands, and a `conditions.yaml` holding only entries to add), laid out as in `content/`. Never edit
  `content/`, `data/`, the generated Lean files, `lean/TopologyByExample.lean` or `lean/README.md`; what
  those need goes in your hand-back for the integrator.
- **Lean only in your own `lean/TopologyByExample/Wip/<Name>.lean`** (module `TopologyByExample.Wip.<Name>`),
  with Mathlib's header (`Authors: David R. MacIver`) and the AI-disclosure paragraph at the end of the module
  docstring (CLAUDE.md, "AI authorship"). **Build only your own modules**: `(cd lean && lake build
  TopologyByExample.Wip.<Name>)`; never the whole library, never Mathlib from source. No errors, no warnings,
  no `sorry`, standard axioms only; Mathlib style and naming; every declaration documented. Another parcel's
  build may hold the lake lock: wait.
- **Each theorem record** has `status: lean` and `lean:` a declaration whose statement has exactly the shape
  the generator writes for its kind (`content/README.md`, "Theorems" and "Lean": an implication takes the
  class hypotheses by instance search and the others explicitly, in order, then its side conditions; a
  transfer theorem's clauses are stated at the operator's Lean template). π-Base `cross_ids` where π-Base
  proves the statement (`topology_by_example.pibase` finds the theorem); prose proof in the body
  (`content/STYLE.md`); references in `references`.
- **Check your statements against π-Base's and our definitions**: π-Base may bundle separation axioms; a
  statement that is false for our unbundled property is reported, never forced.
- **Before handing back**: `uv run python -m topology_by_example.content check` still passes (staged theory is
  not loaded by it, so also run `uv run python -m topology_by_example.remaining <a row that uses your theory>`
  and confirm the staged theorem is used); then **run the real generator on a scratch copy** and build it:

  ```sh
  tmp=$(mktemp -d)
  cp -R content "$tmp/content"
  cp staging/theory/<parcel>/theorems/*.md "$tmp/content/theorems/"   # and properties/, operators/
  # append a staged conditions.yaml's entries to $tmp/content/conditions.yaml
  uv run tools/gen_content_check.py --content "$tmp/content" \
      --output lean/TopologyByExample/Wip/Scratch<Parcel>.lean --slice-output "$tmp/SliceCheck.lean"
  # the generated file imports the hand-written library, not Wip/: add after its imports
  #   public import TopologyByExample.Wip.<Name>
  (cd lean && lake build TopologyByExample.Wip.Scratch<Parcel>)
  rm lean/TopologyByExample/Wip/Scratch<Parcel>.lean
  ```

  The generated check is where batch 1 met universe and binder problems at integration; fix them here.
- **Hand-back**: each record with its declaration; anything that differs from this brief and why; which rows
  of the batch use what.

## Done when

Records staged, Wip clean, scratch generator check builds. Report which of T523 and T439 you proved, so that
the coordinator can tell S10 and S8 whether to prove their cells directly.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
