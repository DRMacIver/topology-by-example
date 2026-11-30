# Parcel S8: hedgehogs and wedges (post office metric, radial metric, wheel without its hub, radial interval topology, countable bouquet of circles)

Brief for one agent. Size: **medium–large (five rows, two general theorems)**. Depends on: nothing. **Starts at once.**

Read: `CLAUDE.md`; `content/README.md` ("Adding a space", "Spaces", "Values", "Results", and for a family "Families"
and "Adding a family or a member"); `content/STYLE.md`; `content/spaces/metric-fan/` (T643 at work), `content/spaces/hawaiian-earring/`; Mathlib's quotient topology (`Quotient`, `IsQuotientMap`); research (`../research.md`) §1.1, §1.3, §1.5, §4,
§5 for your rows.

## General theorems (you own them; `kind: general`, cited by proofs)

1. *If X is metrizable and A ⊆ X is closed, the quotient X/A (A collapsed to a point) is perfectly normal and
   paracompact.* Normality and Gδ closed sets by saturating metric neighbourhoods (a closed set of X/A pulls back to a
   closed set that contains A or misses it); paracompactness from a locally finite refinement of the cover of X and
   the member containing the collapsed point. m.
2. *If moreover A contains an infinite set that is closed and discrete in X and consists of non-interior points of A,
   X/A is not first countable at the collapsed point* (diagonal argument). m.

## The rows (all base)

**`post-office-metric`** (#139, S133; `--pibase S000133 --book 139`): ℝ with d(x, y) = |x| + |y| for x ≠ y. π-Base: the
book's ℝⁿ versions are all homeomorphic (one page). Values: completely metrizable (e: the existing T643, or completeness
of d), zero-dimensional, *almost discrete* (e), *¬countable extent* (e), ¬weakly locally compact (e).

**`radial-metric`** (#140, S134; `--pibase S000134 --book 140`): ℝ² with the radial ("French railway") metric. Values:
completely metrizable (e–m), path connected, locally path connected (e), *¬countable extent* (e: a circle about the
origin is closed and discrete), ¬weakly locally compact (e).

**`wheel-without-hub`** (#132, S129; `--pibase S000129 --book 132`): the punctured closed disc with the Euclidean open
sets and the open radial intervals inside the open disc. Values as the radial metric's (e–m; π-Base asserts complete
metrizability: find the metric or a Gδ argument). It has the same predicted row as `radial-metric`: **look** whether
the two are homeomorphic; if they are, one page (report it); if you prove they are not, a result may say so.

**`radial-interval`** (#141, S135; `--pibase S000135 --book 141`): ℝ² with the book's basis. *Expected* [πB]:
homeomorphic to the wedge of 𝔠 lines (ℝ × D(𝔠) with {0} × D(𝔠) collapsed). Values: functionally Hausdorff (e),
perfectly normal and paracompact (m: theorem 1, through the homeomorphism, or directly), path connected, locally path
connected, Baire (e–m), ¬first countable (m: theorem 2), *¬countable extent* (e).

**`countable-bouquet-of-circles`** (S139; `--pibase S000139 --book ''`): Lean: the `Quotient` of ℝ by the setoid
identifying the integers (π-Base's definition). Values: functionally Hausdorff, perfectly normal, paracompact (m:
theorem 1), path connected, locally path connected, σ-compact, separable, Baire (e), ¬first countable (m: theorem 2),
¬pseudocompact (e: x ↦ |x sin πx| descends).

## Own theory

Radial interval topology: the wedge of 𝔠 lines (m). Bouquet: the wedge of countably many circles (m); not homeomorphic
to the Hawaiian earring (m: the earring is first countable) — a result, so the description may then say it.
Radial metric: Euclidean on each line through the origin (e).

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
