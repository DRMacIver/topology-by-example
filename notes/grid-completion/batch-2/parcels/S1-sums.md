# Parcel S1: five disjoint sums

Brief for one agent. Size: **small** (five constructed rows, nothing asserted, five short pages). Depends on:
the `nonempty` side condition on `finite-discrete` (missing; the integrator adds it, research §2): until then
`either-or`'s connectedness cells stay unsettled in `--check`; list them, do not work around them.
**Starts at once.**

Read: `CLAUDE.md`; `content/README.md` ("Spaces", "Adding a space", "Members": `example_name`);
`content/STYLE.md`; an existing constructed page (`content/spaces/odd-even/`); research §1.1–§1.3.

## Rows

| id | construction | π-Base / book | name (draft) |
|---|---|---|---|
| `either-or` | `sum(excluded-point-uncountable, finite-discrete)` | S14 / 17 | Either–or topology |
| `point-plus-indiscrete-pair` | `sum(one-point-space, indiscrete-pair)` | S164 / – | Sum of a point and the two-point indiscrete space |
| `two-indiscrete-pairs` | `sum(indiscrete-pair, indiscrete-pair)` | S184 / – | Sum of two two-point indiscrete spaces |
| `point-plus-sierpinski` | `sum(one-point-space, sierpinski-space)` | S188 / – | Sum of a point and the Sierpiński space |
| `real-line-plus-point` | `sum(real-line, one-point-space)` | S198 / – | The real line with an isolated point |

Scaffold each with `uv run tools/new_space.py <id> --name "…" --pibase S… --book <N or ''> --construction "…"`.
Every cell is given by the sum transfers and implications [research §1.2]; nothing is asserted.

- **Either–or topology**: the book's definition is on [−1, 1]: a set is open iff it misses 0 or contains
  (−1, 1). It is homeomorphic to the sum of {−1, 1} (discrete) and (−1, 1) with 0 excluded (an excluded point
  topology of size 𝔠); the row is the sum's. Result (Lean, easy): the either–or topology on [−1, 1], defined
  as the book does, is homeomorphic to the sum (state it so that the page can say the row is the book's
  space). The member `excluded-point-uncountable` has no `example_name`; the site will need one ("the
  excluded point topology on $\mathbb{R}$" or similar): list it for the integrator.
- The other four are π-Base's small spaces: say what each illustrates (a regular space that is not T₀; a
  finite space that is extremally disconnected without being discrete; ...) in the description, from the row,
  in words.

## Results

Either–or: the homeomorphism above (e). Optional, e: the Kolmogorov quotients of the indiscrete sums are
discrete.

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

Each row's `--check` reports no unsettled cell (bar `either-or`'s connectedness cells until the condition
lands), the Wip file (`Wip/EitherOr.lean`, for the homeomorphism) builds clean, the scratch generator check
builds.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
