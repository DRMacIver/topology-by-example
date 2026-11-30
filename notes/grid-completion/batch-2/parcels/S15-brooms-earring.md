# Parcel S15: the infinite brooms and the Hawaiian earring

Brief for one agent. Size: **medium** (three plane continua; medium local-connectedness arguments). Depends
on: nothing (it may cite parcel S14's not-locally-connected lemma by name once it exists; state it as a
hypothesis in your Wip file meanwhile, never reprove it). **Starts at once.**

Read: `CLAUDE.md`; `content/README.md`; `content/STYLE.md`; `content/spaces/comb-space/` and its Lean (the
comb is the closest existing space: a union of segments, not locally connected); research §1.3, §3.4, §5
(the book's error on #119).

## The rows (all base; named subtypes of `ℝ × ℝ` in `Wip/Brooms.lean`, `Wip/Earring.lean`)

Let Lₙ be the segment from (0, 0) to (1, 1/(n + 1)), n ≥ 0.

| id | π-Base / book | set |
|---|---|---|
| `infinite-broom` | S116 / 119 | ⋃ Lₙ ∪ (½, 1] × {0} |
| `closed-infinite-broom` | S117 / 120 | ⋃ Lₙ ∪ [0, 1] × {0} (the closure of the infinite broom) |
| `hawaiian-earring` | S201 / – | ⋃ₙ the circle of radius 1/n centred at (1/n, 0) |

Check the book's #119 and #120 against π-Base's sets (text cache) before giving `--book`.

Values (proposed; check with `remaining`):

- `infinite-broom`: completely metrizable **e–M** (a Gδ: the closed broom minus (0, ½] × {0}, which is an
  Fσ); σ-compact **e**; connected **m** (⋃ Lₙ is connected and its closure in the
  space contains (½, 1] × {0}); ¬path connected **m** (no path from the vertex to (1, 0), as for the comb);
  ¬locally connected **m** (at points (x, 0), x > ½); ¬totally path disconnected **e**; *¬locally compact*
  **m** (at the vertex: the closure of a neighbourhood contains points of Lₙ converging to (t, 0) with t < ½,
  which are missing). **The book says the infinite broom is locally compact (#119); π-Base says not, and so do
  I**: expect three pins (weakly locally compact, locally relatively compact, σ-locally compact); give the
  one-line argument in the hand-back.
- `closed-infinite-broom`: compact, completely metrizable **e**; path connected **e** (every segment passes
  through the vertex); ¬locally connected **m** (at (x, 0), x > 0).
- `hawaiian-earring`: compact (closed and bounded), completely metrizable **e**; path connected **e–m** (every
  circle passes through the origin); locally path connected **m** (a small ball about the origin meets the
  earring in the small circles and arcs of the large ones through the origin, all path connected; away from
  the origin it is locally an arc); *¬finite* **e**.

Results: the closed infinite broom is the closure of the infinite broom (e); the circles of the earring
converge to the origin (e); the earring is not homeomorphic to the countable bouquet of circles (skip: batch 3,
when the bouquet arrives).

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

`--check` clean for the three rows (the broom's pins listed, not fixed), Wip clean, scratch generator check
builds.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
