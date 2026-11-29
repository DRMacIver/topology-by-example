# Crosswalk: Steen & Seebach ↔ Mathlib

This is our own work, kept separate from the faithful source layers. It connects
the book layers (`data/sources/steen-seebach`, `data/sources/steen-seebach-2e`)
with Mathlib at the commit in `snapshot.yaml`, which is the commit
`lean/lakefile.toml` pins.

| File | Contents |
| --- | --- |
| `snapshot.yaml` | Mathlib repository, commit, commit date and Lean toolchain |
| `properties.yaml` | For every book property id (both editions): the `relation` to Mathlib (`same`, `different-concept`, `absent-expressible`, `absent-needs-theory`), the Mathlib `declarations` (or `building_blocks`), a Lean `expression` for the property, `equivalent_forms` Mathlib proves, `variants` with how each differs, `warnings` (name inversions, empty space, universes, the order on topologies), the `reading` of ambiguous book definitions, and `pibase_lean` pointers |
| `implications.yaml` | `proved`: implications among book properties that Mathlib proves, with the declaration, side conditions (such as R₁) and how it is checked; `missing`: standard implications we looked for and did not find |
| `spaces.yaml` | The book's examples that Mathlib or its `Counterexamples/` library constructs, the Lean term for each, and the facts Mathlib proves about it |

Schemas are in each file's header comment.

## The YAML is the source of truth; `lake build` is its check

`tools/gen_mathlib_crosswalk_check.py` validates the YAML and generates
`lean/TopologyByExample/Crosswalk/MathlibCheck.lean`, which the Lean library
imports. A `lake build` from `lean/` then fails if, at the pinned Mathlib:

- a recorded declaration is missing, is not of the recorded kind (`class`,
  `structure`, `abbrev`, `def`, `theorem`, `instance`) or lives in a different
  module (the `assert_decl` command in
  `lean/TopologyByExample/Crosswalk/AssertDecl.lean`);
- a property's `expression` does not elaborate as a `Prop` about an arbitrary
  space, or an `equivalent_forms` entry is not proved by its theorem;
- an implication marked `checked: full` is not proved by its `proof` (and, for an
  instance, by instance search unless `instance_search: false` records that it
  is not found);
- a fact about an example space is not proved.

```sh
uv run tools/gen_mathlib_crosswalk_check.py           # regenerate after editing the YAML
(cd lean && lake build)                                # the check
uv run tools/gen_mathlib_crosswalk_check.py --check    # is the Lean file up to date?
```

Never edit the generated Lean file: change the YAML and regenerate.
`tests/test_mathlib_crosswalk_data.py` validates the YAML and fails if the committed
Lean file differs from what the generator produces. The tests never run Lean.

`Counterexamples/` has no prebuilt Mathlib cache, so its declarations are not
compiled. The same test file checks them textually against the Mathlib sources
`lake` fetched into `lean/.lake/packages/mathlib`, and skips that check when the
checkout is absent.

## What the check does not cover

The check says nothing about whether a mapping is *mathematically* right, i.e.
whether `relation`, `variants`, `warnings` and `reading` are correct. It checks
that the Lean side exists and type-checks. An `expression` for an absent property
is our formalisation of the book's definition. It compiles, but nothing checks it
against the book.

## Bumping Mathlib

Change `snapshot.yaml` together with `lean/lakefile.toml` and
`lean/lean-toolchain` (the tests check they agree). Then regenerate, run
`lake build`, and fix the YAML until it passes. Each failure is a change in
Mathlib that the crosswalk must record.

## pibase-lean pointers

`pibase_lean` points into the third-party Lean project
<https://github.com/felixpernegger/pibase-lean> (Apache-2.0), read on its master
branch on 2026-11-29. No code is copied from it. Each pointer says whether that
project's file only `#check`s a Mathlib declaration (`mathlib`), defines its own
declaration (`own`, with its name), or was not opened (`not-inspected`). None of
it is verified at our pin: it builds against an older Mathlib, and nothing of it
is compiled here.
