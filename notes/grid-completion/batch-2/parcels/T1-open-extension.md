# Parcel T1: the open extension as an operator, with its transfer theorems

Brief for one agent. Size: **medium–large** (an operator record, about 35 transfer theorem records over 43
properties, about 40 short Lean lemmas). Depends on: parcel R to stage the operator record (write the Lean at
once; stage the records when R lands, or hand them back as files). **Starts at once.**

Read: `CLAUDE.md`; `content/README.md` ("Operators", "Theorems": transfer, "Side conditions", "Lean");
`content/STYLE.md`; the closed extension as the model: `content/operators/closed-extension.md`, the
`content/theorems/closed-extension-*.md` records and `lean/TopologyByExample/Operators/ClosedExtension.lean`;
the open extension's existing Lean API `lean/TopologyByExample/Operators/OpenExtension.lean`; research §3.1.

**Names (the repository is mid-rename; go by the definition):** the **open extension** X* of X (book Example
16) is X with one new point p whose only neighbourhood is X*; the open sets are those of X and X*; X is an
open subspace. Lean `TopologyByExample.OpenExtension` (formerly called `ClosedExtension`). The **closed
extension** (book Example 12; operator `closed-extension`, Lean `ClosedExtension`) is the other one: a new
point lying in every nonempty open set. You own the open extension's operator and transfers; do not touch the
closed extension's.

## The operator record (staged: `staging/theory/T1-open-extension/operators/open-extension.md`)

`name: Open extension`, `arity: 1`, `lean: "TopologyByExample.OpenExtension {arg1}"`, a `notation` and a
`phrase` ("the open extension of {arg1}"), references (book Example 16 as `steen-seebach-2e`, locator
"Example 16"). Body: the definition (our words), that X is open and dense in X* when nonempty, that p lies in
the closure of every nonempty set, and that the excluded point topologies are the open extensions of
discrete spaces.

## The transfer theorems (one owner: you)

For X* = X ∪ {p}. Conditions `arg1.nonempty` where marked †. Group them into records as
`closed-extension-*` does (one record per property or per natural group; ids `open-extension-<property>`):

| kind | properties | argument |
|---|---|---|
| always true | compact, σ-compact, Lindelöf, countably compact, sequentially compact, limit point compact, pseudocompact, weakly locally compact, locally relatively compact, σ-locally compact, paracompact, countably paracompact, connected, path connected, ultraconnected, strongly connected, normal | every open cover contains X*; every sequence converges to p; every point specialises to p (so paths exist and continuous real functions are constant); two nonempty closed sets meet at p |
| iff X | T₀, first countable, second countable, separable, countable chain condition, locally connected, locally path connected, hyperconnected, scattered, completely normal | p's only neighbourhood is X*; X is open in X*; separated sets avoid p |
| iff X † | second category | X is open and dense in X*, and {p} is nowhere dense |
| X* extremally disconnected iff X hyperconnected | extremally disconnected | the closure of a nonempty open U ⊆ X is cl U ∪ {p}, open only if it is X* |
| never † | T₁, T₂, Urysohn, functionally Hausdorff, regular, completely regular, perfectly normal, metrizable, completely metrizable, discrete, totally disconnected, totally separated, zero-dimensional, totally path disconnected | p ∈ cl{x}; {p} is closed and not a Gδ; X* is path connected with at least two points |

Secondary properties, where the Lean is free: R₀ never †, Alexandrov iff (the API has it), countable iff (it
has it), indiscrete iff, hereditarily connected iff. **Semiregular**: no clean transfer (X the indiscrete
pair is semiregular and X* is not); leave it to the rows, and say so in the operator's body only if the prose
needs it (no project vocabulary).

Check every statement against our (unbundled) definitions before proving it; the table is [own].

## Lean

`lean/TopologyByExample/Wip/OpenExtensionTransfers.lean` (destined for `Operators/OpenExtension.lean`, which
it may then be merged into). Each record's `lean` names a declaration whose shape is the generator's for a
transfer clause at `TopologyByExample.OpenExtension X` (look at how the closed extension's are stated and
checked in `Generated/ContentCheck.lean`).

## Rows that use it

`rationals-open-extension` (S50) and `indiscrete-pair-open-extension` (S204), staged by parcel S3: with your
transfers each row has 43 cells by transfer and one (semiregular) direct. Confirm with `remaining` on S3's
staged rows when they exist, or with `--construction "open-extension(rationals)"` once R lands.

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

The records are staged (or handed back as files if R has not landed), the Wip file builds clean, the scratch
generator check builds, and `remaining --construction "open-extension(rationals)"` shows 43 settled cells.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
