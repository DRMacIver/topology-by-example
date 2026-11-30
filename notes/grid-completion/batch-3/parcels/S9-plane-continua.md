# Parcel S9: plane and space continua (nested rectangles, nested angles, infinite cage, wheel with detached spokes, integer broom)

Brief for one agent. Size: **medium–large (five rows; three book errors to confirm)**. Depends on: nothing. **Starts at once.**

Read: `CLAUDE.md`; `content/README.md` ("Adding a space", "Spaces", "Values", "Results", and for a family "Families"
and "Adding a family or a member"); `content/STYLE.md`; `content/spaces/topologists-sine-curve/`, `content/spaces/infinite-broom/` and `lean/TopologyByExample/Spaces/Brooms.lean`, `.../SineCurves*` (connected-not-path-connected lemmas); `content/families/right-order-topologies/` (the integer broom); `data/crosswalks/steen-seebach--pi-base/disagreements.yaml` entries for #115, #122, #123; research (`../research.md`) §1.1, §1.3, §1.5, §4,
§5 for your rows.

## The rows (all base)

**`nested-rectangles`** (#115, S112; `--pibase S000112 --book 115`): subtype of ℝ × ℝ: the lines x = ±1 and the
boundaries R_n of the rectangles of width 2n/(n+1) and height 2n. Values: completely metrizable, σ-compact (e);
**weakly locally compact** (e [own, agrees with π-Base]: the set is closed in ℝ², since the vertical sides accumulate
only on the two lines and the horizontal sides escape; the book says not locally compact: a book error, pinned
already as a book–π-Base disagreement); ¬compact (e); ¬connected (e: the two lines are separated from the rectangles,
which are separated from each other); ¬locally connected (m); ¬totally path disconnected (e).

**`nested-angles`** (#122, S119; `--pibase S000119 --book 122`): subtype of ℝ × ℝ per π-Base. Values: completely
metrizable (m: the set is not closed; find a Gδ or union argument, T1's union theorem may help); σ-compact (e);
connected (m); *¬locally compact* (e–m: at the apex (0, 1) the segments accumulate on the missing ray y = 1, x > 0;
the book says locally compact: a book error, pinned already); ¬locally connected, ¬path connected (m); ¬totally path
disconnected (e).

**`infinite-cage`** (#123, S120; `--pibase S000120 --book 123`): subtype of ℝ³ per π-Base. Values as the nested angles'
(the same book error on local compactness; π-Base's complete metrizability goes through ℝ³ embeddability: argue
directly).

**`wheel-detached-spokes`** (S228; `--pibase S000228 --book ''`): the origin and the spokes {t p_n : t ∈ [2⁻ⁿ, 1]}, p_n
dense in the unit circle. Values: metrizable, σ-compact (e); connected (m); ¬locally connected (m); ¬path connected (m:
no path leaves the origin); ¬second category (e: each spoke is nowhere dense, the others accumulating on it);
¬totally path disconnected (e).

**`integer-broom`** (#121, S118; `--pibase S000118 --book 121`): the book's definition (the origin's only
neighbourhood is the whole space). *Expected* [own]: the open extension of (the right order topology on ℕ) × (ω + 1);
a base row (research §1.1), the homeomorphism an optional result. Values: T₀, compact, ultraconnected (the origin is in
the closure of every point), *countable* (e); **first countable** (e [own: sources silent]); completely normal (e–m);
**¬semiregular** (m [own: sources silent; the greedy guess was semiregular]: the right-order factor is hyperconnected, so
every regular open set of the part without the origin contains a whole set ℕ × W, and no basic neighbourhood
[n, ∞) × V with n > 0 contains one; regular open sets of the open extension are those of the part, or the whole space);
¬locally connected (m); ¬second category (e). Second countable then derives (sources silent).

## Own theory

Nested rectangles: closed in the plane (e). Nested angles, cage: the apex has no compact neighbourhood (m). Wheel with
detached spokes: each spoke is nowhere dense (e). Integer broom: the open extension description (m, optional).

## Rules learned in batches 1 and 2 (they apply to every row above)

- **Homeomorphic spaces share one row and one page**, whether or not we prove the homeomorphism (a classical
  homeomorphism may be stated as a classical theorem with a verified reference). If a space you are adding turns
  out homeomorphic to a row we have, or to another row of this batch, stop and report instead of making a second
  page. Spaces with the **same row** that are not homeomorphic get separate pages.
- **Sources are claims, and so is this brief.** Batch 2's plan was wrong three times about structure (a
  construction, an expected new row, a transfer). Check every structural claim marked *expected* before you build
  on it; prove every value; a value of this brief or of a source that is false is reported with the argument,
  never forced; a cell you cannot settle is reported with where it stands (what you proved, what is missing).
- **Descriptions are where the errors were.** Batch 2's independent checks found no error in any Lean-backed
  statement but several false or unsupported sentences in page descriptions. A description may state only the
  page's own values, things proved on the page (its results), and things proved on a linked page, plus classical
  homeomorphisms stated as such with a verified reference. **No claim that two spaces are not homeomorphic unless a
  result proves it**; no "unlike X" comparison that is not a pair of proved values. Where this brief notes that a
  row has the same row as an existing space, the description says nothing comparing them unless you prove it.

## Working conditions (every parcel of batch 3)

- **No commits.** The coordinator commits. Leave your files in the working tree and list every file you created
  or changed in your hand-back.
- **Records only under `staging/`**: `staging/spaces/<id>/`, `staging/families/<id>/`, and general theory in
  `staging/theory/<parcel>/` (`properties/`, `theorems/`, `operators/`, and a `conditions.yaml` holding only entries
  to add). Never edit `content/`, `data/`, the generated Lean files, `lean/TopologyByExample.lean` or
  `lean/README.md`; what those need goes in your hand-back for the integrator.
- **Lean only in your own `lean/TopologyByExample/Wip/<Name>.lean`** (module `TopologyByExample.Wip.<Name>`), with
  Mathlib's header (`Authors: David R. MacIver`) and the AI-disclosure paragraph at the end of the module docstring
  (CLAUDE.md, "AI authorship"). **Build only your own modules**: `(cd lean && lake build
  TopologyByExample.Wip.<Name>)`; never the whole library, never Mathlib from source. No errors, no warnings, no
  `sorry`, standard axioms only; Mathlib style; every declaration documented. Another parcel's build may hold the
  lake lock for a while: wait.
- **Scaffolding**: `uv run tools/new_space.py <id> --name "…" --pibase S… --book N …`. Whenever you give
  `--pibase`, give `--book` explicitly too (`--book ''` for none): the tool otherwise fills the book number in from
  the crosswalk, which is wrong for some spaces. Check every cross-id it writes.
- **Each asserted value is a named Lean statement of the property's content expression** (the `lean:` field of
  `content/properties/<property>.md`, with `X` replaced by the space's Lean type), recorded as `status: lean` with
  `lean: <declaration>`, or `lean: instance` where instance search proves it. Facts of secondary properties
  likewise. Keep every Lean type a named `def` (never a long set-builder in the YAML).
- **Assert the minimal set.** The brief proposes a set; `uv run python -m topology_by_example.remaining <id>` on your
  staged row shows what is still unsettled and what is redundant. Prefer the strongest natural negative fact;
  record a secondary fact where it factors a proof; never store a derived value; a general argument is a theorem
  (stage it if this brief makes you its owner, or report it), not part of a value proof.
- **Staged theory of other parcels** (T1's secondary properties and implications, T2's product transfers) is loaded
  by `remaining` and `--check` from `staging/theory/`; if a record you need is not there yet, assert the main value
  directly for now and switch to the fact when it appears (say which in your hand-back).
- **Before handing back**: `uv run tools/new_space.py <id> --check` for each row (no unsettled cell and no problem
  about your space; source differences to pin are listed, not fixed); then **run the real generator on a scratch
  copy** and build its output, because the statement shapes the generator writes (universes, binders, how a
  condition is bound, a type pasted into `example`) have broken hand-tested code before:

  ```sh
  tmp=$(mktemp -d)
  cp -R content "$tmp/content"
  cp -R staging/spaces/<id> "$tmp/content/spaces/"            # each of your rows (and staged arguments)
  cp -R staging/families/<family> "$tmp/content/families/"     # a staged family, if any
  cp staging/theory/*/theorems/*.md "$tmp/content/theorems/"   # staged theory your rows use
  # (likewise properties/, operators/; append staged conditions.yaml entries to $tmp/content/conditions.yaml)
  uv run tools/gen_content_check.py --content "$tmp/content" \
      --output lean/TopologyByExample/Wip/Scratch<Parcel>.lean --slice-output "$tmp/SliceCheck.lean"
  # the generated file imports the hand-written library, not Wip/: add after its imports
  #   public import TopologyByExample.Wip.<Name>     (each of your modules, and the staged theory's)
  (cd lean && lake build TopologyByExample.Wip.Scratch<Parcel>)
  rm lean/TopologyByExample/Wip/Scratch<Parcel>.lean
  ```

  Fix your own records or Lean until it builds; if the generator itself seems wrong, report it. Delete the scratch
  file before handing back.
- **Prose**: definitions, descriptions and results to `content/STYLE.md` (draft quality is fine: a Sonnet pass
  polishes and an Opus pass checks the mathematics later), with references in `references`, never inline. Results
  have `## Statement` (exactly what the Lean declaration says) and `## Proof`.
- **Hand-back**: rows finished; for each, the values asserted with their declarations, facts, results; what differs
  from this brief or the sources and why (with the argument); cells that resisted and where they stand; staged theory
  your rows use; anything the integrator must do in shared files.

## Done when

`--check` clean for every row, Wip clean, the scratch generator check builds.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
