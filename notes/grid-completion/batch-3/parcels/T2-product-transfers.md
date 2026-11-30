# Parcel T2: three product transfer theorems

Brief for one agent. Size: **small–medium**. Depends on: nothing. **Starts at once.**

Read: `CLAUDE.md`; `content/README.md` ("Theorems": transfer, `forward_lean`, "Side conditions"); the product
transfer records `content/theorems/product-*.md` and `lean/TopologyByExample/Operators/ProductTransfers.lean`;
research §2 (item 3).

## The theorems (operator `product`; ids proposals)

| id | clauses | argument | conditions |
|---|---|---|---|
| `product-lindelof-compact-factor` | if arg1 is Lindelöf and arg2 compact, the product is Lindelöf; and symmetrically | the tube lemma: for each x, finitely many members cover {x} × Y and so a tube U_x × Y; countably many U_x cover X | none |
| `product-lindelof-factors` | if the product is Lindelöf, so is each factor | the projections are continuous surjections | arg1.nonempty, arg2.nonempty (the other factor) |
| `product-extremally-disconnected-factors` | if the product is extremally disconnected, so is each factor | for U open in X, cl(U × Y) = cl U × Y is open, and the projection is open | as above |

Check each against our unbundled definitions (extremally disconnected: closures of open sets are open; no
Hausdorff). Mathlib: no Lindelöf-with-compact product lemma [ML] (there is the countable `Pi` instance and the sum
instance in `Mathlib/Topology/Compactness/Lindelof.lean`). The first clause set may be written with `clauses`
(two clauses); the second and third as clauses with conditions on the *other* argument (the converse direction needs
the other factor nonempty: write each clause's conditions as the generator expects, following
`product-second-countable-first-factor` and its partner).

## Rows that use them

`dieudonne-plank` = product(fortissimo-uncountable, countable-successor-ordinal) (parcel S1): Lindelöf and
¬extremally disconnected come from these. Confirm with `uv run python -m topology_by_example.remaining
--construction "product(fortissimo-uncountable, countable-successor-ordinal)"`: after your records, the only
unsettled cell should be complete normality (S1 asserts it).

## Working conditions (every theory parcel of batch 3)

- **No commits.** The coordinator commits. List every file you created or changed in your hand-back.
- **Records only under `staging/theory/<parcel>/`** (`properties/`, `theorems/`, `operators/`, and a
  `conditions.yaml` holding only entries to add), laid out as in `content/`. Never edit `content/`, `data/`, the
  generated Lean files, `lean/TopologyByExample.lean` or `lean/README.md`; what those need goes in your hand-back.
- **Lean only in your own `lean/TopologyByExample/Wip/<Name>.lean`** (module `TopologyByExample.Wip.<Name>`), with
  Mathlib's header (`Authors: David R. MacIver`) and the AI-disclosure paragraph at the end of the module docstring.
  **Build only your own modules**; never the whole library, never Mathlib from source. No errors, no warnings, no
  `sorry`, standard axioms only; Mathlib style and naming; every declaration documented.
- **Each theorem record** has `status: lean` and `lean:` a declaration whose statement has exactly the shape the
  generator writes for its kind (`content/README.md`, "Theorems" and "Lean": an implication takes the class
  hypotheses by instance search and the others explicitly, in order, then its side conditions; a transfer theorem's
  clauses are stated at the operator's Lean template; `forward_lean` as described there). π-Base `cross_ids` where
  π-Base proves the statement; prose proof in the body (`content/STYLE.md`); references in `references`. A new
  property record has every field `content/README.md` asks for (`role: secondary`, `forms`, `lean`, cross-ids,
  `lean_invariant` if cheap, a definition body).
- **Check your statements against our (unbundled) definitions**: π-Base may bundle separation axioms; a statement
  that is false for our property is reported, never forced. **Sources are claims, and so is this brief.**
- **Before handing back**: `uv run python -m topology_by_example.content check` still passes (staged theory is not
  loaded by it); run `uv run python -m topology_by_example.remaining --pibase <a source space that uses your theory>`
  and confirm the staged theorem is used; then **run the real generator on a scratch copy** with your staged records
  added and build it:

  ```sh
  tmp=$(mktemp -d)
  cp -R content "$tmp/content"
  cp staging/theory/<parcel>/theorems/*.md "$tmp/content/theorems/"   # and properties/, operators/
  uv run tools/gen_content_check.py --content "$tmp/content" \
      --output lean/TopologyByExample/Wip/Scratch<Parcel>.lean --slice-output "$tmp/SliceCheck.lean"
  # add after its imports:  public import TopologyByExample.Wip.<Name>
  (cd lean && lake build TopologyByExample.Wip.Scratch<Parcel>)
  rm lean/TopologyByExample/Wip/Scratch<Parcel>.lean
  ```

  The slice check must also still pass with your records added (`content check` on the scratch copy): a new
  implication between main properties can change what a study's theory guard sees.
- **Hand-back**: each record with its declaration; anything that differs from this brief and why; which rows of the
  batch use what.

## Done when

The records are staged, the Wip file builds clean, the scratch generator check builds, and `remaining
--construction` above shows 43 of 44 cells settled.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
