# Parcel S13: orders (ω₁ + 1 + ω*, the closed-ray family, the cofinite–left-ray join on ω₁)

Brief for one agent. Size: **medium (one new family with two members, two base rows)**. Depends on: T1 for T488 (linearly orderable ∧ countably compact ⇒ sequentially compact; assert sequentially compact directly until it is staged). **Starts at once.**

Read: `CLAUDE.md`; `content/README.md` ("Adding a space", "Spaces", "Values", "Results", and for a family "Families"
and "Adding a family or a member"); `content/STYLE.md`; `content/families/right-order-topologies/` (the model: members, conditions, values) and `lean/TopologyByExample/Theorems/RightOrderTopologies.lean`; `content/spaces/omega-one-plus-one/`; Mathlib `Mathlib/Topology/Order/UpperLowerSetTopology.lean`; research (`../research.md`) §1.1, §1.3, §1.5, §4,
§5 for your rows.

## The family `closed-ray-topologies` (new; you own it)

The closed-ray (Alexandrov) topology of a linear order X: the open sets are the upper sets. Lean: binders `(X : Type u)
[LinearOrder X]`, space `Topology.WithUpperSet X` [ML]. Scaffold with `uv run tools/new_space.py closed-ray-topologies
--new-family --name "Closed-ray topologies" --parameters "a linearly ordered set $X$"`. Conditions: mirror those of the
right-order family that the two members need. Members:

| member | hypothesis (proposal) | witness | sources | same predicted row as |
|---|---|---|---|---|
| `closed-ray-bounded-rationals` | as `right-order-bounded-real`'s | `Set.Icc (0 : ℚ) 1` | S150 (`--pibase S000150 --book ''`) | `right-order-bounded-real` |
| `closed-ray-omega-one` | as `right-order-omega-one`'s | `OmegaOne` | S220 (`--pibase S000220 --book ''`) | `right-order-omega-one` |

Family values (under conditions): T₀ (e), *hereditarily connected* (e: the open sets form a chain), compact (e: a least
element), *Alexandrov* (M), Baire (e), second countable [countable] (e), ¬separable [ω₁-like] (e), ¬scattered (e: ω
has no isolated point in this topology, since its open subsets are its upper sets; for ω₁ the tool may derive it). Verified [own, research §1.1] that the closed-ray topology is not the right order topology
on these orders; the members' pages say nothing comparing them with the right-order members unless a result proves it.
Do not edit the right-order family's files; shared lemmas may be duplicated in your Wip file and merged by integration.

## The base rows

**`omega-one-plus-one-plus-reverse-omega`** (S141; `--pibase S000141 --book ''`): the order topology on ω₁ + 1 + ω*. Lean:
`WithTop OmegaOne ⊕ₗ ℕᵒᵈ` (or another lexicographic sum) with `OrderTopology`. Values: *linearly orderable* (e), compact
(m: a complete linear order with ends, then the existing `complete-linearly-orderable-implies-compact`), scattered (e),
¬ccc (e), *¬sequential* (e–m). Sequentially compact through T1's T488. Same predicted row as `omega-one-plus-one` and
`fort-uncountable`; a result may say it is homeomorphic to neither (e: its point after ω₁ is a sequence limit without a
countable base, which no point of [0, ω₁] is; the Fort space has one non-isolated point), and only then the description.

**`cofinite-left-ray-omega-one`** (S195; `--pibase S000195 --book ''`): ω₁ with base [0, α] ∖ F, F finite. Values: totally
disconnected, ¬T₂, separable, scattered, first countable (e); sequentially compact (e–m); **weakly locally compact**
(e [own: sources silent]: [0, α] is compact); **¬semiregular** (e [own: sources silent]: an open set containing an
infinite ordinal contains a cofinite subset of ω, so every regular open neighbourhood of an infinite ordinal contains
all infinite ordinals); ¬locally relatively compact (e); ¬extremally disconnected (e).

## Own theory

Closed-ray family: the finest topology whose specialisation order is the given order (e). ω₁ + 1 + ω*: the point after ω₁
is a sequence limit but not first countable (e).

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
