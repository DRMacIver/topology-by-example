# Parcel S7: the single ultrafilter space, the free ultrafilter topology, Appert space

Brief for one agent. Size: **medium** (three countable spaces; a few medium values). Depends on: nothing
(parcel T3's T671 optional). **Starts at once.**

Read: `CLAUDE.md`; `content/README.md`; `content/STYLE.md`; `content/spaces/stone-cech-naturals/` (βℕ, of
which the single ultrafilter space is a subspace) and its Lean; Mathlib `Ultrafilter`, `hyperfilter`
(`Mathlib/Order/Filter/Ultrafilter/Basic.lean`: `hyperfilter_le_cofinite`); research §1.3, §4, §5 (D2).

## Rows (all base; Lean in `Wip/UltrafilterSpaces.lean` and `Wip/Appert.lean`)

| id | π-Base / book | definition | Lean |
|---|---|---|---|
| `single-ultrafilter` | S111 / 114 | ℕ ∪ {F}, points of ℕ isolated, neighbourhoods of F the U ∪ {F} with U ∈ F | a type `SingleUltrafilter (F : Ultrafilter ℕ)` (`Option ℕ`-based); the row at `hyperfilter ℕ` |
| `free-ultrafilter-topology` | S145 / – | ℕ with the open sets F ∪ {∅} | a synonym `UltrafilterTopology (F : Ultrafilter ℕ)` of ℕ; the row at `hyperfilter ℕ` |
| `appert-space` | S96 / 98 | ℕ⁺, U open iff 1 ∉ U or U has density 1 | a synonym of ℕ⁺ (or ℕ) with that topology |

**Prove every value for an arbitrary free ultrafilter F** (hypothesis `(F : Filter ℕ) ≤ cofinite` or
`∀ n, {n} ∉ F`), and instantiate at `hyperfilter ℕ`: the page states the space for any free ultrafilter, and
a family can be made later at no cost (D2). The description says the topology depends on F (there are 2^𝔠
non-homeomorphic free ultrafilter topologies) while the row does not.

Values (proposed; check with `remaining`):

- `single-ultrafilter`: *almost discrete*, *countable*, totally separated **e** (the U ∪ {F}, U ∈ F, are
  clopen); extremally disconnected **m** (the closure of an open A ∌ F is A or A ∪ {F}, according as A ∉ F or
  A ∈ F; open either way); ¬weakly locally compact **m** (every compact set is finite: if K ∩ ℕ is infinite,
  split it into two infinite sets, one of them B ∉ F; B is closed and discrete in K).
- `free-ultrafilter-topology`: hyperconnected **e**; *sequentially discrete* **m** (of the terms other than
  the limit x, split infinitely many into two infinite halves; one is outside F, and its complement is a
  neighbourhood of x missing infinitely many terms); *countable* **e**; ¬weakly locally compact **m**.
- `appert-space`: *almost discrete*, *countable* **e**; *anticompact* **e** (an infinite set contains an
  infinite set of density 0, which is closed and discrete); totally separated **e** (density-one sets
  containing 1 are clopen); ¬extremally disconnected **e–m** (split ℕ ∖ {1} into two sets of density ½).

Results: single ultrafilter: a subspace of βℕ (m; link `stone-cech-naturals`); no nontrivial convergent
sequence (e). Free ultrafilter topology: T₁ and hyperconnected (e). Appert: compact sets are finite, and no
injective sequence converges to 1 (m).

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

`--check` clean for the three rows, Wip clean, scratch generator check builds (watch the `hyperfilter ℕ`
term inside the generated `example` statements).

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
