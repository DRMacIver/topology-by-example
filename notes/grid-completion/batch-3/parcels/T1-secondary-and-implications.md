# Parcel T1: two secondary properties, four implications, two small theorems

Brief for one agent. Size: **medium** (two property records, five implication records, one general theorem, one
`forward_lean`; one medium proof, Dowker's). Depends on: nothing. **Starts at once.** Write the two property
records first (within the first hour): S2–S5 and S15 wait on them to record facts.

Read: `CLAUDE.md`; `content/README.md` ("Properties", "Main and secondary properties", "Theorems", "Side
conditions", "Lean"); `content/STYLE.md`; the existing general theorems `content/theorems/jones-lemma.md`,
`jones-lemma-countably-paracompact.md` and their Lean (`IsClosed.not_normal_of_continuum_le_mk`,
`IsClosed.not_countablyParacompactSpace_of_continuum_le_mk`); `countably-paracompact-decreasing-closed-sets`;
`perfectly-normal-iff-normal-closed-g-delta`; `open-extension-second-category`; research §2.

## 1. Secondary property `submetrizable` (π-Base P112)

A space is submetrizable if some metrizable topology on its set is coarser than its own. Lean (proposal):
`∃ t : TopologicalSpace X, ‹TopologicalSpace X› ≤ t ∧ @TopologicalSpace.MetrizableSpace X t` (Mathlib orders
topologies so that finer is smaller: check the direction with a test such as "the discrete topology on ℝ is
submetrizable"). Record `properties/submetrizable.md` with `role: secondary`, `cross_ids: {pi-base: P000112}`, forms,
definition. Implications:

| id (proposal) | statement | argument | π-Base |
|---|---|---|---|
| `submetrizable-implies-functionally-hausdorff` | submetrizable ⇒ functionally Hausdorff | x ↦ d(x, a) is continuous for the coarser metric, hence for the finer topology | T410's chain |
| (optional) `metrizable-implies-submetrizable` | metrizable ⇒ submetrizable | t = the topology itself | |

Used by 11 rows (research §1.3): the extensions of ℝ and the plane (S2, S3, S5).

## 2. Secondary property `closed-discrete-continuum` (π-Base P227) and Jones's lemma as implications

"Has a closed discrete subset of cardinality at least 𝔠". Lean (proposal): `∃ C : Set X, IsClosed C ∧
IsDiscrete C ∧ Cardinal.continuum ≤ Cardinal.mk C`, in the exact form the two existing Jones lemmas take (read their
hypotheses and state the property so that the implications are one-line applications). Record with `cross_ids:
{pi-base: P000227}`. Implications (kind `implication`, the existing Lean doing the work):

| id (proposal) | statement |
|---|---|
| `jones-lemma-implies-not-normal` | separable ∧ closed-discrete-continuum ⇒ ¬normal |
| `jones-lemma-implies-not-countably-paracompact` | separable ∧ closed-discrete-continuum ⇒ ¬countably paracompact |
| `closed-discrete-continuum-implies-not-countable-extent` | closed-discrete-continuum ⇒ ¬countable extent (the existing secondary `countable-extent`) |

Keep the two existing general theorems (pages cite them); say in your hand-back that the integrator may replace the
Niemytzki plane's two directly asserted values (¬normal, ¬countably paracompact) by the fact, if `remaining` then
shows them derived ("assert the minimal set"). Used by 8 rows of this batch.

## 3. Linearly orderable ∧ countably compact ⇒ sequentially compact (π-Base T488)

`linearly-orderable` is our secondary property (read its record for the Lean form). Argument: every sequence in a
linear order has a monotone subsequence; an increasing sequence in a countably compact linearly ordered space has an
accumulation point, which is its supremum, and it converges to it (order topology). Medium. Used by
`omega-one-plus-one-plus-reverse-omega` (S13); check `remaining` for existing rows whose sequential compactness is
asserted and would become derived (list them for the integrator).

## 4. Dowker: perfectly normal ⇒ countably paracompact

Our perfectly normal is unbundled (normal, closed sets Gδ). Argument: given decreasing closed F_n with empty
intersection, write F_n = ⋂_k W_{n,k} with W_{n,k} open and decreasing in k; G_n = ⋂_{i≤n} W_{i,n} is open, contains
F_n, and ⋂ G_n = ∅; shrink by normality to open G′_n ⊇ F_n with cl G′_n ⊆ G_n; conclude by the existing criterion
`countably-paracompact-decreasing-closed-sets`. Medium. It settles no cell of this batch that another derivation does
not, but it is the only implication between single main properties that π-Base proves and we lack (`remaining
--gaps`), so it completes the diagram. **Check the slice guards** (`content check` on a scratch copy): the
separation and merged studies' implications must still describe what the content entails; if a study's guard now
fails, the implication belongs in its basis or is out of its vocabulary — report.

## 5. The open extension of a space of second category is of second category, with no side condition

The record `open-extension-second-category` (`rule: iff-all`, condition `arg1.nonempty`) lacks `forward_lean`.
Prove `∀ X, ¬ IsMeagre (univ : Set X) → ¬ IsMeagre (univ : Set (OpenExtension X))` with no `Nonempty`
hypothesis (a space of second category is nonempty, so the existing iff applies), in exactly the shape the generator
expects for a `forward_lean` (read how `product-compact`'s `forward_lean: instance` and any named one are checked in
`Generated/ContentCheck.lean`). Stage a copy of the record with the field added under
`staging/theory/T1-secondary-and-implications/theorems/` and tell the integrator to replace the content record.

## 6. A general theorem: completely metrizable unions

`kind: general`: *a metrizable space that is the union of two completely metrizable subspaces is completely
metrizable.* Argument: in a completion of a compatible metric, each completely metrizable subspace is a Gδ
(Mathlib may have it: search for a lemma that a completely (pseudo)metrizable subspace of a metrizable space is Gδ,
e.g. around `IsGδ.isCompletelyMetrizableSpace` in `Mathlib/Topology/MetricSpace/Polish.lean`; prove it if absent), a
finite union of Gδ sets is Gδ, and a Gδ subset of a complete metric space is completely metrizable
(`IsGδ.isCompletelyMetrizableSpace` [ML]). Cited by S2 (discrete rational extension), S6 (rational tangent disc),
possibly S9. Small–medium.

## Working conditions (every theory parcel of batch 3)

- **No commits.** The coordinator commits. List every file you created or changed in your hand-back.
- **Records only under `staging/theory/<parcel>/`** (`properties/`, `theorems/`, `operators/`, and a
  `conditions.yaml` holding only entries to add), laid out as in `content/`. Never edit `content/`, `data/`, the
  generated Lean files, `lean/TopologyByExample.lean` or `lean/README.md`; what those need goes in your hand-back.
- **Lean only in your own `lean/TopologyByExample/Wip/<Name>.lean`** (module `TopologyByExample.Wip.<Name>`), with
  Mathlib's header (`Authors: David R. MacIver`) and the AI-disclosure paragraph at the end of the module docstring.
  **Build only your own modules**; never the whole library, never Mathlib from source. No errors, no warnings, no
  `sorry`, standard axioms only; Mathlib style and naming; every declaration documented.
- **Each theorem record** has `status: lean` and `lean:` a declaration whose statement has exactly the shape the
  generator writes for its kind (`content/README.md`, "Theorems" and "Lean": an implication takes the class
  hypotheses by instance search and the others explicitly, in order, then its side conditions; a transfer theorem's
  clauses are stated at the operator's Lean template; `forward_lean` as described there). π-Base `cross_ids` where
  π-Base proves the statement; prose proof in the body (`content/STYLE.md`); references in `references`. A new
  property record has every field `content/README.md` asks for (`role: secondary`, `forms`, `lean`, cross-ids,
  `lean_invariant` if cheap, a definition body).
- **Check your statements against our (unbundled) definitions**: π-Base may bundle separation axioms; a statement
  that is false for our property is reported, never forced. **Sources are claims, and so is this brief.**
- **Before handing back**: `uv run python -m topology_by_example.content check` still passes (staged theory is not
  loaded by it); run `uv run python -m topology_by_example.remaining --pibase <a source space that uses your theory>`
  and confirm the staged theorem is used; then **run the real generator on a scratch copy** with your staged records
  added and build it:

  ```sh
  tmp=$(mktemp -d)
  cp -R content "$tmp/content"
  cp staging/theory/<parcel>/theorems/*.md "$tmp/content/theorems/"   # and properties/, operators/
  uv run tools/gen_content_check.py --content "$tmp/content" \
      --output lean/TopologyByExample/Wip/Scratch<Parcel>.lean --slice-output "$tmp/SliceCheck.lean"
  # add after its imports:  public import TopologyByExample.Wip.<Name>
  (cd lean && lake build TopologyByExample.Wip.Scratch<Parcel>)
  rm lean/TopologyByExample/Wip/Scratch<Parcel>.lean
  ```

  The slice check must also still pass with your records added (`content check` on the scratch copy): a new
  implication between main properties can change what a study's theory guard sees.
- **Hand-back**: each record with its declaration; anything that differs from this brief and why; which rows of the
  batch use what.

## Done when

The records are staged, the Wip file builds clean, the scratch generator check builds, `content check` on the
scratch copy passes (slice guards included), and `remaining --pibase S000060` shows the pointed rational extension's
¬normal and ¬countably paracompact derived from the two facts.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
