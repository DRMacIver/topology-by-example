# Parcel T2: transfer theorems for products with a discrete or indiscrete factor and for the one-point compactification

Brief for one agent. Size: **medium** (about 20 transfer records, mostly short Lean). Depends on: nothing.
**Starts at once.**

Read: `CLAUDE.md`; `content/README.md` ("Theorems": transfer, "Side conditions", "Lean"); `content/STYLE.md`;
the existing product transfers (`content/theorems/product-*.md`, in particular the batch-1 ones with an
indiscrete factor, `product-indiscrete-*.md`, and `lean/TopologyByExample/Operators/ProductTransfers.lean`);
the one-point compactification transfers (`content/theorems/one-point-compactification-*.md`, the general
`one-point-compactification-connected-criterion.md`, `lean/TopologyByExample/Operators/OnePoint.lean`);
research §2 (items 2–4).

## 1. Products with a discrete factor (one owner: you)

X × D with D discrete and nonempty is the disjoint sum of |D| copies of X. For each property P of
**normal, completely normal, perfectly normal, semiregular, extremally disconnected, paracompact, countably
paracompact**: X × D has P iff X has P. Both orientations (D the second factor, condition `arg2.nonempty`,
and D the first factor, condition `arg1.nonempty`), with the secondary property `discrete` as the
hypothesis literal on the discrete factor (clauses like `[~arg2.discrete, ~arg1.P, result.P]` and
`[~arg2.discrete, ~result.P, arg1.P]`). Ids `product-discrete-factor-<property>` (one record per property,
both orientations in it, or two records: your choice, consistent).

Lean: X × D ≃ₜ Σ d : D, X (Mathlib has the sigma/product homeomorphisms); sums of each class (check which
`Sigma` instances Mathlib has; prove the others); the converse by the clopen embedding X ≅ X × {d} (closed
subspaces inherit normality, perfect normality, paracompactness, countable paracompactness; open subspaces
inherit semiregularity and extremal disconnectedness; complete normality is hereditary).

Rows that need them: `countable-sum-sierpinski` = ℕ × Sierpiński (normal, completely normal, semiregular,
extremally disconnected) and `right-order-reals-times-discrete-reals` (those four and paracompact,
countably paracompact) [research §1.3; 10 cells].

## 2. Products with a nontrivial indiscrete factor

Batch 1 proved that the open sets of X × I (I indiscrete, nonempty) are the U × I and transferred Lindelöf,
second category, countable paracompactness, extremal disconnectedness and limit point compactness. Add
**completely normal** (iff: separated sets of X × I have separated projections), and for completeness of the
family **normal** and **perfectly normal** (iff). Row that needs it: `nested-interval` (complete normality).

## 3. The one-point compactification

- **connected**: X* is connected if X is connected and not compact (a transfer clause
  `[arg1.compact, ~arg1.connected, result.connected]`, upgrading the general criterion that exists);
- **totally path disconnected**: X embeds in X*, so `[~result.totally-path-disconnected,
  arg1.totally-path-disconnected]`;
- **countable** (secondary property `countable`): X* is countable iff X is.

Rows that need them: `closed-long-ray` (connected, ¬totally path disconnected), `opc-arens-fort` and
`opc-sequential-fan` (countable, which with T3's compact ∧ countable ⇒ sequentially compact gives their
sequential compactness).

Records staged in `staging/theory/T2-transfers/theorems/`. Lean in
`lean/TopologyByExample/Wip/BatchTwoTransfers.lean` (destined for `Operators/ProductTransfers.lean` and
`Operators/OnePoint.lean`).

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

Records staged, Wip clean, scratch generator check builds; `remaining --construction
"product(discrete-naturals, sierpinski-space)"` shows normal, completely normal, semiregular and extremally
disconnected settled.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
