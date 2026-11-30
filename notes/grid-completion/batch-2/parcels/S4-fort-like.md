# Parcel S4: the fortissimo spaces (a new family) and the modified Fort space

Brief for one agent. Size: **medium** (a new type with its API, a family with one member and seven values, one
base row with seven values). Depends on: nothing (parcel T3's T643 is optional here). **Starts at once.**

Read: `CLAUDE.md`; `content/README.md` ("Families", "Adding a family or a member", "Values", "Results");
`content/STYLE.md`; the Fort family (`content/families/fort-spaces/`, `lean/TopologyByExample/Spaces/` and
`Operators/OnePoint.lean`) and the cocountable family as models; research §1.3, §3.2.

## The family `fortissimo-spaces` (new; you own `TopologyByExample.Fortissimo`)

- Space: a set X with one new point p; the points of X are isolated and the open neighbourhoods of p are the
  cocountable sets containing p (the one-point Lindelöfication of the discrete X). Lean: `Fortissimo X`
  (`Option X`-based, with `point`, the coercion, `isOpen_iff`, the neighbourhoods of p, mirroring
  `OpenExtension`'s API). File `Wip/Fortissimo.lean`.
- Scaffold: `uv run tools/new_space.py fortissimo-spaces --new-family --name "Fortissimo spaces" --parameters "a set $X$"`;
  binders `(X : Type u)`, space `TopologyByExample.Fortissimo X`; condition
  `{id: uncountable, statement: "$X$ is uncountable", lean: Uncountable X, property: "~countable"}`. The
  description says that for countable X the space is discrete.
- Member: `uv run tools/new_space.py fortissimo-uncountable --family fortissimo-spaces --hypothesis uncountable --witness X=ℝ --example "the real line with one point added" --pibase S000022 --book 25`,
  then add S155 and S157 to its π-Base cross-ids after `remaining --pibase S000155` / `S000157` agree with
  the row (they should: the three sizes 𝔠, ℵ₁, ℵ₂ have one row). Name "Fortissimo space on an uncountable
  set"; `example_name` "the fortissimo space on $\mathbb{R}$".
- Family values, all `when: [uncountable]` (research §1.3): *almost discrete* **e**; *anticompact* **e** (an
  infinite set contains a countably infinite set of isolated points, closed because its complement is a
  cocountable neighbourhood of p); Lindelöf **e**; zero-dimensional **e** (cocountable neighbourhoods of p
  are clopen); ¬countable chain condition **e**; ¬extremally disconnected **e** (two disjoint uncountable
  sets A, B: the closure of A is A ∪ {p}, not open); ¬countable (restating the condition). ¬first countable
  follows from T643 if T3 lands; otherwise add it **e** (a countable family of cocountable sets has a
  cocountable intersection, which is not {p}).
- Results: compact sets are finite; a sequence converges to p only if it is eventually p; every countable
  subset of X is closed and discrete.

## `modified-fort` (base)

ℝ ∪ {∞₁, ∞₂}: points of ℝ isolated, each ∞ᵢ with the cofinite sets containing it as neighbourhoods (book
#27, π-Base S24 on ℝ). Lean: `Wip/ModifiedFort.lean`, a type `ModifiedFort X` over a set X (row at X = ℝ; the
book's is any infinite set, but countable and uncountable differ on first countability: keep the row at ℝ
and say in the description that it stands for uncountable X). Scaffold with `--pibase S000024 --book 27`.
Values: compact **e**; totally disconnected **e** (points of ℝ are clopen; the two special points are
separated in the subspace they form); scattered **e**; *Fréchet–Urysohn* **e–m** (an injective sequence
converges to both special points); ¬first countable **e**; ¬countable chain condition **e**; ¬semiregular
**e** (every regular open set containing ∞₁ contains ∞₂); ¬extremally disconnected **e**. Results: T₁, not
Hausdorff, and each ∞ᵢ with ℝ is the uncountable Fort space (link `fort-uncountable`).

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

`--check` clean for both rows (the member with its staged family), Wip clean, scratch generator check
builds; S155/S157 comparison reported.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
