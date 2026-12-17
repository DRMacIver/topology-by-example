# Two-Tier Bulk Textbook Imports & Book-Formalization Guide

Bulk AI-generated formalizations of textbooks (such as Engelking's *General Topology* and
Halbeisen's *Combinatorial Set Theory*, imported under `lean/Textbooks/`) are imported **raw**,
kernel-checked once (with zero `sorry` and zero extra axioms, outside Mathlib's standard linter
set and without independent line-by-line statement audits against the printed books), and
connected to the canonical library on demand through a thin semantic shim — rather than rewritten
upfront to Mathlib polish or presented as audited textbook editions.

---

## 1. Two-tier Lean architecture

| Tier | Location | Lake target & lint | Role |
| --- | --- | --- | --- |
| **Tier 1 (canonical)** | `lean/TopologyByExample/` | In `defaultTargets`; full Mathlib linter set (`lake build --wfail`, `lake lint`) | Published spaces, operators, theorems, and study certificates |
| **Tier 2 (bulk textbooks)** | `lean/Textbooks/<Book>.lean` + `lean/Textbooks/<Book>/` | Separate Lake package in `lean/Textbooks/lakefile.toml` (`weak.linter.mathlibStandardSet = false`, **zero `sorry`/axioms**) | High-volume verified theorem & construction foundation |

Keeping Tier-2 textbooks in their own `lean/Textbooks/lakefile.toml` (which requires `..` to reuse the pinned Mathlib and `TopologyByExample` checkout) lets raw textbooks keep their exact internal module paths (`import Engelking.Glossary`, `import Engelking.Ch5.S5_1`, …) with **zero import rewrites**, while never touching `lean/lakefile.toml` or invalidating the canonical CI build cache.

Proof quality in Tier 2 does not block downstream reuse once Lean's kernel accepts it;
only **statement signatures**, **definition alignment**, and **universe polymorphism**
matter.

---

## 2. Guidelines for formalizing a new book (for Claude / Haiku pipelines)

If you are running an external book-formalization pipeline (e.g. Haiku workers translating
a textbook chapter-by-chapter) whose output will be imported here, follow these rules so
the import takes minutes instead of days:

1. **Match the pinned toolchain & Mathlib revision when feasible.**
   Check `lean/lean-toolchain` and `lean/lake-manifest.json` in this repo before starting
   a new book. Matching them means `lake build <Book>` works on day one with zero API
   drift. If the book was built on an older toolchain (like Engelking on `v4.36.0`),
   record `source_toolchain` and `source_mathlib` in `manifest.yaml` and isolate any
   compatibility tweaks inside Tier 2.

2. **Use a single top-level library root `<Book>.lean` + `<Book>/`.**
   Keep all Lean modules under one PascalCase namespace (`Willard`, `Kunen`, `Arkhangelskii`,
   …) so the directory drops straight into `lean/Textbooks/` with `srcDir = "Textbooks"`.

3. **Centralize every definition in `<Book>/Glossary/` with internal Mathlib bridges.**
   - Never redefine concepts locally inside chapter files.
   - Whenever a textbook predicate matches or bundles a Mathlib class, put the `iff`
     bridge lemma right next to its glossary definition (e.g.
     `SecondCountable X ↔ SecondCountableTopology X`,
     `IsCompactSpace X ↔ T2Space X ∧ CompactSpace X`).
   - Make bundled separation axioms ($T_1$, $T_2$, $T_3$, $T_{3.5}$) and side conditions
     (`Nonempty X`) explicit in the definition and docstring.

4. **Keep space properties universe-polymorphic (`Type u` / `Type*`).**
   Avoid pinning `X : Type` (`Type 0`) in definitions, properties, and general theorems;
   pinned `Type 0` breaks generated witnesses and cross-universe products.

5. **Zero `sorry`, zero `axiom`, zero `native_decide`.**
   - Results cited by the book without proof must be explicit `Prop` hypotheses
     (e.g. a `Cited.*` definition passed as a parameter), never global `axiom`s.
   - If the book itself contains an error, formalize the intended corrected statement and
     log the erratum (item number, counterexample, and fix).

6. **Respect copyright strictly.**
   - Keep page scans, verbatim transcriptions (`transcription/`), and segmented raw text
     (`items/`) **out** of the Lean tree and **out** of this repository.
   - Lean docstrings cite items by number and short paraphrase only—never copy book
     statements or proofs verbatim.

7. **Make consolidation the last stage of the pipeline.**
   One Lean file per book item suits a pipeline (many agents in parallel, cheap per-file
   checks) but builds slowly: every file pays a fixed cost to load its imports (an empty
   file that imports all of Mathlib costs about 1.5 s of CPU and several seconds of
   wall-clock), and hundreds of items are under 60 lines. Merge the finished library into
   per-chapter modules with `tools/consolidate_textbook.py` (its docstring and `--help`
   describe each option). Measured from scratch on a 12-core machine: Halbeisen went from
   634 files to 68 and a strict build from about 15 minutes to 103 seconds; Engelking from
   1,340 files to 88 and from 21 minutes to about 2.5 minutes.
   - **Order.** Consolidate while the per-item build output still exists (the tool reads its
     `.ilean` files, via `--ilean-dir`, to see which identifiers a merged item would newly
     capture), and take the "before" declaration dump first.
   - **Accept only if all three checks pass:** `lake build <Lib> --wfail` is clean; a dump of
     every non-private declaration (name, kind, flags, universe parameters, hashes of type,
     value and docstring) is byte-identical before and after, with two documented
     normalisations (private names; auxiliary proof constants); and an axiom audit shows
     every declaration depending only on `propext`, `Classical.choice`, `Quot.sound`. The
     scripts are in `tools/textbook_pipeline/checks/`.
   - **Keep glossaries unmerged** (`--no-merge <Lib>.Glossary`): merging two glossary
     chapters once made an identifier resolve to a different definition.
   - **Start from a 6,000-line budget** (`--max-lines 6000`). Smaller budgets were slower,
     not faster: Lean elaborates the proofs inside one file in parallel (a 12,000-line
     module built in under 30 seconds), while more files only add import overhead.
   - An item that must stay in its own module (for example one declaring a theorem whose
     name another item declares with a different statement) is kept with `--standalone` or
     an `--exceptions` file.

Lessons from the Halbeisen run:

- Check every definition that theorems assume for being false or trivial in a degenerate
  case.
- Freeze statements before proving, and log every later change to one.
- Statements that are never proved (cited results, related results) need an independent
  review, because no prover will catch a slip in them.
- A prover's Lean-checked counterexample is an erratum to triage against the page, not a
  failed proof.
- One hung agent can stall a workflow silently; watch for workflows that outlive their
  siblings.

---

## 3. Step-by-step: importing a formalized book into Tier 2

### Step 1 — Audit the raw book before copying

```sh
uv run tools/textbook_import.py audit /path/to/raw-book/<Book>
```

Check:
- `sorry/axiom count` is `0` (hard gate before treating results as verified).
- `pinned Type (Type 0)` count (flag any hot-path general theorems).
- `bridge suggestions` (automatic candidate mappings from `<Book>` definitions to
  `content/properties/` and `content/operators/`).

### Step 2 — Copy ONLY the Lean sources into `lean/Textbooks/`

Copy `<Book>.lean` and `<Book>/` into `lean/Textbooks/`:

```sh
mkdir -p lean/Textbooks
cp /path/to/raw-book/<Book>.lean lean/Textbooks/<Book>.lean
cp -R /path/to/raw-book/<Book> lean/Textbooks/<Book>
```

Never copy `.git/`, `.lake/`, `references/`, `transcription/`, `items/`, or scratch files.

### Step 3 — Scaffold `manifest.yaml` and `Bridge.lean`

```sh
uv run tools/textbook_import.py scaffold <book-id> \
  --name "Author, Book Title (Year)" \
  --source <bibliography-source-id> \
  --from-dir lean/Textbooks/<Book>
```

The scaffold creates `Bridge.lean` once. Even with `--overwrite`, the tool only
replaces the manifest and preserves existing bridge proofs.

Then review and curate `lean/Textbooks/<Book>/manifest.yaml` against `<Book>/Glossary/`:
- Record `provenance` (`origin`, `source_toolchain`, `source_mathlib`, errata summary) and
  `dialect_notes`.
- For every predicate in `bridges`:
  - If it is an exact unbundled match, leave `bundles` omitted.
  - **If the book bundles extra properties** (e.g. Engelking's `IsParacompact` bundles
    `t2`, `IsLindelofSpace` bundles `t1` and `regular`, `IsPseudocompactSpace` bundles
    `t1` and `completely-regular`), list them under `bundles: [...]`.
  - **If the book requires a side condition** (e.g. `Nonempty X` in
    `Engelking.IsZeroDimensional`), list it under `extra_conditions: [nonempty]`.
  - This guarantees that `lean_index.py harvest` expands bundled hypotheses soundly and
    never emits an unguarded implication missing a bundled axiom or side condition.

Validate the manifest:

```sh
uv run tools/textbook_import.py check lean/Textbooks/<Book>/manifest.yaml
```

### Step 3b — Consolidate

A raw import has one file per book item and builds slowly. Before the final build, merge it
into per-chapter modules, with the per-item build output still in place and the "before"
declaration dump taken first (`tools/textbook_pipeline/checks/`):

```sh
uv run tools/consolidate_textbook.py --lib <Book> --src lean/Textbooks --map work/modules.json \
  --no-merge <Book>.Glossary --max-lines 6000 [--group-depth 1] \
  [--ilean-dir <per-item build output>] [--standalone <Item> | --exceptions FILE]
```

The tool only reports a plan. Apply any agreed moves by hand.
Then rebuild with `--wfail`, take the "after" dump and the axiom audit, and accept only if the
dump is identical and the audit is clean (guideline 7 above). Write the manifest's
`provenance.notes` to say the tree was consolidated.

### Step 4 — Register the isolated Lake library

Declare the library in `lean/Textbooks/lakefile.toml` (never `lean/lakefile.toml`, so adding a book never invalidates the canonical CI build cache), add it to that file's `defaultTargets`, and build it with `--wfail`:

```toml
[[lean_lib]]
name = "<Book>"
# only if its files `import Mathlib` (the whole library) without a `module` header:
allowNonModules = true
```

Mathlib at the current pin is designed for Lean's module system, so without
`allowNonModules = true` Lake warns on every non-`module` file that imports it, and
`--wfail` turns each warning into a failure. Then
`(cd lean/Textbooks && lake build <Book> --wfail)` must end with no errors and no warnings.
This keeps `lake build` and `lake lint` on canonical `TopologyByExample` completely
unaffected.

### Building the textbook package

The package in `lean/Textbooks/` is built in place. CI builds it too, in a separate path-filtered workflow
(`.github/workflows/textbooks.yml`, which runs `lake build --wfail` there when the package, the toolchain, the
main manifest or main lakefile, or the workflow itself changes, and is not a required check); it reuses the main
Lean job's dependency cache and never builds Mathlib. Locally:

```sh
(cd lean && lake exe cache get)                 # once: Mathlib's cached build, as for the main library
(cd lean/Textbooks && lake build --wfail)       # every textbook library (the default targets)
(cd lean/Textbooks && lake build Engelking --wfail)   # or one library
(cd lean/Textbooks && lake build Engelking.Bridge --wfail)   # bridge files are not imported by the roots
```

Its `lakefile.toml` sets `packagesDir = "../.lake/packages"`, so it uses the main
library's checkouts and builds of Mathlib and the other pinned dependencies, with no
second copy, and `TopologyByExample` (required by path) is built into `lean/.lake/build`,
shared with the main build. Its `lake-manifest.json` is written by hand, because
`lake update` must never be run: it holds every entry of `lean/lake-manifest.json` with
`"inherited": true`, plus a `path` entry for `TopologyByExample` with `"dir": ".."`. When
the main pin is bumped, copy the updated entries (`rev`, `inputRev`, and any added or removed
package) and the top-level `version` from `lean/lake-manifest.json` into it, keeping the path
entry, `"packagesDir": "../.lake/packages"` and the package `name`, then rebuild every
library with `--wfail` and repair what the new Mathlib breaks. The textbooks workflow fails if the two
manifests disagree on any package's `name`, `rev` or `inputRev`. The package has no lint driver
of its own: `lake lint` applies to the main library only.

### Step 5 — Index, search, harvest, and mine

```sh
uv run tools/lean_index.py build
uv run tools/lean_index.py resolve paracompact
uv run tools/lean_index.py search --tier textbook --book <Book> --concludes paracompact
uv run tools/lean_index.py harvest --tier textbook --book <Book>
```

Check the impact of any novel harvested implication before promoting it:

```sh
uv run tools/neighborhood.py what-if --implication "lindelof, t1, regular => realcompact"
uv run tools/sharpness.py --implication "lindelof, t1, regular => realcompact"
```

### Step 6 — Bridge & promote on demand (never upfront)

Only write bridge proofs in `lean/Textbooks/<Book>/Bridge.lean` (marking `status: proved`
in `manifest.yaml` once compiled under the pinned toolchain) and promote individual
theorems into `content/theorems/` when they actually pay off—for example, resolving a
study candidate, unlocking unknown grid cells, or supplying a needed transfer rule. When
promoting a theorem into canonical `content/theorems/`, follow `docs/agents/content.md`
and run the [catalogue and study checks](verification.md).

---

## 4. Currently imported Tier-2 textbooks

Run `uv run tools/textbook_import.py list` for live counts. Both are declared in
`lean/Textbooks/lakefile.toml`, build there with `--wfail` on the current pin, and are built by CI in the separate path-filtered workflow `.github/workflows/textbooks.yml` (not a required check).
Both were consolidated from one file per book item into per-chapter modules, with the public
declarations unchanged.

- **Engelking (`lean/Textbooks/Engelking/`)**: *General Topology* (revised ed., 1989),
  Chapters 1–8 (88 `.lean` files after consolidation, from 1,340; 8,636 declarations, 0
  `sorry`/axioms; originally compiled on Lean `v4.36.0`; strict build about 2.5 minutes, from
  21). It has 29 curated glossary bridges in `manifest.yaml`, none of them proved yet (0/29).
  Twenty theorem names are each declared by more than one item, with differing statements for
  three of them; see the manifest.
- **Halbeisen (`lean/Textbooks/Halbeisen/`)**: *Combinatorial Set Theory* (3rd ed.), all 29
  chapters (68 `.lean` files after consolidation, from 634; 3,318 declarations, 0
  `sorry`/axioms; 1,113 of the book's 1,898 items in scope; originally compiled on Lean
  `v4.37.0-rc1`; strict build 103 seconds, from about 15 minutes). It has no bridges. The
  pipeline that produced it is archived under `tools/textbook_pipeline/`.
