# Parcel S14: the topologist's sine curves and the Warsaw circle

Brief for one agent. Size: **large** (four plane continua; one hard lemma shared by four rows, one medium
lemma shared by four rows). Depends on: nothing. **Starts at once.** Parcel S15 may cite your lemmas.

Read: `CLAUDE.md`; `content/README.md`; `content/STYLE.md`; `content/spaces/comb-space/` and
`lean/TopologyByExample/Spaces/CombSpace.lean` (the closest existing continuum: connected sets, a
non-path-connected deleted comb, a not locally connected proof); Mathlib `IsGδ.isCompletelyMetrizableSpace`,
`IsPreconnected.subset_closure`; research §1.3, §3.4.

## The rows (all base; named subtypes of `ℝ × ℝ` in `Wip/SineCurves.lean`, each a `def` with its instances)

Let G = {(x, sin(1/x)) : 0 < x ≤ 1}.

| id | π-Base / book | set |
|---|---|---|
| `topologists-sine-curve` | S113 / 116 | G ∪ {(0, 0)} |
| `closed-topologists-sine-curve` | S114 / 117 | G ∪ {0} × [−1, 1] |
| `extended-topologists-sine-curve` | S115 / 118 | the closed curve ∪ [0, 1] × {1} |
| `warsaw-circle` | S205 / – | the closed curve closed up by an arc, in π-Base's coordinates: ∪ {0} × [−2, 1] ∪ [0, 1] × {−2} ∪ {1} × [−2, sin 1] |

Check that the book's #116–#118 are these sets (the book text cache, `work/refs/steen-seebach-2e-text/`) before
giving `--book`; π-Base's variants of the Warsaw circle differ slightly (its description says so): use its
coordinates.

## The shared lemmas (you own them)

- **Not path connected** (hard): no path in the closed curve joins a point of G to a point of {0} × [−1, 1]
  (classical: at the first time t₀ the path reaches the segment, the x-coordinate tends to 0 from the right
  while sin(1/x) oscillates, contradicting continuity of the second coordinate). Gives ¬path connected for
  the sine curve and the closed sine curve; the Warsaw circle avoids it (path connected through the arc).
- **Not locally connected** (medium): small neighbourhoods of a point (0, y), |y| < 1, meet G in infinitely many
  arcs, and the component of the point in the neighbourhood is a piece of the segment. Gives ¬locally
  connected for all four.

## Values (proposed; check with `remaining`)

- `topologists-sine-curve`: completely metrizable (Gδ in ℝ²: **M**); σ-compact **e**; connected **e–m** (G is
  connected and the curve lies between G and its closure); ¬path connected (the lemma); ¬locally connected
  (the lemma); ¬weakly locally compact **m** (at (0, 0): the closure of a neighbourhood would contain points
  (0, y)); ¬totally path disconnected **e** (G contains an arc).
- `closed-topologists-sine-curve`: compact, completely metrizable **e**; connected; ¬path connected;
  ¬locally connected; ¬totally path disconnected.
- `extended-topologists-sine-curve`: compact, completely metrizable **e**; path connected **m** (through the top
  segment and the vertical segment); ¬locally connected (the lemma).
- `warsaw-circle`: compact, completely metrizable **e**; path connected **m** (through the arc); ¬locally
  connected (the lemma).

Results: the closure of the sine curve is the closed sine curve (e); the closed sine curve is connected but not
path connected (the row; state the lemma as a result about the two path components, m); the Warsaw circle is
path connected and not locally connected (the row; no result unless it says more; its shape theory: skip).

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

`--check` clean for the four rows, Wip clean, scratch generator check builds. If the path lemma stalls, hand
back with the cells listed; do not weaken them.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
