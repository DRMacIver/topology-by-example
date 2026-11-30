# Parcel S2: seven products, and the deleted integer topology

Brief for one agent. Size: **small–medium** (seven constructed rows with three easy direct cells, one
cross-id). Depends on: parcel T2's records (discrete-factor products, indiscrete-factor complete normality),
which `--check` loads from `staging/theory/` once staged; decision D1 (research §5) for `nested-interval` and
the deleted integer topology. **Starts at once** (write pages and Lean; check after T2 stages).

Read: `CLAUDE.md`; `content/README.md` ("Spaces", "Adding a space", "Members"); `content/STYLE.md`;
`content/spaces/odd-even/` and `content/spaces/double-pointed-cocountable/` (batch-1 products with an
indiscrete factor); research §1.1–§1.3, §5 (D1).

## Rows

| id | construction | π-Base / book | direct cells |
|---|---|---|---|
| `real-line-times-naturals` | `product(real-line, discrete-naturals)` | S227 / – | none (π-Base is silent on local connectedness: ours is derived) |
| `rationals-times-discrete-reals` | `product(rationals, discrete-reals)` | S182 / – | none |
| `right-order-reals-times-discrete-reals` | `product(right-order-reals, discrete-reals)` | S82 / – | limit point compact **e**: for an infinite A pick (d, x) ∈ A and y < x; every neighbourhood {d} × (a, ∞) of (d, y) contains (d, x) |
| `countable-sum-sierpinski` | `product(discrete-naturals, sierpinski-space)` | S47 / 55 | ¬limit point compact **e**: the closed points (n, 0) form an infinite set with no accumulation point |
| `sierpinski-square` | `product(sierpinski-space, sierpinski-space)` | S144 / – | ¬completely normal **e**: in the subspace without the bottom point, the two middle points are closed and every open set containing either contains the top |
| `double-pointed-reals` | `product(real-line, indiscrete-pair)` | S54 / 62 | none |
| `nested-interval` | `product(right-order-reverse-naturals, indiscrete-pair)` | S44 / 52 | none (with T2's complete normality) |

and **cross-ids on `odd-even`** (a content record: hand them to the integrator, with the text): π-Base S6
and book #7, the deleted integer topology ℤ × (an indiscrete (0, 1)). Under D1 (recommended) the row of a
product over the indiscrete member stands for every nontrivial indiscrete factor; confirm with `uv run python
-m topology_by_example.remaining --pibase S000006` that π-Base's S6 values agree with `odd-even`'s row on
every main property, and write the sentence and an easy Lean result (the deleted integer topology,
defined as the book does on ℝ ∖ ℤ, is homeomorphic to ℤ × an indiscrete space) for `odd-even`'s page. If
the owner rejects D1, the integrator drops the cross-id and `nested-interval` becomes a base row (report the
values it would need: `remaining --pibase S000044`).

Pages: the book's descriptions for #55 (Hjalmar Ekdal topology: open sets contain 2k whenever they contain
2k − 1), #62 and #52 are given as products in our pages, with a result (Lean, e) that the book's definition is
homeomorphic to the product where that is cheap: Hjalmar Ekdal ≅ ℕ × Sierpiński; the diamond poset's upper
set topology ≅ Sierpiński²; the nested interval topology on (0, 1) ≅ ℕᵒᵈ-right-order × an indiscrete space
(state it for the indiscrete space on the blocks; the row is D1's).

Sources: π-Base says the double pointed reals are of second category and the book (#62) says not: ours is
second category (product with an indiscrete factor of a space of second category): expect a pin, and say so
in the hand-back with the one-line reason.

Lean: `Wip/BatchTwoProducts.lean` for the direct cells and the homeomorphism results.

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

Each row's `--check` is clean (after T2's records are staged), Wip clean, scratch generator check builds;
the deleted integer comparison reported.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
