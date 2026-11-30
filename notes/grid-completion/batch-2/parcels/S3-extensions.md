# Parcel S3: closed and open extensions, and the square of the one-point compactification of ℚ

Brief for one agent. Size: **small–medium** (five constructed rows, three direct cells). Depends on: parcel
R (staged operators) and parcel T1 (the `open-extension` operator and its transfers) for the two
open-extension rows; the other three need nothing. **Lean starts at once; the open-extension rows' records
after T1 stages its operator.**

Read: `CLAUDE.md`; `content/README.md`; `content/STYLE.md`; `content/operators/closed-extension.md` and the
closed-extension transfers; `lean/TopologyByExample/Operators/OpenExtension.lean` and `ClosedExtension.lean`;
research §1, §3.1.

**Names (mid-rename; go by the definition):** the **closed extension** of X (book Example 12; operator
`closed-extension`, Lean `ClosedExtension`): a new point in every nonempty open set, X closed. The **open
extension** (book Example 16; operator `open-extension`, new in T1; Lean `OpenExtension`): a new point whose
only neighbourhood is the whole space, X open.

## Rows

| id | construction | π-Base / book | direct cells |
|---|---|---|---|
| `prime-ideal-topology` | `closed-extension(cofinite-naturals)` | S48 / 56 | none |
| `indiscrete-pair-closed-extension` | `closed-extension(indiscrete-pair)` | S203 / – | *hereditarily connected* **e** (the open sets ∅ ⊂ {p} ⊂ X form a chain; gives complete normality) |
| `rationals-open-extension` | `open-extension(rationals)` | S50 / – | semiregular **m**: regular open sets of ℚ that are not dense stay regular open in ℚ*, and with ℚ* they form a base (the new point's only neighbourhood is ℚ*) |
| `indiscrete-pair-open-extension` | `open-extension(indiscrete-pair)` | S204 / – | ¬semiregular **e**: the open set {0, 1} has closure the whole space, so it is not regular open, and the only regular open set containing 0 is the whole space |
| `opc-rationals-square` | `product(opc-rationals, opc-rationals)` | S31 / – | ¬semiregular **e**: every open set containing (∞, ∞) is dense (the existing general theorem `dense-neighbourhoods-not-semiregular`) |

- **Prime ideal topology** (book #56): the set of prime ideals of ℤ with the Zariski topology is the closed
  extension of the cofinite ℕ (the zero ideal is the generic point). Result (optional, m): the
  homeomorphism with `PrimeSpectrum ℤ` (Mathlib) — only if it is clean; otherwise the page states the book's
  definition as the closed extension (the book gives it so) and cites the homeomorphism in prose without a
  result.
- The open extensions: name `rationals-open-extension` "The rationals with a focal point" (π-Base's
  description), with the alias; the three-point spaces by their open sets.

Lean: `Wip/BatchTwoExtensions.lean`.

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

Each row's `--check` is clean (the open-extension rows after T1's records are staged), Wip clean, scratch
generator check builds.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
