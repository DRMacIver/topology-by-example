# Parcel S9: lines with several origins (a new family) and the circle with two origins

Brief for one agent. Size: **medium–large** (a quotient type with its API, a family of three members with
about twelve values, one base row). Depends on: nothing. **Starts at once.**

Read: `CLAUDE.md`; `content/README.md` ("Families", "Adding a family or a member", "Values", "Results");
`content/STYLE.md`; a batch-1 family with several members (`content/families/right-order-topologies/`) and
its Lean; the existing criterion `content/theorems/countably-paracompact-decreasing-closed-sets.md`; research
§1.3, §3.3.

## The family `lines-with-origins` (new; you own `TopologyByExample.LineWithOrigins`)

- Space: ℝ with 0 replaced by one origin 0ᵢ for each i in a set I with at least two elements; a neighbourhood
  of 0ᵢ is (U ∖ {0}) ∪ {0ᵢ} with U a Euclidean neighbourhood of 0. Lean: the quotient of ℝ × I (I discrete)
  identifying (x, i) with (x, j) for x ≠ 0, with the quotient topology; or a direct definition on
  `{x : ℝ // x ≠ 0} ⊕ I` if the quotient API is awkward (your choice; the quotient is the standard
  definition: give the other as a result if you use it). File `Wip/LineWithOrigins.lean`.
- Scaffold: `uv run tools/new_space.py lines-with-origins --new-family --name "Lines with several origins" --parameters "a set $I$ of origins"`;
  binders `(I : Type u)`, space `TopologyByExample.LineWithOrigins I`. Conditions: `nontrivial` (`Nontrivial
  I`), `finite` (`Finite I`), `countable` (`Countable I`), `infinite` (`Infinite I`), `uncountable`
  (`Uncountable I`, implies `infinite`), with `implies` and proofs. (The family's space for a one-point I is ℝ:
  the description says so; no member.)
- Members (three distinct rows [research §1.2]):

| id | hypothesis | witness | example | π-Base |
|---|---|---|---|---|
| `line-two-origins` | finite, nontrivial | `Bool` | the line with two origins | S83 |
| `line-countably-many-origins` | countable, infinite | `ℕ` | the line with countably many origins | S84 |
| `line-uncountably-many-origins` | uncountable | `ℝ` | the line with continuum many origins | S85 |

  Scaffold each with `--family lines-with-origins --hypothesis … --witness I=… --example "…" --pibase S… --book ''`.
  Name each by what its row covers: the first member's hypothesis is "finite and nontrivial", so it is the
  "Line with finitely many origins" (at least two), with the line with two origins as its example and alias.
- Family values (research §1.3; prefer the weakest conditions): T₁, first countable, separable, path
  connected, locally path connected, *Baire*, ¬pseudocompact (the coordinate is unbounded), ¬semiregular
  (every regular open set containing one origin contains all of them) — all [nontrivial]; second countable
  and σ-locally compact [countable]; paracompact and locally relatively compact [finite]; ¬locally relatively
  compact and ¬countably paracompact [infinite] (the origins form a closed discrete set inside the closure of
  every neighbourhood of an origin; for countable paracompactness, distinct i₀, i₁, … in I, the decreasing
  closed sets {0_{iₖ} : k ≥ n} with empty intersection, the closure of every open set containing one of them
  containing every origin, and the existing criterion); *locally compact*
  and *¬countable extent* [uncountable]. Check each member with `remaining <member>`.
- Results: T₁ and locally homeomorphic to ℝ but not Hausdorff (two origins have no disjoint neighbourhoods)
  (e); removing all origins but one gives a space homeomorphic to ℝ (m, optional).

## `circle-two-origins` (base; π-Base S209)

The circle with one point doubled. π-Base: it is homeomorphic to the one-point compactification of the line
with two origins; take that as the Lean type (`OnePoint (LineWithOrigins Bool)`, or the quotient of the
circle if you prefer, with the other description as a result). It is a **base** row (as a construction it
would need ten direct cells against eight). Values: T₁, compact (**m**), second countable, path connected,
locally path connected, *Baire* **e–m**; ¬semiregular **e**; ¬strongly connected **e** (a coordinate is a
nonconstant continuous real function). Result: the homeomorphism above (m).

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

`--check` clean for the three members and the circle, Wip clean, scratch generator check builds (watch the
binders: `I : Type u` with `Finite I`, `Nontrivial I` as instance binders, `Uncountable I`).

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
