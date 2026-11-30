# Parcel S13: the deleted Tychonoff plank

Brief for one agent. Size: **medium** (one subspace row; one medium–hard value). Depends on: nothing.
**Starts at once.**

Read: `CLAUDE.md`; `content/README.md`; `content/STYLE.md`; `content/spaces/tychonoff-plank/` (its result
`deleted-plank-not-normal`) and `lean/TopologyByExample/Spaces/TychonoffPlank.lean` (`not_normalSpace_deleted`,
`isOpen_deleted_and_not_normalSpace`); the general theorems `countably-paracompact-decreasing-closed-sets` and the
`subspace-*` embedding theorems; research §1.3, §3.4.

## The row `deleted-tychonoff-plank` (base; π-Base S79, book #87)

([0, ω₁] × [0, ω]) ∖ {(ω₁, ω)}. Lean (`Wip/DeletedPlank.lean`): a named subtype of
`OnePoint OmegaOne × OnePoint ℕ` (the plank's Lean type) without the corner; a `def`, never a long
set-builder in the YAML. Scaffold with `--pibase S000079 --book 87`. Batch 2 makes no subspace operator
(research §3.4): hereditary values are instances or one-line lemmas.

Values (proposed; check with `remaining`):

| value | argument | difficulty |
|---|---|---|
| totally separated | a subspace of a zero-dimensional Hausdorff space (instances, or the plank's row) | e |
| weakly locally compact | an open subspace of a compact Hausdorff space | e |
| scattered | a subspace of a scattered space (the existing theorem on injective maps) | e |
| pseudocompact | a continuous real function is eventually constant along each row (as on ω₁), so it extends continuously to the corner; the plank is compact | **m–h** |
| ¬countably paracompact | the decreasing closed sets {(ω₁, m) : m ≥ n}; an open set containing one contains a tail (βₙ, ω₁] × {m} of each of its rows, and above β = sup βₙ the points (β + 1, m) converge to (β + 1, ω) ∈ the closure of each; the existing criterion | m |
| ¬countable chain condition | uncountably many isolated points | e |
| *¬sequentially discrete*; ¬first countable (or *¬sequential*) | at (ω₁, n) as for [0, ω₁] | e |

¬normal is then derived (and the page's results cite the existing lemma). Results: not normal, though an open
subspace of a compact Hausdorff space (e; the existing lemma); every continuous real function extends to the
plank (h; only if the pseudocompactness proof gives it).

## Working conditions (every parcel of batch 2)

- **No commits.** The coordinator commits. Leave your files in the working tree and list every file you
  created or changed in your hand-back.
- **Records only under `staging/`**: `staging/spaces/<id>/`, `staging/families/<id>/`, and general theory in
  `staging/theory/<parcel>/` (`properties/`, `theorems/`, `operators/` once parcel R lands, and a
  `conditions.yaml` holding only entries to add). Never edit `content/`, `data/`, the generated Lean files,
  `lean/TopologyByExample.lean` or `lean/README.md`; what those need goes in your hand-back for the
  integrator.
- **Lean only in your own `lean/TopologyByExample/Wip/<Name>.lean`** (module `TopologyByExample.Wip.<Name>`),
  with Mathlib's header (`Authors: David R. MacIver`) and the AI-disclosure paragraph at the end of the module
  docstring (CLAUDE.md, "AI authorship"). **Build only your own modules**: `(cd lean && lake build
  TopologyByExample.Wip.<Name>)`; never the whole library, never Mathlib from source. No errors, no warnings,
  no `sorry`, standard axioms only; Mathlib style; every declaration documented. Another parcel's build may
  hold the lake lock for a while: wait.
- **Scaffolding**: `uv run tools/new_space.py <id> --name "…" --pibase S… --book N …`. Whenever you give
  `--pibase`, give `--book` explicitly too (`--book ''` for none): the tool otherwise fills the book number in
  from the crosswalk, which is wrong for some spaces. Check every cross-id it writes.
- **Each asserted value is a named Lean statement of the property's content expression** (the `lean:` field
  of `content/properties/<property>.md`, with `X` replaced by the space's Lean type), recorded as `status:
  lean` with `lean: <declaration>`, or `lean: instance` where instance search proves it. Facts of secondary
  properties likewise.
- **Assert the minimal set.** The brief proposes a set; `uv run python -m topology_by_example.remaining <id>`
  on your staged row shows what is still unsettled and what is redundant. Prefer the strongest natural
  negative fact; record a secondary fact where it factors a proof; never store a derived value; a general
  argument is a theorem (stage it, or report it), not part of a value proof.
- **Sources are claims.** If a value in this brief or in a source is wrong, prove the truth and report it with
  the argument; never force a value to agree. A cell you cannot settle is reported, never guessed.
- **Homeomorphic spaces share a row.** If a space you are adding turns out homeomorphic to a row we have (or
  to another row of this batch), stop and report instead of making a second page.
- **Before handing back**: `uv run tools/new_space.py <id> --check` for each row (no unsettled cell and no
  problem about your space; source differences to pin are listed, not fixed); then **run the real generator
  on a scratch copy** and build its output, because the statement shapes the generator writes (universes,
  binders, how a condition is bound, a type pasted into `example`) have broken hand-tested code before:

  ```sh
  tmp=$(mktemp -d)
  cp -R content "$tmp/content"
  cp -R staging/spaces/<id> "$tmp/content/spaces/"            # each of your rows (and staged arguments)
  cp -R staging/families/<family> "$tmp/content/families/"     # a staged family, if any
  cp staging/theory/<parcel>/theorems/*.md "$tmp/content/theorems/"   # staged theory your rows use
  # (likewise properties/, operators/; append a staged conditions.yaml's entries to $tmp/content/conditions.yaml)
  uv run tools/gen_content_check.py --content "$tmp/content" \
      --output lean/TopologyByExample/Wip/Scratch<Parcel>.lean --slice-output "$tmp/SliceCheck.lean"
  # the generated file imports the hand-written library, not Wip/: add after its imports
  #   public import TopologyByExample.Wip.<Name>     (each of your modules)
  (cd lean && lake build TopologyByExample.Wip.Scratch<Parcel>)
  rm lean/TopologyByExample/Wip/Scratch<Parcel>.lean
  ```

  Fix your own records or Lean until it builds; if the generator itself seems wrong, report it. Delete the
  scratch file before handing back.
- **Prose**: definitions, descriptions and results to `content/STYLE.md` (draft quality is fine: a Sonnet pass
  polishes and an Opus pass checks the mathematics later), with references in `references`, never inline.
  Results have `## Statement` (exactly what the Lean declaration says) and `## Proof`.
- **Hand-back**: rows finished; for each, the values asserted with their declarations, facts, results; what
  differs from this brief or the sources and why; staged theory your rows use; anything the integrator must
  do in shared files.

## Done when

`--check` clean, Wip clean, scratch generator check builds.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
