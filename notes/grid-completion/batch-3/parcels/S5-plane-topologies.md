# Parcel S5: deleted diameter, deleted radius, half-disc and radial plane topologies

Brief for one agent. Size: **medium–large (four rows; one cell may resist)**. Depends on: T1 for the facts `submetrizable` and `closed-discrete-continuum`. **Starts at once.**

Read: `CLAUDE.md`; `content/README.md` ("Adding a space", "Spaces", "Values", "Results", and for a family "Families"
and "Adding a family or a member"); `content/STYLE.md`; `content/spaces/niemytzki-plane/` and its Lean (neighbourhood-base topologies on the plane); the existing general theorems `jones-lemma*`; research (`../research.md`) §1.1, §1.3, §1.5, §4,
§5 for your rows.

## The rows (all base; ℝ × ℝ or the closed upper half-plane, topologies by neighbourhood bases)

Shared: submetrizable (e: each topology is finer than the Euclidean one); ¬semiregular (e–m); ¬pseudocompact (a
coordinate, e); path connected and locally path connected (m: each basic set is path connected; for the half-disc,
through the open upper half).

**`deleted-diameter`** (#76, S68; `--pibase S000068 --book 76`): basic sets: open discs with the horizontal diameter
except the centre removed. *closed-discrete-continuum* (e: the x-axis, indeed every horizontal line); separable, first
countable (e); Baire (m).

**`deleted-radius`** (#77, S69; `--pibase S000069 --book 77`): subbasic sets: open discs with the right horizontal
radius except the centre removed. *hereditarily Lindelöf* (m: π-Base); separable, first countable (e); Baire (m);
¬second countable (e); ¬σ-compact (m).

**`half-disc`** (#78, S70; `--pibase S000070 --book 78`): *closed-discrete-continuum* (e: the x-axis); separable,
first countable (e); **Baire** [own: sources silent] (m: the open half-plane is open, dense and Euclidean).

**`radial-plane`** (S175; `--pibase S000175 --book ''`): U is open iff U ∩ L is open in L for every line L.
*closed-discrete-continuum* [own] (e: a circle meets each line in at most two points, so it is closed and discrete);
separable [own] (e: a radially open set contains a vertical segment, hence horizontal segments at rational heights,
hence points of ℚ²); *¬Fréchet–Urysohn* (m: π-Base). **Second category: both sources silent; I could not settle it.**
Try (a) a direct proof that the radial plane is Baire (a radially open set need not have Euclidean interior; the
question is whether a countable union of radially nowhere dense sets can be everything), (b) a literature search (the
"radial", "star" or "core" topology on ℝ²; π-Base's S175 references). If neither settles it within reasonable effort,
write the cell as `value: unknown` with a draft open problem `radial-plane-second-category` under
`staging/problems/` (origin here, an honest `literature_search` sentence, the cell listed) and hand it back: the row
then publishes with an explained open cell.

## Own theory

The x-axis is closed and discrete (diameter, half-disc; e). The open half-plane is a Euclidean open subspace (e).
Radial plane: every circle is closed and discrete (e); finer than the Euclidean plane (e).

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
