# Parcel S11: the Niemytzki plane

Brief for one agent. Size: **medium–large** (one definition with ten values, one hard: complete regularity).
Depends on: nothing. **Starts at once.**

Read: `CLAUDE.md`; `content/README.md`; `content/STYLE.md`; the existing general theorems `jones-lemma`,
`jones-lemma-countably-paracompact` (`content/theorems/`) and their Lean; `content/spaces/sorgenfrey-plane/`
(a classic non-normal plane, for the page's style); research §1.3, §4.

## The row `niemytzki-plane` (base; π-Base S74, book #82)

The closed upper half-plane; points with y > 0 have Euclidean neighbourhoods; a point z = (x, 0) has the
neighbourhoods {z} ∪ D, D an open disc in the open upper half-plane tangent to the x-axis at z. Lean
(`Wip/Niemytzki.lean`): a type synonym of `{p : ℝ × ℝ // 0 ≤ p.2}` with the topology given by the
neighbourhood bases (`TopologicalSpace.mkOfNhds` or `nhdsAdjoint`-style), with lemmas describing the
neighbourhoods of axis points and of interior points. Scaffold with `--pibase S000074 --book 82`.

Values (proposed; check with `remaining`):

| value | argument | difficulty |
|---|---|---|
| completely regular | for an axis point z and a tangent disc D, the function equal to 1 at z, 0 off D, and linear along the segments from z (the classical Urysohn function); for interior points the Euclidean ones | **m–h** |
| separable | the rational points of the open half-plane | e–m |
| first countable | discs of radius 1/n | e |
| path connected; locally path connected | the vertical segment from z enters every tangent disc at z, so {z} ∪ D is path connected; Euclidean elsewhere | m |
| *Baire* | the open half-plane is open, dense and completely metrizable | m |
| ¬normal | the existing `jones-lemma`: separable, with the x-axis a closed discrete set of size 𝔠 | e |
| ¬countably paracompact | the existing `jones-lemma-countably-paracompact` | e |
| ¬weakly locally compact | the closure of a tangent disc at z contains points of its boundary circle near z with no accumulation point in the space | m |
| ¬pseudocompact | the first coordinate is continuous and unbounded | e |

(The greedy suggestion also listed functionally Hausdorff: it follows from completely regular and T₀; do not
assert it.) Hausdorff, regularity, Urysohn, ¬metrizable, ¬Lindelöf, ¬paracompact and the connectedness cells
are derived.

Results: the x-axis is closed and discrete in the plane, of size 𝔠 (e); the subspace topologies are discrete
on the x-axis and Euclidean on the open half-plane (e); a Tychonoff space that is not normal (the row; a
result only if it says more).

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

`--check` clean, Wip clean, scratch generator check builds. If complete regularity stalls, hand back with it
listed; do not weaken it to regularity.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
