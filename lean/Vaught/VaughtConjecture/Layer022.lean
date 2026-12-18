/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.Data.Finset.Max
public import Mathlib.Order.Interval.Finset.Nat
public import VaughtConjecture.Layer003
public import VaughtConjecture.Layer008
public import VaughtConjecture.Layer009
public import VaughtConjecture.Layer010
public import VaughtConjecture.Layer011

/-!
# `VaughtConjecture.Layer022`

DAG-level consolidated bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.Repair
section _Consolidated_001

/-! # The repair algebra (#42): cutoff-flatten + band-cap on stage types

The kernel of the preferred construction (#42): the **homogeneous repair** of a stage
type at a limit cutoff `α` — cutoff-flatten the high tail, then install one
construction-chosen high value per grade — with every semantic obligation REPROVED, not
assumed:

* a **repair band** (`RepairBand`): the suppressor `g : ℕ → ExtOrd`, antitone,
  self-visible at each grade, high (`≥ α`), stage-bounded;
* the repair of one label (`repairLabel`): `p̂ d = min (truncExt α (p d)) (g (grade d))`
  — ordinary (below-cutoff) labels are untouched (`repairLabel_of_lt`), every high label
  receives exactly the band value of its grade (`repairLabel_of_ge`);
* the repaired stage type (`repairType`): a genuine `S β N` — orderliness, locality and
  availability are reproved by construction.  Locality composes the ambient row
  transform with the compiled strict-truncation closure (`TransformsTo.truncExt_target`)
  and absorbs the band caps into the suppressor (`min`-shuffling; the cap's
  self-visibility survives at every threshold because the band is antitone);
* **restriction commutes with the repair** (`typeMap_repairType`; the coface instance
  `isCoface_repairType` lives in `Knight/RepairConsumers.lean`): restriction preserves grades,
      so repairing then restricting is
  restricting then repairing — on the nose;
* **reduction is invariant under the repair** (`reduceType_repairType`): the repair
  happens strictly above the cutoff, so the source reduction of the repaired block IS
  that of the unrepaired one;
* **the repair is confined to the source-`⊤` cells** (`repairType_confined`, with its
  projection lemmas): at every cell where the source reduction shows a proper label the
  repaired and unrepaired blocks agree exactly; at the source-`⊤` cells both are high.
  The general two-block form (`residue_confined_to_source_top`: any two blocks
  cutoff-pinned to the same source witness agree at every source-proper cell) lives in
  `Knight/RepairConsumers.lean` — cell transport (`SemScheme.castCell`) enters the
  library at the model layer, while here the two blocks share their scheme
  definitionally.

## Provenance

Extracted from the #42 experiment stack (PRs #154/#157/#158; experimental stack
modules `SpliceFalsify.lean`, `BandSelection.lean`, `RepairedExtension.lean`):
the self-visibility helpers (`SelfVis`, `selfVis_min`, `selfVis_mono`) from #154, the
cutoff arithmetic from #157 (its general residue-confinement theorem sits in
`Knight/RepairConsumers.lean`), the repair algebra itself from #158.  The universal splice
(`SelectedBlockSplice`) was REFUTED in #154
(`selectedBlockSplice_false`) and is NOT landed; likewise the falsification
configurations and the dropped `BandCoherent` machinery stay on the experimental
branches.

## Boundary (what this module does NOT claim)

This is the homogeneous repair algebra only — and provably nothing more: the fixed-band
no-go is COMPILED (#160, `no_fixed_band` / `banded_master_impossible`): no `IsModel` at
`α + ω` is globally banded by ONE fixed `RepairBand`, so a fair recursion carrying a
single total band across all steps cannot exist.  **`RepairBand` is LOCAL repair
algebra — per-step, per-block — never fair-recursion state.**  The paired-shadow state
(`PairedShadow`) and the iterable successor step (`exists_repairedAmbientExtension`),
which fix one total band across steps, accordingly remain on the experimental branch
`e5/repaired-extension` and are ruled out as stated; no iterable construction step and
no global recursion invariant are claimed here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Value ExtOrd

variable {α β : Ordinal.{0}}

/-! ### Cutoff arithmetic (from #157) -/

/-- Truncation fixes the labels below the cutoff. -/
theorem truncExt_eq_self_of_lt {x : ExtOrd} (hx : x < ofOrd α) :
    truncExt α x = x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨ξ, rfl⟩
  · exact truncExt_bot α
  · exact absurd hx not_top_lt
  · exact truncExt_ofOrd_of_lt (ofOrd_lt_ofOrd.mp hx)

/-- A label whose truncation is proper IS its truncation. -/
theorem eq_of_truncExt_eq {x c : ExtOrd} (hc : c ≠ ⊤)
    (h : truncExt α x = c) : x = c := by
  by_cases hx : ofOrd α ≤ x
  · exact absurd (h.symm.trans (truncExt_eq_top_of_ge hx)) hc
  · rwa [truncExt_eq_self_of_lt (not_le.mp hx)] at h

/-- A label whose truncation is `∞` is high. -/
theorem le_of_truncExt_eq_top {x : ExtOrd}
    (h : truncExt α x = ⊤) : ofOrd α ≤ x := by
  by_contra hx
  rw [truncExt_eq_self_of_lt (not_le.mp hx)] at h
  exact absurd (h ▸ not_le.mp hx) not_top_lt

/-! ### The repair band -/

/-- A **repair band** from the cutoff `α` into stage `β`: the construction-chosen
suppressor prescribing ONE repaired high value per grade.  Antitone and self-visible are
the suppressor clauses of `TransformsTo`; `high` confines the repair to the high tail
(low labels are never touched, and repaired cells stay high); `bound` keeps the repaired
labels strictly bounded at stage `β`. -/
structure RepairBand (α β : Ordinal.{0}) where
  /-- The repaired high value at each grade. -/
  g : ℕ → ExtOrd
  /-- The band is antitone in the grade (suppressor clause 1, in `≤` form). -/
  antitone : ∀ {k m : ℕ}, k ≤ m → g m ≤ g k
  /-- Each band value is self-visible at its grade (suppressor clause 2). -/
  selfvis : ∀ k, extVisibilityReplace (g k) k k = g k
  /-- Band values are high: the repair never reaches below the cutoff. -/
  high : ∀ k, ofOrd α ≤ g k
  /-- Band values are strictly bounded at stage `β`. -/
  bound : ∀ k, g k < ofOrd β ∨ g k = ⊤

/-- The trivial band: every high cell is retuned to `⊤` (the lifted regime's repair). -/
noncomputable def RepairBand.top (α β : Ordinal.{0}) : RepairBand α β where
  g _ := ⊤
  antitone _ := le_rfl
  selfvis k := extVisibilityReplace_top k k
  high _ := le_top
  bound _ := Or.inr rfl

/-! ### The repair on one label -/

/-- **The concrete repair of one label**: cutoff-flatten, then band-cap — `min (truncExt α
x) (b.g k)`.  Fixes every label `< α` and sends every label `≥ α` to `b.g k`. -/
noncomputable def repairLabel (b : RepairBand α β) (k : ℕ) (x : ExtOrd) : ExtOrd :=
  min (truncExt α x) (b.g k)

/-- Ordinary (below-cutoff) labels are untouched. -/
theorem repairLabel_of_lt (b : RepairBand α β) {x : ExtOrd} (hx : x < ofOrd α) (k : ℕ) :
    repairLabel b k x = x := by
  rw [repairLabel, truncExt_eq_self_of_lt hx]
  exact min_eq_left (hx.le.trans (b.high k))

/-- High labels are retuned to the band value of their grade. -/
theorem repairLabel_of_ge (b : RepairBand α β) {x : ExtOrd} (hx : ofOrd α ≤ x) (k : ℕ) :
    repairLabel b k x = b.g k := by
  rw [repairLabel, truncExt_eq_top_of_ge hx]
  exact min_eq_right le_top

/-- The repair keeps high labels high. -/
theorem repairLabel_high (b : RepairBand α β) {x : ExtOrd} (hx : ofOrd α ≤ x) (k : ℕ) :
    ofOrd α ≤ repairLabel b k x := by
  rw [repairLabel_of_ge b hx k]; exact b.high k

/-- The repair does not move the cutoff truncation: reduction is invariant. -/
theorem truncExt_repairLabel (b : RepairBand α β) (k : ℕ) (x : ExtOrd) :
    truncExt α (repairLabel b k x) = truncExt α x := by
  rcases lt_or_ge x (ofOrd α) with hx | hx
  · rw [repairLabel_of_lt b hx k]
  · rw [repairLabel_of_ge b hx k, truncExt_eq_top_of_ge (b.high k),
      truncExt_eq_top_of_ge hx]

/-- The repaired label is strictly bounded at stage `β`. -/
theorem repairLabel_bound (b : RepairBand α β) (hαβ : α ≤ β) (k : ℕ) (x : ExtOrd) :
    repairLabel b k x < ofOrd β ∨ repairLabel b k x = ⊤ := by
  rcases le_total (truncExt α x) (b.g k) with hmin | hmin
  · rw [repairLabel, min_eq_left hmin]
    rcases truncExt_bound α x with hlt | htop
    · exact Or.inl (hlt.trans_le (ofOrd_le_ofOrd.mpr hαβ))
    · exact Or.inr htop
  · rw [repairLabel, min_eq_right hmin]; exact b.bound k

/-- The repair preserves self-visibility at the grade (orderliness transports). -/
theorem repairLabel_selfvis (b : RepairBand α β) {k : ℕ} {x : ExtOrd}
    (hx : extVisibilityReplace x k k = x) :
    extVisibilityReplace (repairLabel b k x) k k = repairLabel b k x := by
  rcases le_total (truncExt α x) (b.g k) with hmin | hmin
  · rw [repairLabel, min_eq_left hmin]
    exact truncExt_preserves_selfVis α x k hx
  · rw [repairLabel, min_eq_right hmin]; exact b.selfvis k

/-- The repair is monotone in the label (availability transports). -/
theorem repairLabel_mono (b : RepairBand α β) (k : ℕ) {x y : ExtOrd} (hxy : x ≤ y) :
    repairLabel b k x ≤ repairLabel b k y :=
  min_le_min (truncExt_mono α hxy) le_rfl

/-! ### The repaired stage type

The repair of a whole block, with `RespectsSemantics` REPROVED — the sufficiency
obligation discharged by construction: locality composes the ambient row transform with
the compiled strict-truncation closure (`TransformsTo.truncExt_target`) and absorbs the
band caps into the suppressor. -/

variable {N : ℕ}

/-- **The repaired block**: same domain with its associated semantics (the repair retunes
labels only), every label repaired at its own grade.  A genuine stage type: orderliness,
locality and availability are reproved, not assumed. -/
noncomputable def repairType (hα : Order.IsSuccLimit α) (hαβ : α ≤ β) (b : RepairBand α β)
    (Q : S β N) : S β N where
  scheme := Q.scheme
  label d := repairLabel b (Q.scheme.scheme.grade d) (Q.label d)
  label_bound d := repairLabel_bound b hαβ _ _
  respects :=
    { orderly := fun d => (repairLabel_selfvis b (Q.respects.orderly d).symm).symm
      locality := fun Sig => by
        obtain ⟨g₁, σ₁, hdec, hvis, hbot, hmono, hcl5, heq⟩ :=
          (Q.respects.locality Sig).truncExt_target hα
        -- suppressor clause 2: self-visibility of the capped suppressor at EVERY
        -- threshold (above the grade of `Sig` the antitone band collapses the cap)
        have hG2 : ∀ k : ℕ,
            min (g₁ k) (min (b.g k) (b.g (Q.scheme.scheme.grade Sig))) =
              extVisibilityReplace
                (min (g₁ k) (min (b.g k) (b.g (Q.scheme.scheme.grade Sig)))) k k := by
          intro k
          rcases le_total k (Q.scheme.scheme.grade Sig) with hk | hk
          · exact (selfVis_min ((hvis k).symm)
              (selfVis_min (b.selfvis k)
                (selfVis_mono (b.selfvis _) hk))).symm
          · rw [min_eq_left (b.antitone hk)]
            exact (selfVis_min ((hvis k).symm) (b.selfvis k)).symm
        refine ⟨fun k => min (g₁ k) (min (b.g k) (b.g (Q.scheme.scheme.grade Sig))), σ₁,
          fun n m hnm => min_le_min (hdec n m hnm) (min_le_min (b.antitone hnm.le) le_rfl),
          hG2, hbot, hmono,
          fun x k hle i hik => hcl5 x k (hle.trans (min_le_left _ _)) i hik, ?_⟩
        -- the transformation equation: pure `min`-shuffling around the compiled
        -- truncated equation
        intro d
        have h1 : truncExt α (min (Q.label d.1) (Q.label Sig)) =
            min (σ₁ (Q.scheme.rows.E Sig d)) (g₁ (Q.scheme.scheme.grade d.1)) := heq d
        change min (min (truncExt α (Q.label d.1)) (b.g (Q.scheme.scheme.grade d.1)))
              (min (truncExt α (Q.label Sig)) (b.g (Q.scheme.scheme.grade Sig))) =
            min (σ₁ (Q.scheme.rows.E Sig d))
              (min (g₁ (Q.scheme.scheme.grade d.1))
                (min (b.g (Q.scheme.scheme.grade d.1)) (b.g (Q.scheme.scheme.grade Sig))))
        rw [min_min_min_comm, ← truncExt_min, h1, min_assoc]
      availability := fun Sig Xi₀ hsub hgr => by
        obtain ⟨Xi, hcell, hle⟩ := Q.respects.availability Sig Xi₀ hsub hgr
        refine ⟨Xi, hcell, ?_⟩
        have hgr' : Q.scheme.scheme.grade Sig = Q.scheme.scheme.grade Xi :=
          hgr.trans (congrArg Prod.snd hcell).symm
        change repairLabel b (Q.scheme.scheme.grade Sig) (Q.label Sig) ≤
          repairLabel b (Q.scheme.scheme.grade Xi) (Q.label Xi)
        rw [← hgr']
        exact repairLabel_mono b _ hle }

@[simp] theorem repairType_scheme (hα : Order.IsSuccLimit α) (hαβ : α ≤ β)
    (b : RepairBand α β) (Q : S β N) : (repairType hα hαβ b Q).scheme = Q.scheme := rfl

@[simp] theorem repairType_label (hα : Order.IsSuccLimit α) (hαβ : α ≤ β)
    (b : RepairBand α β) (Q : S β N) (d : Cell Q.scheme.scheme) :
    (repairType hα hαβ b Q).label d =
      repairLabel b (Q.scheme.scheme.grade d) (Q.label d) := rfl

/-! ### The repair commutes with restriction and is invisible to reduction -/

/-- **Restriction commutes with the repair**: restriction preserves grades
(`grade_restrictFace` is `rfl`), so repairing then restricting is restricting then
repairing — on the nose. -/
theorem typeMap_repairType (hα : Order.IsSuccLimit α) (hαβ : α ≤ β) (b : RepairBand α β)
    {N k : ℕ} (f : Fin k ↪ Fin N) {Q : S β N} {blk : S β k}
    (h : typeMap f Q = some blk) :
    typeMap f (repairType hα hαβ b Q) = some (repairType hα hαβ b blk) := by
  have hr : Finset.univ.image f ∈ Q.scheme.scheme.plan :=
    (typeMap_isSome_iff f Q).mp (by rw [h]; rfl)
  rw [typeMap_eq_some f Q hr] at h
  obtain rfl := (Option.some.inj h).symm
  rw [typeMap_eq_some f (repairType hα hαβ b Q) hr]
  exact congrArg some (StageType.ext rfl (heq_of_eq (funext fun i => rfl)))

/-- **Reduction is invariant under the repair**: the repair happens strictly above the
cutoff, so the source reduction of the repaired block IS that of the unrepaired one. -/
theorem reduceType_repairType (hα : Order.IsSuccLimit α) (hαβ : α ≤ β)
    (b : RepairBand α β) (Q : S β N) :
    reduceType hα hαβ (repairType hα hαβ b Q) = reduceType hα hαβ Q :=
  StageType.ext rfl (heq_of_eq (funext fun d => truncExt_repairLabel b _ (Q.label d)))

/-! ### The confinement of the repair -/

/-- **The repair is confined to the source-`⊤` cells**: at every cell where the source
reduction shows a proper label the repaired and unrepaired blocks agree exactly; at the
source-`⊤` cells both are high.  (The general two-block form — any two blocks
cutoff-pinned to the same source witness, `residue_confined_to_source_top` — lives in
`Knight/RepairConsumers.lean`; here the schemes are shared definitionally.) -/
theorem repairType_confined (hα : Order.IsSuccLimit α) (hαβ : α ≤ β) (b : RepairBand α β)
    (Q : S β N) :
    ∀ Θ : Cell Q.scheme.scheme,
      ((reduceType hα hαβ Q).label Θ ≠ ⊤ →
        (repairType hα hαβ b Q).label Θ = Q.label Θ) ∧
      ((reduceType hα hαβ Q).label Θ = ⊤ →
        ofOrd α ≤ (repairType hα hαβ b Q).label Θ ∧ ofOrd α ≤ Q.label Θ) := by
  intro Θ
  constructor
  · intro htop
    have hlt : Q.label Θ < ofOrd α := by
      by_contra hx
      exact htop (truncExt_eq_top_of_ge (not_lt.mp hx))
    exact repairLabel_of_lt b hlt _
  · intro htop
    have hge : ofOrd α ≤ Q.label Θ := le_of_truncExt_eq_top htop
    exact ⟨repairLabel_high b hge _, hge⟩

/-- Projection: at a source-proper cell the repair changes nothing. -/
theorem repairType_label_of_source_ne_top (hα : Order.IsSuccLimit α) (hαβ : α ≤ β)
    (b : RepairBand α β) (Q : S β N) {Θ : Cell Q.scheme.scheme}
    (hΘ : (reduceType hα hαβ Q).label Θ ≠ ⊤) :
    (repairType hα hαβ b Q).label Θ = Q.label Θ :=
  (repairType_confined hα hαβ b Q Θ).1 hΘ

/-- Projection: at a source-`⊤` cell the repaired label is high. -/
theorem repairType_label_high_of_source_top (hα : Order.IsSuccLimit α) (hαβ : α ≤ β)
    (b : RepairBand α β) (Q : S β N) {Θ : Cell Q.scheme.scheme}
    (hΘ : (reduceType hα hαβ Q).label Θ = ⊤) :
    ofOrd α ≤ (repairType hα hαβ b Q).label Θ :=
  ((repairType_confined hα hαβ b Q Θ).2 hΘ).1

/-- Projection: at a source-`⊤` cell the unrepaired label was already high. -/
theorem label_high_of_source_top (hα : Order.IsSuccLimit α) (hαβ : α ≤ β)
    (b : RepairBand α β) (Q : S β N) {Θ : Cell Q.scheme.scheme}
    (hΘ : (reduceType hα hαβ Q).label Θ = ⊤) :
    ofOrd α ≤ Q.label Θ :=
  ((repairType_confined hα hαβ b Q Θ).2 hΘ).2

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.CountedRecoding
section _Consolidated_002

/-! # The counted recoding of a finite row at a target grade

**The one-step interface of construction-time sharp coding.**  Given a finite set `S` of ordinal
values (the nonbottom values of a row), a cap `γ` self-visible at the target grade `l ≥ 1` and
dominating `S`, this module codes each `v ∈ S` at grade `l` and builds the decoder `σ` that is
the Def. 2.3.9 shifter of the clause-4 witness `G ⇒ (F ↾ dom G) ∧ F(G)` of Knight's stacks
(Def. 4.3.5): `transformsTo_of_shift` is the packaged `TransformsTo` witness with the step
suppressor at a cap `ρ` up to grade `l`.

**Why the code has this shape.**  Def. 2.3.9 clause 5 is unguarded: for every `α` with
`σ α ≤ g k` and every `i ≤ k`, `σ (α ⊔⁺_k i) = σ α ⊔⁺_k i`.  At `k = l` this forces the decoder,
on the code block hosting a value `v`, to be `j ↦ v ⊔⁺_l (min j l)`; so the code must carry `v`'s
finite part up to `l`, values of one `ω`-block with finite part `≤ l` share a code block, and a
value with larger finite part needs its own constant block.  (A value-counted code `ω·cnt v + l`
with a block-constant decoder fails clause 5 exactly on values whose finite part is below `l`,
which every row with cells of grade `< l` contains.)  Hence:

* the **key** of `v = lp + fp` is `lp` if `fp ≤ l`, else `v` (`keyOrd`);
* the **block** of `v` is the number of keys of `S` at most its key (`blockOf`) — a count, so
  no enumeration is chosen;
* the **code** is `ω·blockOf v + min (fp v) l` (`code`): coded at `l` (`code_isCoded`),
  self-visible at every cell grade `a ≤ fp v`, `a ≤ l` (`code_selfVis`);
* the **decoder** `shift`: on the block of an `ω`-block key `κ`, `j ↦ κ + min j l`; on the block
  of a large key, constantly that key; `⊥` on block `0`; `γ` on every block past the last key;
  `⊥ ↦ ⊥`, `⊤ ↦ γ`.

**Proved**: `shift_mono` (across blocks a key's block never reaches the next key,
`key_add_le_next`, through the block-key bijection `exists_key_of_block`), `shift_code` (exact
decoding), `shift_capCode` (the cap code `ω·(|keys| + 1) + l` decodes to `γ`),
`shift_evr_of_le` (clause 5 for every `k ≤ l`, unguarded) and `shift_evr_of_bot` (for `k > l`
under `σ α = ⊥`), and `transformsTo_of_shift`.

**Integration notes.**  Positive cell grades come from graded-plan membership
(`CellScheme.grade_pos`), and coded labels are never `⊤` (`IsCodedLabel.ne_top`); neither is a
construction hypothesis.  The value set fed to the recoding is the **primitive** lower-grade
range of
the row (its nonbottom values at proper cells of grade at most the target), and nothing else:
auxiliary cap values must not enter it, since they would change the key count; and the derived
directed values a recursive construction introduces should need no keys of their own, because
each should lie in the decoder image of an already represented lower-stratum value.  That
decoder-image invariant is **proved at three levels** (`Knight/ThreeLevelFragment.lean`,
`Core3.rho1_eq_dec2_rho`); an arbitrary-depth recursion must preserve it level by level — it is
not yet a compiled general theorem.

Construction-private (not root-exported).  Reviewer scout (2026-09-05), graduated: the algebra
has passed unguarded clause 5 above grade one and the `3 → 2 → 1` coherence triangle
(`Knight/RecodingTriangle.lean`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-! ## Value lemmas -/

/-- The block index `α / ω`. -/
noncomputable def blockIdx (α : Ordinal.{0}) : Ordinal.{0} := α / Ordinal.omega0

theorem blockIdx_mul_add (t : ℕ) (j : ℕ) : blockIdx (Ordinal.omega0 * t + j) = t := by
  unfold blockIdx
  rw [Ordinal.mul_add_div _ Ordinal.omega0_ne_zero,
    Ordinal.div_eq_zero_of_lt (Ordinal.natCast_lt_omega0 j), add_zero]

theorem blockIdx_mono {α β : Ordinal.{0}} (h : α ≤ β) : blockIdx α ≤ blockIdx β := by
  unfold blockIdx
  exact (Ordinal.mul_le_iff_le_div Ordinal.omega0_ne_zero).mp
    ((Ordinal.mul_div_le α Ordinal.omega0).trans h)

theorem limitPart_eq_mul_blockIdx (α : Ordinal.{0}) :
    limitPart α = Ordinal.omega0 * blockIdx α := rfl

theorem blockIdx_visibilityReplace (α : Ordinal.{0}) (k i : ℕ) :
    blockIdx (visibilityReplace α k i) = blockIdx α := by
  unfold visibilityReplace
  split_ifs with h
  · unfold ordinalReplace
    rw [limitPart_eq_mul_blockIdx]
    unfold blockIdx
    rw [Ordinal.mul_add_div _ Ordinal.omega0_ne_zero,
      Ordinal.div_eq_zero_of_lt (Ordinal.natCast_lt_omega0 i), add_zero]
  · rfl

theorem finitePart_visibilityReplace (α : Ordinal.{0}) (k i : ℕ) :
    finitePart (visibilityReplace α k i) = if finitePart α < k then i else finitePart α := by
  unfold visibilityReplace
  split_ifs with h
  · unfold ordinalReplace; exact finitePart_limitPart_add_nat _ _
  · rfl

theorem limitPart_mul_nat (t : ℕ) : limitPart (Ordinal.omega0 * t) = Ordinal.omega0 * t := by
  unfold limitPart
  rw [Ordinal.mul_div_cancel _ Ordinal.omega0_ne_zero]

theorem finitePart_mul_add (t j : ℕ) : finitePart (Ordinal.omega0 * t + j) = j := by
  have := finitePart_limitPart_add_nat (Ordinal.omega0 * t) j
  rwa [limitPart_mul_nat] at this

theorem limitPart_mul_add (t j : ℕ) : limitPart (Ordinal.omega0 * t + j) = Ordinal.omega0 * t := by
  have := limitPart_limitPart_add_nat (Ordinal.omega0 * t) j
  rwa [limitPart_mul_nat] at this

theorem selfVis_ofOrd_iff {α : Ordinal.{0}} {k : ℕ} : SelfVis k (ofOrd α) ↔ k ≤ finitePart α := by
  unfold SelfVis
  rw [extVisibilityReplace_ofOrd, ofOrd_inj]
  unfold visibilityReplace
  constructor
  · intro h
    by_contra hlt
    rw [ite_eq_left (not_le.mp hlt)] at h
    unfold ordinalReplace at h
    have := congrArg finitePart h
    rw [finitePart_limitPart_add_nat] at this
    omega
  · intro h
    rw [ite_eq_right (not_lt.mpr h)]

/-- The limit part of a limit part is itself. -/
theorem limitPart_idem (α : Ordinal.{0}) : limitPart (limitPart α) = limitPart α := by
  have := limitPart_limitPart_add_nat α 0
  simpa only [Nat.cast_zero, add_zero] using this

/-- Two ordinals with the same limit part compare by their finite parts. -/
theorem le_of_finitePart_le {α β : Ordinal.{0}} (hl : limitPart α = limitPart β)
    (hf : finitePart α ≤ finitePart β) : α ≤ β := by
  rw [← limitPart_add_finitePart α, ← limitPart_add_finitePart β, hl]
  exact add_le_add le_rfl (by exact_mod_cast hf)

/-- A larger limit part dominates any finite offset. -/
theorem limitPart_add_nat_le_of_lt {α β : Ordinal.{0}} (h : limitPart α < limitPart β) (j : ℕ) :
    limitPart α + j ≤ limitPart β := by
  rw [limitPart_eq_mul_blockIdx, limitPart_eq_mul_blockIdx] at *
  have hb : blockIdx α < blockIdx β := by
    by_contra hle
    exact absurd h (not_lt.mpr (by gcongr; exact not_lt.mp hle))
  calc Ordinal.omega0 * blockIdx α + j ≤ Ordinal.omega0 * blockIdx α + Ordinal.omega0 :=
        add_le_add le_rfl (Ordinal.natCast_lt_omega0 j).le
    _ = Ordinal.omega0 * (blockIdx α + 1) := by rw [mul_add, mul_one]
    _ ≤ Ordinal.omega0 * blockIdx β := by gcongr; exact Order.add_one_le_of_lt hb

/-! ## Keys, blocks, codes -/

section Recoding

variable (l : ℕ) (S : Finset Ordinal.{0}) (γ : ExtOrd)

/-- The key of a value: its `ω`-block when the finite part is `≤ l`, itself otherwise. -/
noncomputable def keyOrd (v : Ordinal.{0}) : Ordinal.{0} :=
  if finitePart v ≤ l then limitPart v else v

theorem keyOrd_le (v : Ordinal.{0}) : keyOrd l v ≤ v := by
  unfold keyOrd; split_ifs
  · exact limitPart_le v
  · exact le_rfl

theorem limitPart_keyOrd (v : Ordinal.{0}) : limitPart (keyOrd l v) = limitPart v := by
  unfold keyOrd; split_ifs
  · exact limitPart_idem v
  · rfl

/-- A key is an `ω`-block key (finite part `0`) or a large value (finite part `> l`). -/
theorem finitePart_keyOrd (v : Ordinal.{0}) :
    finitePart (keyOrd l v) = 0 ∨ l < finitePart (keyOrd l v) := by
  unfold keyOrd; split_ifs with h
  · exact Or.inl (finitePart_limitPart v)
  · exact Or.inr (not_le.mp h)

/-- The key set of the row. -/
noncomputable def keys : Finset Ordinal.{0} := S.image (keyOrd l)

/-- The block of a key: the number of keys at most it. -/
noncomputable def blockOfKey (κ : Ordinal.{0}) : ℕ := ((keys l S).filter fun κ' => κ' ≤ κ).card

/-- The block of a value. -/
noncomputable def blockOf (v : Ordinal.{0}) : ℕ := blockOfKey l S (keyOrd l v)

theorem blockOfKey_le (κ : Ordinal.{0}) : blockOfKey l S κ ≤ (keys l S).card :=
  Finset.card_le_card (Finset.filter_subset _ _)

theorem blockOfKey_mono {κ κ' : Ordinal.{0}} (h : κ ≤ κ')
    : blockOfKey l S κ ≤ blockOfKey l S κ' := by
  apply Finset.card_le_card
  intro x hx
  rw [Finset.mem_filter] at hx ⊢
  exact ⟨hx.1, hx.2.trans h⟩

theorem blockOfKey_lt {κ κ' : Ordinal.{0}} (hκ' : κ' ∈ keys l S) (h : κ < κ') :
    blockOfKey l S κ < blockOfKey l S κ' := by
  apply Finset.card_lt_card
  refine ⟨fun x hx => ?_, fun hsub => ?_⟩
  · rw [Finset.mem_filter] at hx ⊢; exact ⟨hx.1, hx.2.trans h.le⟩
  · have := hsub (Finset.mem_filter.mpr ⟨hκ', le_rfl⟩)
    exact absurd (Finset.mem_filter.mp this).2 (not_le.mpr h)

theorem blockOfKey_pos {κ : Ordinal.{0}} (hκ : κ ∈ keys l S) : 0 < blockOfKey l S κ :=
  Finset.card_pos.mpr ⟨κ, Finset.mem_filter.mpr ⟨hκ, le_rfl⟩⟩

theorem keyOrd_mem_keys {v : Ordinal.{0}} (hv : v ∈ S) : keyOrd l v ∈ keys l S :=
  Finset.mem_image.mpr ⟨v, hv, rfl⟩

/-- **The code** of a value: `ω·block + min (fp v) l`. -/
noncomputable def code (v : Ordinal.{0}) : Ordinal.{0} :=
  Ordinal.omega0 * (blockOf l S v : ℕ) + (min (finitePart v) l : ℕ)

theorem code_isCoded (v : Ordinal.{0}) : IsCodedLabel l (ofOrd (code l S v)) :=
  Or.inr ⟨blockOf l S v, min (finitePart v) l, by omega, rfl⟩

theorem code_selfVis {v : Ordinal.{0}} {a : ℕ} (ha : a ≤ finitePart v) (hal : a ≤ l) :
    SelfVis a (ofOrd (code l S v)) := by
  rw [selfVis_ofOrd_iff]
  unfold code
  rw [finitePart_mul_add]
  exact le_min ha hal

/-- The cap code: one block past every key, finite part `l`. -/
noncomputable def capCode : Ordinal.{0} := Ordinal.omega0 * (((keys l S).card + 1 : ℕ)
    : Ordinal) + l

theorem capCode_selfVis : SelfVis l (ofOrd (capCode l S)) := by
  rw [selfVis_ofOrd_iff]; unfold capCode; rw [finitePart_mul_add]

theorem capCode_isCoded : IsCodedLabel l (ofOrd (capCode l S)) :=
  Or.inr ⟨(keys l S).card + 1, l, by omega, rfl⟩

theorem code_le_capCode (v : Ordinal.{0}) : code l S v ≤ capCode l S := by
  unfold code capCode
  have h1 : (blockOf l S v : Ordinal) ≤ (((keys l S).card + 1 : ℕ) : Ordinal) := by
    exact_mod_cast (by have := blockOfKey_le l S (keyOrd l v); unfold blockOf; omega :
      blockOf l S v ≤ (keys l S).card + 1)
  have h2 : ((min (finitePart v) l : ℕ) : Ordinal) ≤ (l : Ordinal) := by
    exact_mod_cast min_le_right _ _
  calc Ordinal.omega0 * (blockOf l S v : ℕ) + (min (finitePart v) l : ℕ)
      ≤ Ordinal.omega0 * (blockOf l S v : ℕ) + (l : Ordinal) := add_le_add le_rfl h2
    _ ≤ Ordinal.omega0 * (((keys l S).card + 1 : ℕ) : Ordinal) + l := by gcongr

/-! ## The decoder -/

/-- The key hosted on block `t`: the largest key with block `≤ t` (`⊥` if none). -/
noncomputable def keyAt (t : Ordinal.{0}) : WithBot Ordinal.{0} :=
  ((keys l S).filter fun κ => ((blockOfKey l S κ : ℕ) : Ordinal) ≤ t).max

/-- Decoding on the block of a key `κ` at finite offset `j`. -/
noncomputable def decodeIn (κ : Ordinal.{0}) (j : ℕ) : Ordinal.{0} :=
  if finitePart κ = 0 then κ + (min j l : ℕ) else κ

/-- **The decoder.** -/
noncomputable def shift : ExtOrd → ExtOrd
  | ⊥ => ⊥
  | some ⊤ => γ
  | some (some α) =>
      if (((keys l S).card + 1 : ℕ) : Ordinal) ≤ blockIdx α then γ
      else match keyAt l S (blockIdx α) with
        | ⊥ => ⊥
        | some κ => ofOrd (decodeIn l κ (finitePart α))

theorem shift_bot : shift l S γ ⊥ = ⊥ := rfl
theorem shift_top : shift l S γ ⊤ = γ := rfl
theorem shift_ofOrd (α : Ordinal.{0}) :
    shift l S γ (ofOrd α) =
      if (((keys l S).card + 1 : ℕ) : Ordinal) ≤ blockIdx α then γ
      else match keyAt l S (blockIdx α) with
        | ⊥ => ⊥
        | some κ => ofOrd (decodeIn l κ (finitePart α)) := rfl

theorem keyAt_eq_of_mem {κ : Ordinal.{0}} (hκ : κ ∈ keys l S) :
    keyAt l S (blockOfKey l S κ) = some κ := by
  unfold keyAt
  apply le_antisymm
  · apply Finset.max_le
    intro κ' hκ'
    have h := (Finset.mem_filter.mp hκ').2
    have h' : blockOfKey l S κ' ≤ blockOfKey l S κ := by exact_mod_cast h
    by_contra hlt
    have hlt' : κ < κ' := by
      rcases lt_or_ge κ κ' with hh | hh
      · exact hh
      · exact absurd (WithBot.coe_le_coe.mpr hh) hlt
    exact absurd h' (not_le.mpr (blockOfKey_lt l S (Finset.mem_filter.mp hκ').1 hlt'))
  · exact Finset.le_max (Finset.mem_filter.mpr ⟨hκ, le_rfl⟩)

theorem keyAt_zero : keyAt l S 0 = ⊥ := by
  unfold keyAt
  apply Finset.max_eq_bot.mpr
  apply Finset.filter_eq_empty_iff.mpr
  intro κ hκ h
  have : ((blockOfKey l S κ : ℕ) : Ordinal) = 0 := le_antisymm h zero_le
  have h0 : blockOfKey l S κ = 0 := by exact_mod_cast this
  exact absurd h0 (Nat.pos_iff_ne_zero.mp (blockOfKey_pos l S hκ))

/-- **Exact decoding**: the code of a member of `S` decodes to it. -/
theorem shift_code {v : Ordinal.{0}} (hv : v ∈ S) : shift l S γ (ofOrd (code l S v)) = ofOrd v := by
  rw [shift_ofOrd]
  unfold code
  rw [blockIdx_mul_add, finitePart_mul_add]
  have hb : blockOf l S v ≤ (keys l S).card := blockOfKey_le l S _
  rw [ite_eq_right (by
    intro h
    have : (keys l S).card + 1 ≤ blockOf l S v := by exact_mod_cast h
    omega)]
  unfold blockOf
  rw [keyAt_eq_of_mem l S (keyOrd_mem_keys l S hv)]
  simp only
  congr 1
  unfold decodeIn
  rcases finitePart_keyOrd l v with h0 | hl
  · rw [ite_eq_left h0]
    unfold keyOrd at h0 ⊢
    split_ifs at h0 ⊢ with hfp
    · have hm : min (min (finitePart v) l) l = finitePart v := by
        rw [min_eq_left hfp, min_eq_left hfp]
      rw [hm]; exact limitPart_add_finitePart v
    · exfalso
      have := finitePart_keyOrd l v
      unfold keyOrd at this
      rw [ite_eq_right hfp] at this
      rcases this with h | h
      · exact hfp (by omega)
      · omega
  · rw [ite_eq_right (by omega)]
    unfold keyOrd at hl ⊢
    split_ifs at hl ⊢ with hfp
    · rw [finitePart_limitPart] at hl; omega
    · rfl

/-- **Cap decoding**: the cap code decodes to `γ`. -/
theorem shift_capCode : shift l S γ (ofOrd (capCode l S)) = γ := by
  rw [shift_ofOrd]
  unfold capCode
  rw [blockIdx_mul_add, ite_eq_left le_rfl]

/-! ### Monotonicity -/

/-- The values decoded on the block of a key `κ` lie in `[κ, κ + l]`. -/
theorem decodeIn_ge (κ : Ordinal.{0}) (j : ℕ) : κ ≤ decodeIn l κ j := by
  unfold decodeIn; split_ifs
  · exact le_self_add
  · exact le_rfl

theorem decodeIn_le (κ : Ordinal.{0}) (j : ℕ) : decodeIn l κ j ≤ κ + l := by
  unfold decodeIn; split_ifs
  · exact add_le_add le_rfl (by exact_mod_cast min_le_right _ _)
  · exact le_self_add

theorem decodeIn_mono (κ : Ordinal.{0}) {j j' : ℕ} (h : j ≤ j') :
    decodeIn l κ j ≤ decodeIn l κ j' := by
  unfold decodeIn; split_ifs
  · exact add_le_add le_rfl (by exact_mod_cast min_le_min_right l h)
  · exact le_rfl

/-- **A key's block never reaches the next key**: for keys `κ < κ'`, `κ + l ≤ κ'`. -/
theorem key_add_le_next {κ κ' : Ordinal.{0}} (hκ : κ ∈ keys l S) (hκ' : κ' ∈ keys l S)
    (h : κ < κ') (h0 : finitePart κ = 0) : κ + l ≤ κ' := by
  obtain ⟨v, -, rfl⟩ := Finset.mem_image.mp hκ
  obtain ⟨v', -, rfl⟩ := Finset.mem_image.mp hκ'
  rcases lt_or_ge (limitPart (keyOrd l v)) (limitPart (keyOrd l v')) with hlt | hge
  · -- a later `ω`-block dominates any finite offset
    have h1 : keyOrd l v = limitPart (keyOrd l v) := by
      conv_lhs => rw [← limitPart_add_finitePart (keyOrd l v)]
      rw [h0]; simp only [Nat.cast_zero, add_zero]
    rw [h1]
    exact (limitPart_add_nat_le_of_lt hlt l).trans (limitPart_le _)
  · -- same `ω`-block: `κ'` is a large value, `κ` the block key
    have heq : limitPart (keyOrd l v) = limitPart (keyOrd l v') :=
      le_antisymm (limitPart_mono h.le) hge
    rcases finitePart_keyOrd l v' with h0' | hl'
    · exfalso
      -- both are block keys of the same block: equal
      have e1 : keyOrd l v = limitPart (keyOrd l v) := by
        conv_lhs => rw [← limitPart_add_finitePart (keyOrd l v)]; rw [h0]; simp only [
            Nat.cast_zero, add_zero]
      have e2 : keyOrd l v' = limitPart (keyOrd l v') := by
        conv_lhs => rw [← limitPart_add_finitePart (keyOrd l v')]; rw [h0']; simp only [
            Nat.cast_zero, add_zero]
      rw [e1, e2, heq] at h
      exact lt_irrefl _ h
    · have e1 : keyOrd l v = limitPart (keyOrd l v) := by
        conv_lhs => rw [← limitPart_add_finitePart (keyOrd l v)]; rw [h0]; simp only [
            Nat.cast_zero, add_zero]
      rw [e1, heq]
      conv_rhs => rw [← limitPart_add_finitePart (keyOrd l v')]
      exact add_le_add le_rfl (by exact_mod_cast hl'.le)

theorem keyAt_mono {t t' : Ordinal.{0}} (h : t ≤ t') : keyAt l S t ≤ keyAt l S t' := by
  unfold keyAt
  apply Finset.max_mono
  intro κ hκ
  rw [Finset.mem_filter] at hκ ⊢
  exact ⟨hκ.1, hκ.2.trans h⟩

theorem keyAt_mem {t : Ordinal.{0}} {κ : Ordinal.{0}} (h : keyAt l S t = some κ) : κ ∈ keys l S :=
  (Finset.mem_filter.mp (Finset.mem_of_max h)).1

/-- Below a cap `γ` self-visible at `l` that dominates the values, the key-block values
`κ + l` stay below `γ`. -/
theorem key_add_l_le {v : Ordinal.{0}} {g : Ordinal.{0}} (hv : v ≤ g) (hg : l ≤ finitePart g)
    (h0 : finitePart (keyOrd l v) = 0) : keyOrd l v + l ≤ g := by
  have e1 : keyOrd l v = limitPart v := by
    conv_lhs => rw [← limitPart_add_finitePart (keyOrd l v)]
    rw [h0, limitPart_keyOrd]; simp only [Nat.cast_zero, add_zero]
  rw [e1]
  rcases lt_or_ge (limitPart v) (limitPart g) with hlt | hge
  · exact (limitPart_add_nat_le_of_lt hlt l).trans (limitPart_le g)
  · have heq : limitPart v = limitPart g := le_antisymm (limitPart_mono hv) hge
    rw [heq]
    conv_rhs => rw [← limitPart_add_finitePart g]
    exact add_le_add le_rfl (by exact_mod_cast hg)

theorem decodeIn_le_of_key {v : Ordinal.{0}} {g : Ordinal.{0}} (hv : v ≤ g)
    (hg : l ≤ finitePart g) (j : ℕ) : decodeIn l (keyOrd l v) j ≤ g := by
  unfold decodeIn
  split_ifs with h0
  · exact (add_le_add le_rfl (by exact_mod_cast min_le_right j l)).trans (key_add_l_le l hv hg h0)
  · exact (keyOrd_le l v).trans hv

theorem shift_ofOrd_le_γ (hγ : SelfVis l γ) (hS : ∀ v ∈ S, ofOrd v ≤ γ) (α : Ordinal.{0}) :
    shift l S γ (ofOrd α) ≤ γ := by
  rw [shift_ofOrd]
  split_ifs with h
  · exact le_rfl
  · rcases hk : keyAt l S (blockIdx α) with _ | κ
    · exact bot_le
    · simp only
      obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp (keyAt_mem l S hk)
      have hvγ := hS v hv
      rcases ExtOrd.cases γ with rfl | rfl | ⟨g, rfl⟩
      · exact absurd hvγ (not_ofOrd_le_bot v)
      · exact le_top
      · rw [ofOrd_le_ofOrd] at hvγ ⊢
        exact decodeIn_le_of_key l hvγ (selfVis_ofOrd_iff.mp hγ) _

/-! ### The block-key bijection -/

theorem blockOfKey_injOn : Set.InjOn (blockOfKey l S) (keys l S) := by
  intro κ hκ κ' hκ' h
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · exact absurd h (ne_of_lt (blockOfKey_lt l S hκ' hlt))
  · exact absurd h (ne_of_gt (blockOfKey_lt l S hκ hgt))

theorem blockOfKey_mem_Icc {κ : Ordinal.{0}} (hκ : κ ∈ keys l S) :
    blockOfKey l S κ ∈ Finset.Icc 1 (keys l S).card :=
  Finset.mem_Icc.mpr ⟨blockOfKey_pos l S hκ, blockOfKey_le l S κ⟩

/-- Every block `1 … |keys|` is the block of exactly one key. -/
theorem exists_key_of_block {n : ℕ} (h1 : 1 ≤ n) (hn : n ≤ (keys l S).card) :
    ∃ κ ∈ keys l S, blockOfKey l S κ = n := by
  have himg : (keys l S).image (blockOfKey l S) = Finset.Icc 1 (keys l S).card := by
    apply Finset.eq_of_subset_of_card_le
    · intro b hb
      obtain ⟨κ, hκ, rfl⟩ := Finset.mem_image.mp hb
      exact blockOfKey_mem_Icc l S hκ
    · rw [Finset.card_image_of_injOn (blockOfKey_injOn l S), Nat.card_Icc]
      omega
  have : n ∈ (keys l S).image (blockOfKey l S) := by
    rw [himg]; exact Finset.mem_Icc.mpr ⟨h1, hn⟩
  obtain ⟨κ, hκ, hb⟩ := Finset.mem_image.mp this
  exact ⟨κ, hκ, hb⟩

/-- On a block `t ≤ |keys|`, the hosted key has block exactly `t`. -/
theorem blockOfKey_of_keyAt {t : ℕ} (ht : t ≤ (keys l S).card) {κ : Ordinal.{0}}
    (h : keyAt l S t = some κ) : blockOfKey l S κ = t := by
  have hκ := keyAt_mem l S h
  have hle : blockOfKey l S κ ≤ t := by
    have := (Finset.mem_filter.mp (Finset.mem_of_max h)).2
    exact_mod_cast this
  rcases Nat.eq_zero_or_pos t with rfl | hpos
  · exact absurd hle (not_le.mpr (blockOfKey_pos l S hκ))
  · obtain ⟨κ', hκ', hb⟩ := exists_key_of_block l S hpos ht
    -- `κ'` is in the filter, hence `≤ κ`, hence `t = block κ' ≤ block κ`
    have hmem : κ' ∈ (keys l S).filter fun κ'' => ((blockOfKey l S κ'' : ℕ) : Ordinal) ≤ t :=
      Finset.mem_filter.mpr ⟨hκ', by rw [hb]⟩
    have hle' : κ' ≤ κ := by
      have this : (κ' : WithBot Ordinal.{0}) ≤ keyAt l S t := Finset.le_max hmem
      rw [h] at this
      exact WithBot.coe_le_coe.mp this
    have := blockOfKey_mono l S hle'
    omega

theorem keyAt_nat_eq_some {t : ℕ} (h1 : 1 ≤ t) (ht : t ≤ (keys l S).card) :
    ∃ κ ∈ keys l S, keyAt l S t = some κ ∧ blockOfKey l S κ = t := by
  obtain ⟨κ, hκ, hb⟩ := exists_key_of_block l S h1 ht
  refine ⟨κ, hκ, ?_, hb⟩
  have := keyAt_eq_of_mem l S hκ
  rw [hb] at this
  exact this

/-- Block indices below `|keys| + 1` are naturals. -/
theorem exists_nat_of_lt_card {t : Ordinal.{0}} (h : t < (((keys l S).card + 1 : ℕ) : Ordinal)) :
    ∃ n : ℕ, t = n ∧ n ≤ (keys l S).card := by
  obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.mp (h.trans_le (Ordinal.natCast_lt_omega0 _).le)
  rw [Nat.cast_succ] at h
  exact ⟨n, rfl, by exact_mod_cast Order.lt_add_one_iff.mp h⟩

/-! ### Monotonicity -/

theorem finitePart_le_of_le_of_limitPart_eq {α β : Ordinal.{0}} (h : α ≤ β)
    (hl : limitPart α = limitPart β) : finitePart α ≤ finitePart β := by
  by_contra hlt
  have := le_of_finitePart_le (α := β) (β := α) hl.symm (not_le.mp hlt).le
  have heq : α = β := le_antisymm h this
  subst heq
  exact hlt le_rfl

theorem shift_mono (hγ : SelfVis l γ) (hS : ∀ v ∈ S, ofOrd v ≤ γ) : Monotone (shift l S γ) := by
  intro x y hxy
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rw [shift_bot]; exact bot_le
  · have := top_le_iff.mp hxy; subst this; exact le_rfl
  · rcases ExtOrd.cases y with rfl | rfl | ⟨β, rfl⟩
    · exact absurd hxy (not_ofOrd_le_bot α)
    · rw [shift_top]; exact shift_ofOrd_le_γ l S γ hγ hS α
    · have hαβ := ofOrd_le_ofOrd.mp hxy
      have hb := blockIdx_mono hαβ
      rw [shift_ofOrd, shift_ofOrd]
      by_cases h1 : (((keys l S).card + 1 : ℕ) : Ordinal) ≤ blockIdx α
      · rw [ite_eq_left h1, ite_eq_left (h1.trans hb)]
      · rw [ite_eq_right h1]
        by_cases h2 : (((keys l S).card + 1 : ℕ) : Ordinal) ≤ blockIdx β
        · rw [ite_eq_left h2]
          have := shift_ofOrd_le_γ l S γ hγ hS α
          rw [shift_ofOrd, ite_eq_right h1] at this
          exact this
        · rw [ite_eq_right h2]
          obtain ⟨n, hn, hnle⟩ := exists_nat_of_lt_card l S (not_le.mp h1)
          obtain ⟨m, hm, hmle⟩ := exists_nat_of_lt_card l S (not_le.mp h2)
          rw [hn, hm]
          rw [hn, hm] at hb
          have hnm : n ≤ m := by exact_mod_cast hb
          rcases Nat.eq_zero_or_pos n with rfl | hnpos
          · rw [Nat.cast_zero, keyAt_zero]; exact bot_le
          · obtain ⟨κ, hκ, hk, hbκ⟩ := keyAt_nat_eq_some l S hnpos hnle
            obtain ⟨κ', hκ', hk', hbκ'⟩ := keyAt_nat_eq_some l S (hnpos.trans_le hnm) hmle
            rw [hk, hk']
            simp only
            rw [ofOrd_le_ofOrd]
            rcases Nat.eq_or_lt_of_le hnm with heq | hlt
            · -- same block: same key, compare finite parts
              subst heq
              have : κ = κ' := blockOfKey_injOn l S hκ hκ' (hbκ.trans hbκ'.symm)
              subst this
              have hlp : limitPart α = limitPart β := by
                rw [limitPart_eq_mul_blockIdx, limitPart_eq_mul_blockIdx, hn, hm]
              exact decodeIn_mono l κ (finitePart_le_of_le_of_limitPart_eq hαβ hlp)
            · -- different blocks: `κ < κ'`, and the block of `κ` never reaches `κ'`
              have hκlt : κ < κ' := by
                by_contra hge
                have := blockOfKey_mono l S (not_lt.mp hge)
                omega
              rcases Nat.eq_zero_or_pos (finitePart κ) with h0 | hpos
              · exact (decodeIn_le l κ _).trans
                  ((key_add_le_next l S hκ hκ' hκlt h0).trans (decodeIn_ge l κ' _))
              · have e : decodeIn l κ (finitePart α) = κ := by
                  unfold decodeIn; rw [ite_eq_right (by omega)]
                rw [e]; exact hκlt.le.trans (decodeIn_ge l κ' _)

/-! ### Clause 5 -/

theorem limitPart_mul (μ : Ordinal.{0}) : limitPart (Ordinal.omega0 * μ) = Ordinal.omega0 * μ := by
  unfold limitPart
  rw [Ordinal.mul_div_cancel _ Ordinal.omega0_ne_zero]

theorem finitePart_mul_add' (μ : Ordinal.{0}) (m : ℕ) :
    finitePart (Ordinal.omega0 * μ + m) = m := by
  have := finitePart_limitPart_add_nat (Ordinal.omega0 * μ) m
  rwa [limitPart_mul] at this

theorem limitPart_mul_add' (μ : Ordinal.{0}) (m : ℕ) :
    limitPart (Ordinal.omega0 * μ + m) = Ordinal.omega0 * μ := by
  have := limitPart_limitPart_add_nat (Ordinal.omega0 * μ) m
  rwa [limitPart_mul] at this

theorem finitePart_mul (μ : Ordinal.{0}) : finitePart (Ordinal.omega0 * μ) = 0 := by
  rw [← limitPart_mul μ]
  exact finitePart_limitPart _

theorem key_finitePart {κ : Ordinal.{0}} (hκ : κ ∈ keys l S)
    : finitePart κ = 0 ∨ l < finitePart κ := by
  obtain ⟨v, -, rfl⟩ := Finset.mem_image.mp hκ
  exact finitePart_keyOrd l v

/-- **Clause 5 below the target grade, unguarded**: for `k ≤ l`, the decoder commutes with
visibility replacement at threshold `k`. -/
theorem shift_evr_of_le (hγ : SelfVis l γ) {k : ℕ} (hk : k ≤ l) (x : ExtOrd) {i : ℕ} (hi : i ≤ k) :
    shift l S γ (extVisibilityReplace x k i) = extVisibilityReplace (shift l S γ x) k i := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · simp only [extVisibilityReplace_bot, shift_bot]
  · rw [extVisibilityReplace_top, shift_top]
    exact (evr_eq_self_of_selfVis (hγ.mono hk) i).symm
  · rw [extVisibilityReplace_ofOrd, shift_ofOrd, shift_ofOrd, blockIdx_visibilityReplace]
    split_ifs with h
    · exact (evr_eq_self_of_selfVis (hγ.mono hk) i).symm
    · rcases hkA : keyAt l S (blockIdx α) with _ | κ
      · simp only [extVisibilityReplace_bot]
      · simp only
        rw [extVisibilityReplace_ofOrd, ofOrd_inj, finitePart_visibilityReplace]
        have hκ := keyAt_mem l S hkA
        rcases key_finitePart l S hκ with h0 | hl
        · -- an `ω`-block key: `κ = ω·μ`
          obtain ⟨μ, rfl⟩ : ∃ μ, κ = Ordinal.omega0 * μ :=
            ⟨blockIdx κ, by
              rw [← limitPart_eq_mul_blockIdx]
              conv_lhs => rw [← limitPart_add_finitePart κ]
              rw [h0]; simp⟩
          unfold decodeIn
          rw [ite_eq_left (finitePart_mul μ), ite_eq_left (finitePart_mul μ)]
          unfold visibilityReplace
          rw [finitePart_mul_add']
          by_cases hfp : finitePart α < k
          · rw [ite_eq_left hfp, ite_eq_left (lt_of_le_of_lt (min_le_left _ _) hfp)]
            unfold ordinalReplace
            rw [limitPart_mul_add', min_eq_left (hi.trans hk)]
          · rw [ite_eq_right hfp, ite_eq_right (by
              intro hlt
              apply hfp
              rcases min_choice (finitePart α) l with e | e
              · rw [e] at hlt; exact hlt
              · rw [e] at hlt; omega)]
        · -- a large key: constant block, finite part `> l ≥ k`
          unfold decodeIn
          rw [ite_eq_right (by omega), ite_eq_right (by omega)]
          unfold visibilityReplace
          rw [ite_eq_right (by omega)]

/-- **Clause 5 above the target grade**: a `⊥` value stays `⊥` under replacement. -/
theorem shift_evr_of_bot (x : ExtOrd) (k i : ℕ) (h : shift l S γ x = ⊥) :
    shift l S γ (extVisibilityReplace x k i) = ⊥ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · simp only [extVisibilityReplace_bot, shift_bot]
  · rw [extVisibilityReplace_top]; exact h
  · rw [extVisibilityReplace_ofOrd, shift_ofOrd, blockIdx_visibilityReplace]
    rw [shift_ofOrd] at h
    split_ifs at h ⊢ with h1
    · exact h
    · rcases hkA : keyAt l S (blockIdx α) with _ | κ
      · rfl
      · rw [hkA] at h
        simp only at h
        exact absurd h (ofOrd_ne_bot _)

/-- **The packaged transformation witness**: any row `G` transforms to its decoding capped at a
self-visible `ρ` up to grade `l`. -/
theorem transformsTo_of_shift {D : Type*} (grade : D → ℕ) (hγ : SelfVis l γ)
    (hS : ∀ v ∈ S, ofOrd v ≤ γ) (G : D → ExtOrd) {ρ : ExtOrd} (hρ : SelfVis l ρ) :
    TransformsTo grade G (fun d => min (shift l S γ (G d)) (if grade d ≤ l then ρ else ⊥)) := by
  refine ⟨fun k => if k ≤ l then ρ else ⊥, shift l S γ, ?_, ?_, shift_bot l S γ,
    shift_mono l S γ hγ hS, ?_, fun _ => rfl⟩
  · intro a b hab
    dsimp only
    split_ifs with h1 h2 <;> first | exact le_rfl | exact bot_le | omega
  · intro n
    dsimp only
    split_ifs with h
    · exact (hρ.mono h).symm
    · simp only [extVisibilityReplace_bot]
  · intro α k hle i hi
    by_cases hk : k ≤ l
    · exact shift_evr_of_le l S γ hγ hk α hi
    · dsimp only at hle
      rw [ite_eq_right hk] at hle
      have h0 : shift l S γ α = ⊥ := le_bot_iff.mp hle
      rw [shift_evr_of_bot l S γ α k i h0, h0]
      simp only [extVisibilityReplace_bot]

end Recoding

/-! ## Integration bridges: nothing here is a construction hypothesis -/

/-- A coded label is never `⊤`. -/
theorem ExtOrd.IsCodedLabel.ne_top {k : ℕ} {x : ExtOrd} (h : IsCodedLabel k x) : x ≠ ⊤ := by
  rcases h with rfl | ⟨i, j, -, rfl⟩
  · exact bot_ne_top
  · exact ofOrd_ne_top _

/-- Cell grades of a scheme are positive (graded-plan membership). -/
theorem CellScheme.one_le_grade {ι : Type*} [DecidableEq ι] {A : Finset ι} (D : CellScheme A)
    (d : Cell D) : 1 ≤ D.grade d :=
  D.grade_pos d

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.AgreementCaps
section _Consolidated_003

/-! # Agreement caps: the meet of two capped labellings in a coded alphabet

The full-scope families of the one-reference tower are labellings of a lower set together with a
cap; two members read one another at the **largest cap below which they agree**.  This module
supplies the value-level algebra:

* the **coded alphabet** `alph l I` at grade `l` with block bound `I` — `⊥` and the ordinals
  `ω·i + j` with `i < I`, `j ≤ l + 1` — a finite set of coded labels (`isCodedLabel_of_mem_alph`);
* **rounding down** `roundDown l I x`: the largest self-visible alphabet value below `x`; it is
  monotone, fixes self-visible alphabet values, and commutes with capping by a self-visible
  alphabet value (`roundDown_min_right`);
* the **agreement cap** `agreeCap F G` of two labellings of a finite index type: the largest `e`
  with `min (F z) e = min (G z) e` for every `z` (`le_agreeCap_iff`), `⊤` when `F = G`;
* the **ultrametric identity** `min_agreeCap_eq`: if `F` and `G` agree below `e`, then
  `agreeCap F H` and `agreeCap G H` agree below `e` for every `H`;
* the **level cap** `levelCap l I F γ G δ = roundDown l I (min (agreeCap F G) (min γ δ))` of
  two capped labellings — below both caps and below their agreement, self-visible, in the
  alphabet, equal to `γ` on the diagonal (`levelCap_self`), and satisfying the capped
  ultrametric identity `min_levelCap_eq`, which is the sibling locality of a family whose rows
  read one another by level caps.

Nothing here mentions cell schemes; the tower instantiates `Z` with a lower set.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Value ExtOrd

/-! ## The coded alphabet -/

/-- The **coded alphabet** at grade `l` with block bound `I`: `⊥` and `ω·i + j`, `i < I`,
`j ≤ l + 1`. -/
noncomputable def alph (l I : ℕ) : Finset ExtOrd :=
  insert ⊥ ((Finset.univ : Finset (Fin I × Fin (l + 2))).image
    fun ij => ofOrd (Ordinal.omega0 * ((ij.1 : ℕ) : Ordinal) + ((ij.2 : ℕ) : Ordinal)))

theorem bot_mem_alph (l I : ℕ) : (⊥ : ExtOrd) ∈ alph l I := Finset.mem_insert_self _ _

theorem mem_alph_iff {l I : ℕ} {x : ExtOrd} :
    x ∈ alph l I ↔ x = ⊥ ∨ ∃ i j : ℕ, i < I ∧ j ≤ l + 1 ∧
      x = ofOrd (Ordinal.omega0 * (i : Ordinal) + (j : Ordinal)) := by
  simp only [alph, Finset.mem_insert, Finset.mem_image, Finset.mem_univ, true_and, Prod.exists]
  constructor
  · rintro (h | ⟨i, j, h⟩)
    · exact Or.inl h
    · exact Or.inr ⟨i, j, i.2, Nat.lt_succ_iff.mp j.2, h.symm⟩
  · rintro (h | ⟨i, j, hi, hj, h⟩)
    · exact Or.inl h
    · exact Or.inr ⟨⟨i, hi⟩, ⟨j, Nat.lt_succ_of_le hj⟩, h.symm⟩

theorem isCodedLabel_of_mem_alph {l I : ℕ} {x : ExtOrd} (h : x ∈ alph l I) : IsCodedLabel l x := by
  rcases mem_alph_iff.mp h with rfl | ⟨i, j, -, hj, rfl⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨i, j, hj, rfl⟩

theorem ne_top_of_mem_alph {l I : ℕ} {x : ExtOrd} (h : x ∈ alph l I) : x ≠ ⊤ := by
  rcases mem_alph_iff.mp h with rfl | ⟨i, j, -, -, rfl⟩
  · exact bot_ne_top
  · exact ofOrd_ne_top _

/-! ## Rounding down to a self-visible alphabet value -/

open Classical in
/-- **Rounding down**: the largest self-visible value of the alphabet below `x` (`⊥` at worst). -/
noncomputable def roundDown (l I : ℕ) (x : ExtOrd) : ExtOrd :=
  ((alph l I).filter fun a => SelfVis l a ∧ a ≤ x).max'
    ⟨⊥, Finset.mem_filter.mpr ⟨bot_mem_alph l I, selfVis_bot l, bot_le⟩⟩

theorem roundDown_spec (l I : ℕ) (x : ExtOrd) :
    roundDown l I x ∈ alph l I ∧ SelfVis l (roundDown l I x) ∧ roundDown l I x ≤ x := by
  classical
  have h := Finset.max'_mem ((alph l I).filter fun a => SelfVis l a ∧ a ≤ x)
    ⟨⊥, Finset.mem_filter.mpr ⟨bot_mem_alph l I, selfVis_bot l, bot_le⟩⟩
  rw [Finset.mem_filter] at h
  exact ⟨h.1, h.2.1, h.2.2⟩

theorem roundDown_mem (l I : ℕ) (x : ExtOrd) : roundDown l I x ∈ alph l I :=
  (roundDown_spec l I x).1

theorem roundDown_selfVis (l I : ℕ) (x : ExtOrd) : SelfVis l (roundDown l I x) :=
  (roundDown_spec l I x).2.1

theorem roundDown_le (l I : ℕ) (x : ExtOrd) : roundDown l I x ≤ x :=
  (roundDown_spec l I x).2.2

theorem le_roundDown {l I : ℕ} {a x : ExtOrd} (ha : a ∈ alph l I) (hs : SelfVis l a)
    (hax : a ≤ x) : a ≤ roundDown l I x := by
  classical
  exact Finset.le_max' _ _ (Finset.mem_filter.mpr ⟨ha, hs, hax⟩)

theorem roundDown_eq_self {l I : ℕ} {x : ExtOrd} (hx : x ∈ alph l I) (hs : SelfVis l x) :
    roundDown l I x = x :=
  le_antisymm (roundDown_le l I x) (le_roundDown hx hs le_rfl)

theorem roundDown_mono {l I : ℕ} {x y : ExtOrd} (hxy : x ≤ y) :
    roundDown l I x ≤ roundDown l I y :=
  le_roundDown (roundDown_mem l I x) (roundDown_selfVis l I x) ((roundDown_le l I x).trans hxy)

theorem roundDown_bot (l I : ℕ) : roundDown l I ⊥ = ⊥ :=
  le_bot_iff.mp (roundDown_le l I ⊥)

/-- Rounding commutes with capping by a self-visible alphabet value. -/
theorem roundDown_min_right {l I : ℕ} {e : ExtOrd} (he : e ∈ alph l I) (hs : SelfVis l e)
    (x : ExtOrd) : min (roundDown l I x) e = roundDown l I (min x e) := by
  rcases le_total e x with h | h
  · rw [min_eq_right h, min_eq_right (le_roundDown he hs h), roundDown_eq_self he hs]
  · rw [min_eq_left h, min_eq_left ((roundDown_le l I x).trans h)]

/-! ## Agreement caps -/

section Agreement

variable {Z : Type*} [Fintype Z]

open Classical in
/-- The **agreement cap** of two labellings: the largest value below which they agree —
the infimum, over the cells where they differ, of the smaller of the two labels (`⊤` if they
agree everywhere). -/
noncomputable def agreeCap (F G : Z → ExtOrd) : ExtOrd :=
  (Finset.univ.filter fun z => F z ≠ G z).inf fun z => min (F z) (G z)

/-- `e` is below the agreement cap exactly when the two labellings agree below `e`. -/
theorem le_agreeCap_iff {F G : Z → ExtOrd} {e : ExtOrd} :
    e ≤ agreeCap F G ↔ ∀ z, min (F z) e = min (G z) e := by
  classical
  unfold agreeCap
  rw [Finset.le_inf_iff]
  constructor
  · intro h z
    by_cases hz : F z = G z
    · rw [hz]
    · have := h z (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hz⟩)
      rw [le_min_iff] at this
      rw [min_eq_right this.1, min_eq_right this.2]
  · intro h z hz
    have hne : F z ≠ G z := (Finset.mem_filter.mp hz).2
    by_contra hlt
    rw [not_le, min_lt_iff] at hlt
    have hz' := h z
    rcases hlt with hF | hG
    · rw [min_eq_left hF.le] at hz'
      rcases le_total (G z) e with hGe | hGe
      · rw [min_eq_left hGe] at hz'; exact hne hz'
      · rw [min_eq_right hGe] at hz'; exact absurd hz' hF.ne
    · rw [min_eq_left hG.le] at hz'
      rcases le_total (F z) e with hFe | hFe
      · rw [min_eq_left hFe] at hz'; exact hne hz'
      · rw [min_eq_right hFe] at hz'; exact absurd hz'.symm hG.ne

theorem min_eq_of_le_agreeCap {F G : Z → ExtOrd} {e : ExtOrd} (he : e ≤ agreeCap F G) (z : Z) :
    min (F z) e = min (G z) e :=
  le_agreeCap_iff.mp he z

theorem min_eq_of_le_agreeCap_of_le {F G : Z → ExtOrd} {e x : ExtOrd} (he : e ≤ agreeCap F G)
    (hx : x ≤ e) (z : Z) : min (F z) x = min (G z) x := by
  calc min (F z) x = min (min (F z) e) x := by rw [min_assoc, min_eq_right hx]
    _ = min (min (G z) e) x := by rw [min_eq_of_le_agreeCap he z]
    _ = min (G z) x := by rw [min_assoc, min_eq_right hx]

theorem agreeCap_comm (F G : Z → ExtOrd) : agreeCap F G = agreeCap G F := by
  classical
  unfold agreeCap
  refine Finset.inf_congr ?_ fun z _ => min_comm _ _
  ext z
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, ne_comm]

theorem agreeCap_self (F : Z → ExtOrd) : agreeCap F F = ⊤ := by
  classical
  unfold agreeCap
  rw [Finset.filter_eq_empty_iff.mpr (fun z _ => not_not.mpr rfl), Finset.inf_empty]

/-- **The ultrametric identity**: labellings agreeing below `e` have agreement caps with any third
labelling that agree below `e`. -/
theorem min_agreeCap_eq {F G : Z → ExtOrd} {e : ExtOrd} (he : e ≤ agreeCap F G) (H : Z → ExtOrd) :
    min (agreeCap F H) e = min (agreeCap G H) e := by
  have key : ∀ x, x ≤ min (agreeCap F H) e ↔ x ≤ min (agreeCap G H) e := by
    intro x
    simp only [le_min_iff, le_agreeCap_iff]
    constructor
    · rintro ⟨h1, hx⟩
      exact ⟨fun z => by rw [← min_eq_of_le_agreeCap_of_le he hx z]; exact h1 z, hx⟩
    · rintro ⟨h1, hx⟩
      exact ⟨fun z => by rw [min_eq_of_le_agreeCap_of_le he hx z]; exact h1 z, hx⟩
  exact le_antisymm ((key _).mp le_rfl) ((key _).mpr le_rfl)

/-! ## Level caps -/

/-- The **level cap** between two capped labellings: the agreement cap, capped by both caps,
rounded down to a self-visible alphabet value at grade `l`. -/
noncomputable def levelCap (l I : ℕ) (F : Z → ExtOrd) (γ : ExtOrd) (G : Z → ExtOrd) (δ : ExtOrd) :
    ExtOrd :=
  roundDown l I (min (agreeCap F G) (min γ δ))

variable (l I : ℕ) (F : Z → ExtOrd) (γ : ExtOrd) (G : Z → ExtOrd) (δ : ExtOrd)

theorem levelCap_mem : levelCap l I F γ G δ ∈ alph l I := roundDown_mem _ _ _

theorem levelCap_selfVis : SelfVis l (levelCap l I F γ G δ) := roundDown_selfVis _ _ _

theorem levelCap_le_agreeCap : levelCap l I F γ G δ ≤ agreeCap F G :=
  (roundDown_le _ _ _).trans (min_le_left _ _)

theorem levelCap_le_left : levelCap l I F γ G δ ≤ γ :=
  (roundDown_le _ _ _).trans ((min_le_right _ _).trans (min_le_left _ _))

theorem levelCap_le_right : levelCap l I F γ G δ ≤ δ :=
  (roundDown_le _ _ _).trans ((min_le_right _ _).trans (min_le_right _ _))

theorem levelCap_comm : levelCap l I F γ G δ = levelCap l I G δ F γ := by
  unfold levelCap
  rw [agreeCap_comm, min_comm γ δ]

/-- On the diagonal the level cap is the cap itself. -/
theorem levelCap_self (hγ : γ ∈ alph l I) (hs : SelfVis l γ) : levelCap l I F γ F γ = γ := by
  unfold levelCap
  rw [agreeCap_self, min_self, min_eq_right le_top, roundDown_eq_self hγ hs]

/-- The two labellings agree below their level cap. -/
theorem min_eq_of_levelCap (z : Z) :
    min (F z) (levelCap l I F γ G δ) = min (G z) (levelCap l I F γ G δ) :=
  min_eq_of_le_agreeCap (levelCap_le_agreeCap l I F γ G δ) z

/-- **The capped ultrametric identity**: below the level cap of `F` and `G`, the level caps of
`F` and of `G` with any third capped labelling agree. -/
theorem min_levelCap_eq (H : Z → ExtOrd) (ζ : ExtOrd) :
    min (levelCap l I F γ H ζ) (levelCap l I F γ G δ) =
      min (levelCap l I G δ H ζ) (levelCap l I F γ G δ) := by
  set e := levelCap l I F γ G δ with he
  have hem := levelCap_mem l I F γ G δ
  have hes := levelCap_selfVis l I F γ G δ
  unfold levelCap
  rw [roundDown_min_right hem hes, roundDown_min_right hem hes]
  congr 1
  have key : ∀ x, x ≤ min (min (agreeCap F H) (min γ ζ)) e ↔
      x ≤ min (min (agreeCap G H) (min δ ζ)) e := by
    intro x
    simp only [le_min_iff]
    constructor
    · rintro ⟨⟨h1, -, h3⟩, hx⟩
      refine ⟨⟨?_, hx.trans (levelCap_le_right l I F γ G δ), h3⟩, hx⟩
      have := min_agreeCap_eq (levelCap_le_agreeCap l I F γ G δ) H
      exact (le_min_iff.mp (this ▸ le_min h1 hx)).1
    · rintro ⟨⟨h1, -, h3⟩, hx⟩
      refine ⟨⟨?_, hx.trans (levelCap_le_left l I F γ G δ), h3⟩, hx⟩
      have := min_agreeCap_eq (levelCap_le_agreeCap l I F γ G δ) H
      exact (le_min_iff.mp (this.symm ▸ le_min h1 hx)).1
  exact le_antisymm ((key _).mp le_rfl) ((key _).mpr le_rfl)

end Agreement

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.FiniteBlockBridge
section _Consolidated_004

/-! # The finite block-bridge kernel: faithful locality from a finite shifter table

**What this proves.**  A faithful transformation `TransformsTo grade source target` (Def. 2.3.9,
unguarded clause 5) between finite rows can be certified by **finite data**: a table on a finite
domain of labels, extended to a total shifter by its lower envelope.  This is the repaired finite
lower-envelope machinery of the sibling Knight-VC development (its `PaperFinitePartialShifter
BlockBridge`/`WeakOrbit` files), ported to V-C's `TransformsTo`; the printed lower-envelope proof
of paper Lemma 2.3.10 is refuted there by a block-gap example, and the block bridge below is the
exact repair.

* `finiteTargetSuppressor` — the **canonical suppressor** of a finite target, `g k := ⨆ {target d
  | k ≤ grade d}`; antitone, self-visible for orderly targets, and **lossless**
  (`finiteTargetShifterData_nonempty_of_transformsTo`): any witness can be renormalized to it,
  keeping its shifter.
* `finiteLowerEnvelope` — the total extension of a finite table: monotone, bottom-preserving,
  and exact on a monotone table's domain.
* `FiniteShifterWeakOrbit` — the **bottom-aware orbit law**: at an active table point, either the
  value is `⊥` (contributing nothing to any envelope) or its replacement is in the domain with the
  commuted value.  For the canonical suppressor every obligation above the maximal grade closes
  through the bottom alternative (`FiniteShifterWeakOrbit.of_bounded`), so a producer solves the
  orbit law at the finitely many thresholds `≤ K` only.
* `FiniteShifterBlockBridge` — the **block-gap bridge**: every prescribed source visible below a
  replaced input is bottom-valued or controlled by a source below the original input.  It is
  the missing reverse inequality of the envelope's commutation and stays unrestricted.
* `FiniteBlockBridgeCertificate.transformsTo` — the cashout: table + bottom + monotonicity +
  weak orbit + bridge + realization of the rows gives `TransformsTo`.

No normalization of the ambient witness's range, no global range restriction, and no
transitivity of transformations enter.  Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Value ExtOrd
open Transform

noncomputable section

/-- Greatest target label at a cell of grade at least `k`. -/
def finiteTargetSuppressor
    {D : Type*} [Finite D]
    (grade : D → ℕ) (target : D → ExtOrd) (k : ℕ) : ExtOrd := by
  letI := Fintype.ofFinite D
  exact Finset.univ.sup fun d => if k ≤ grade d then target d else ⊥

theorem finiteTargetSuppressor_antitone
    {D : Type*} [Finite D]
    (grade : D → ℕ) (target : D → ExtOrd) :
    ∀ n m, n < m → finiteTargetSuppressor grade target m ≤
      finiteTargetSuppressor grade target n := by
  classical
  let := Fintype.ofFinite D
  intro n m hnm
  apply Finset.sup_le
  intro d hd
  by_cases hm : m ≤ grade d
  · have hn : n ≤ grade d := (Nat.le_of_lt hnm).trans hm
    have hterm := Finset.le_sup
      (s := (Finset.univ : Finset D))
      (f := fun e => if n ≤ grade e then target e else ⊥) hd
    simpa only [finiteTargetSuppressor, hm, hn, ite_true] using hterm
  · simp only [finiteTargetSuppressor, hm, ite_false]
    exact bot_le

private theorem max_selfVis {a b : ExtOrd} {k : ℕ}
    (ha : a = extVisibilityReplace a k k)
    (hb : b = extVisibilityReplace b k k) :
    max a b = extVisibilityReplace (max a b) k k := by
  rcases le_total a b with hab | hba
  · rw [max_eq_right hab]
    exact hb
  · rw [max_eq_left hba]
    exact ha

private theorem finset_sup_selfVis
    {A : Type*} (s : Finset A) (f : A → ExtOrd) (k : ℕ)
    (hf : ∀ a ∈ s, f a = extVisibilityReplace (f a) k k) :
    s.sup f = extVisibilityReplace (s.sup f) k k := by
  classical
  induction s using Finset.induction_on with
  | empty => rfl
  | @insert a s ha ih =>
      rw [Finset.sup_insert]
      apply max_selfVis
      · exact hf a (Finset.mem_insert_self a s)
      · apply ih
        intro b hb
        exact hf b (Finset.mem_insert_of_mem hb)

theorem finiteTargetSuppressor_selfVis
    {D : Type*} [Finite D]
    (grade : D → ℕ) (target : D → ExtOrd)
    (hTarget : IsOrderly grade target) :
    ∀ k, finiteTargetSuppressor grade target k =
      extVisibilityReplace (finiteTargetSuppressor grade target k) k k := by
  classical
  let := Fintype.ofFinite D
  intro k
  apply finset_sup_selfVis
  intro d _hd
  by_cases hk : k ≤ grade d
  · simp only [hk, ite_true]
    have hd : extVisibilityReplace (target d) (grade d) (grade d) = target d :=
      (hTarget d).symm
    exact (selfVis_mono hd hk).symm
  · simp only [hk, ite_false, extVisibilityReplace]

theorem target_le_finiteTargetSuppressor
    {D : Type*} [Finite D]
    (grade : D → ℕ) (target : D → ExtOrd) (d : D) :
    target d ≤ finiteTargetSuppressor grade target (grade d) := by
  classical
  let := Fintype.ofFinite D
  have hterm := Finset.le_sup
    (s := (Finset.univ : Finset D))
    (f := fun e => if grade d ≤ grade e then target e else ⊥)
    (Finset.mem_univ d)
  simpa only [finiteTargetSuppressor, le_refl, ite_true] using hterm

theorem finiteTargetSuppressor_le
    {D : Type*} [Finite D]
    (grade : D → ℕ) (target : D → ExtOrd)
    (g : ℕ → ExtOrd)
    (hg : ∀ n m, n < m → g m ≤ g n)
    (hTarget : ∀ d, target d ≤ g (grade d)) (k : ℕ) :
    finiteTargetSuppressor grade target k ≤ g k := by
  classical
  let := Fintype.ofFinite D
  apply Finset.sup_le
  intro d _hd
  by_cases hk : k ≤ grade d
  · have hgate : g (grade d) ≤ g k := by
      rcases eq_or_lt_of_le hk with hEq | hLt
      · exact hEq ▸ le_rfl
      · exact hg k (grade d) hLt
    simpa only [finiteTargetSuppressor, hk, ite_true] using
      (hTarget d).trans hgate
  · simp only [hk, ite_false]
    exact bot_le

/-- Once the finite target is fixed, its suppressor can be chosen
canonically and only the shifter remains. -/
structure FiniteTargetShifterData
    {D : Type*} [Finite D]
    (grade : D → ℕ) (source target : D → ExtOrd) where
  shifter : ExtOrd → ExtOrd
  bot : shifter ⊥ = ⊥
  mono : Monotone shifter
  commutes : ∀ x k, shifter x ≤ finiteTargetSuppressor grade target k →
    ∀ i, i ≤ k → shifter (extVisibilityReplace x k i) =
      extVisibilityReplace (shifter x) k i
  realizes : ∀ d, target d = min (shifter (source d))
    (finiteTargetSuppressor grade target (grade d))

theorem FiniteTargetShifterData.transformsTo
    {D : Type*} [Finite D]
    {grade : D → ℕ} {source target : D → ExtOrd}
    (S : FiniteTargetShifterData grade source target)
    (hTarget : IsOrderly grade target) :
    TransformsTo grade source target := by
  exact ⟨finiteTargetSuppressor grade target, S.shifter,
    finiteTargetSuppressor_antitone grade target,
    finiteTargetSuppressor_selfVis grade target hTarget,
    S.bot, S.mono, S.commutes, S.realizes⟩

/-- Canonical-suppressor normalization is lossless for a finite target. -/
theorem finiteTargetShifterData_nonempty_of_transformsTo
    {D : Type*} [Finite D]
    {grade : D → ℕ} {source target : D → ExtOrd}
    (h : TransformsTo grade source target) :
    Nonempty (FiniteTargetShifterData grade source target) := by
  classical
  obtain ⟨g, σ, hgDec, _hgSelf, hσBot, hσMono, hσComm, hEq⟩ := h
  have hTargetGate : ∀ d, target d ≤ g (grade d) := by
    intro d
    rw [hEq d]
    exact min_le_right _ _
  have hCanonical : ∀ k, finiteTargetSuppressor grade target k ≤ g k :=
    finiteTargetSuppressor_le grade target g hgDec hTargetGate
  refine ⟨{
    shifter := σ
    bot := hσBot
    mono := hσMono
    commutes := ?_
    realizes := ?_ }⟩
  · intro x k hActive i hi
    exact hσComm x k (hActive.trans (hCanonical k)) i hi
  · intro d
    have hTargetShifter : target d ≤ σ (source d) := by
      rw [hEq d]
      exact min_le_left _ _
    apply le_antisymm
    · exact le_min hTargetShifter (target_le_finiteTargetSuppressor grade target d)
    · calc
        min (σ (source d)) (finiteTargetSuppressor grade target (grade d)) ≤
            min (σ (source d)) (g (grade d)) :=
          min_le_min le_rfl (hCanonical (grade d))
        _ = target d := (hEq d).symm

private theorem isNonSuccessor_limitPart (δ : Ordinal) :
    IsNonSuccessor (limitPart δ) := by
  by_cases h0 : limitPart δ = 0
  · exact Or.inl h0
  · refine Or.inr ?_
    rw [Order.isSuccLimit_iff]
    refine ⟨by simpa using h0, (Ordinal.isSuccPrelimit_iff_omega0_dvd).2 ?_⟩
    exact ⟨δ / Ordinal.omega0, rfl⟩

private theorem add_omega0_le_of_nonsucc
    {μ ν : Ordinal} (hν : IsNonSuccessor ν) (hμν : μ < ν) :
    μ + Ordinal.omega0 ≤ ν := by
  rcases hν with rfl | hLimit
  · simp only [not_lt_zero] at hμν
  · have hFinite : ∀ k : ℕ, μ + (k : Ordinal) < ν := by
      intro k
      induction k with
      | zero => simpa only [Nat.cast_zero, add_zero] using hμν
      | succ k ih =>
          have hStep : μ + ((k + 1 : ℕ) : Ordinal) =
              Order.succ (μ + (k : Ordinal)) := by
            push_cast
            rw [← add_assoc, ← Order.succ_eq_add_one]
          rw [hStep]
          exact hLimit.succ_lt ih
    rw [Ordinal.add_le_iff_of_isSuccLimit Ordinal.isSuccLimit_omega0]
    intro b hb
    obtain ⟨k, rfl⟩ := Ordinal.lt_omega0.mp hb
    exact (hFinite k).le

/-- Visibility replacement is monotone in its label argument. -/
theorem extVisibilityReplace_mono (k i : ℕ) (hi : i ≤ k) :
    Monotone (fun x : ExtOrd => extVisibilityReplace x k i) := by
  have hOrd : Monotone (fun δ : Ordinal => visibilityReplace δ k i) := by
    intro γ δ hγδ
    by_cases hγ : finitePart γ < k
    · by_cases hδ : finitePart δ < k
      · simp only [visibilityReplace, hγ, hδ, ite_true, ordinalReplace]
        exact add_le_add (limitPart_mono hγδ) le_rfl
      · calc
          visibilityReplace γ k i ≤ δ :=
            visReplace_le_of_le_selfVis hγδ (Nat.not_lt.mp hδ) hi
          _ = visibilityReplace δ k i := by
            simp only [visibilityReplace, hδ, ite_false]
    · by_cases hδ : finitePart δ < k
      · simp only [visibilityReplace, hγ, hδ, ite_false, ite_true, ordinalReplace]
        have hLimitLe : limitPart γ ≤ limitPart δ := limitPart_mono hγδ
        have hLimitNe : limitPart γ ≠ limitPart δ := by
          intro hEq
          have hFiniteLe : finitePart γ ≤ finitePart δ := by
            have hDecomp : limitPart γ + (finitePart γ : Ordinal) ≤
                limitPart γ + (finitePart δ : Ordinal) := by
              calc
                limitPart γ + (finitePart γ : Ordinal) = γ := decomposition γ
                _ ≤ δ := hγδ
                _ = limitPart δ + (finitePart δ : Ordinal) := (decomposition δ).symm
                _ = limitPart γ + (finitePart δ : Ordinal) := by rw [hEq]
            exact_mod_cast (add_le_add_iff_left (limitPart γ)).mp hDecomp
          exact hγ (lt_of_le_of_lt hFiniteLe hδ)
        have hLimitLt : limitPart γ < limitPart δ :=
          lt_of_le_of_ne hLimitLe hLimitNe
        have hBlockSep : limitPart γ + Ordinal.omega0 ≤ limitPart δ :=
          add_omega0_le_of_nonsucc (isNonSuccessor_limitPart δ) hLimitLt
        have hGammaLtBlock : γ < limitPart γ + Ordinal.omega0 := by
          calc
            γ = limitPart γ + (finitePart γ : Ordinal) := (decomposition γ).symm
            _ < limitPart γ + Ordinal.omega0 :=
              (add_lt_add_iff_left (limitPart γ)).2
                (Ordinal.natCast_lt_omega0 (finitePart γ))
        exact hGammaLtBlock.le.trans (hBlockSep.trans le_self_add)
      · simp only [visibilityReplace, hγ, hδ, ite_false]
        exact hγδ
  intro x y hxy
  match x, y with
  | ⊥, _ => exact bot_le
  | some ⊤, ⊥ =>
      exact (not_le_of_gt (WithBot.bot_lt_coe (⊤ : WithTop Ordinal)) hxy).elim
  | some ⊤, some ⊤ => exact le_rfl
  | some ⊤, some (some δ) =>
      exact (not_le_of_gt (WithBot.coe_lt_coe.mpr (WithTop.coe_lt_top δ)) hxy).elim
  | some (some γ), ⊥ =>
      exact (not_le_of_gt (bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot γ)) hxy).elim
  | some (some γ), some ⊤ => exact le_top
  | some (some γ), some (some δ) =>
      exact WithBot.coe_le_coe.mpr <| WithTop.coe_le_coe.mpr <| hOrd <|
        WithTop.coe_le_coe.mp <| WithBot.coe_le_coe.mp hxy

/-- Greatest prescribed output at an input below `x`. -/
def finiteLowerEnvelope
    (s : Finset ExtOrd) (table : ExtOrd → ExtOrd) (x : ExtOrd) : ExtOrd :=
  s.sup fun y => if y ≤ x then table y else ⊥

theorem finiteLowerEnvelope_mono
    (s : Finset ExtOrd) (table : ExtOrd → ExtOrd) :
    Monotone (finiteLowerEnvelope s table) := by
  intro x y hxy
  apply Finset.sup_le
  intro a ha
  by_cases hax : a ≤ x
  · have hay : a ≤ y := hax.trans hxy
    have hterm := Finset.le_sup
      (s := s) (f := fun z => if z ≤ y then table z else ⊥) ha
    simpa only [finiteLowerEnvelope, hax, hay, ite_true] using hterm
  · simp only [finiteLowerEnvelope, hax, ite_false]
    exact bot_le

theorem finiteLowerEnvelope_bot
    (s : Finset ExtOrd) (table : ExtOrd → ExtOrd)
    (hBot : ∀ y ∈ s, y = ⊥ → table y = ⊥) :
    finiteLowerEnvelope s table ⊥ = ⊥ := by
  apply le_antisymm
  · apply Finset.sup_le
    intro y hy
    by_cases hyBot : y ≤ (⊥ : ExtOrd)
    · have hyEq : y = ⊥ := le_bot_iff.mp hyBot
      simp only [hyBot, ite_true, hBot y hy hyEq]
      exact le_rfl
    · simp only [hyBot, ite_false]
      exact le_rfl
  · exact bot_le

theorem finiteLowerEnvelope_source
    (s : Finset ExtOrd) (table : ExtOrd → ExtOrd)
    (hMono : ∀ a ∈ s, ∀ b ∈ s, a ≤ b → table a ≤ table b)
    {x : ExtOrd} (hx : x ∈ s) :
    finiteLowerEnvelope s table x = table x := by
  apply le_antisymm
  · apply Finset.sup_le
    intro y hy
    by_cases hyx : y ≤ x
    · simpa only [finiteLowerEnvelope, hyx, ite_true] using hMono y hy x hx hyx
    · simp only [hyx, ite_false]
      exact bot_le
  · have hterm := Finset.le_sup
      (s := s) (f := fun y => if y ≤ x then table y else ⊥) hx
    simpa only [finiteLowerEnvelope, le_refl, ite_true] using hterm

/-- **The bottom-aware orbit law**: at an active table point, either the value is `⊥`, or its
replacement is in the domain with the commuted value. -/
def FiniteShifterWeakOrbit
    (s : Finset ExtOrd) (table : ExtOrd → ExtOrd) (g : ℕ → ExtOrd) : Prop :=
  ∀ x ∈ s, ∀ k i, i ≤ k → table x ≤ g k →
    table x = ⊥ ∨
      (extVisibilityReplace x k i ∈ s ∧
        table (extVisibilityReplace x k i) = extVisibilityReplace (table x) k i)

/-- Every active point visible below a replaced input is controlled from
an old point below the original input.  This is the exact block-gap repair. -/
def FiniteShifterBlockBridge
    (s : Finset ExtOrd) (table : ExtOrd → ExtOrd) (g : ℕ → ExtOrd) : Prop :=
  ∀ x k, finiteLowerEnvelope s table x ≤ g k →
    ∀ i, i ≤ k → ∀ z ∈ s,
      z ≤ extVisibilityReplace x k i →
        table z = ⊥ ∨
          ∃ y ∈ s, y ≤ x ∧
            table z ≤ extVisibilityReplace (table y) k i

theorem finiteLowerEnvelope_visibility_le
    (s : Finset ExtOrd) (table : ExtOrd → ExtOrd) (g : ℕ → ExtOrd)
    (hOrbit : FiniteShifterWeakOrbit s table g)
    (x : ExtOrd) (k i : ℕ) (hi : i ≤ k)
    (hActive : finiteLowerEnvelope s table x ≤ g k) :
    extVisibilityReplace (finiteLowerEnvelope s table x) k i ≤
      finiteLowerEnvelope s table (extVisibilityReplace x k i) := by
  unfold finiteLowerEnvelope
  rw [Finset.apply_sup_eq_sup_comp_of_linearOrder
    (fun z : ExtOrd => extVisibilityReplace z k i)
    (extVisibilityReplace_mono k i hi) rfl]
  apply Finset.sup_le
  intro y hy
  by_cases hyx : y ≤ x
  · have hfy : table y ≤ finiteLowerEnvelope s table x := by
      have hterm := Finset.le_sup
        (s := s) (f := fun z => if z ≤ x then table z else ⊥) hy
      simpa only [finiteLowerEnvelope, hyx, ite_true] using hterm
    simp only [Function.comp_apply, hyx, ite_true]
    change extVisibilityReplace (table y) k i ≤
      s.sup (fun z => if z ≤ extVisibilityReplace x k i then table z else ⊥)
    rcases hOrbit y hy k i hi (hfy.trans hActive) with hbot | ⟨hmem, hcomm⟩
    · rw [hbot, extVisibilityReplace_bot]
      exact bot_le
    · have hinput : extVisibilityReplace y k i ≤ extVisibilityReplace x k i :=
        extVisibilityReplace_mono k i hi hyx
      have hterm := Finset.le_sup
        (s := s)
        (f := fun z => if z ≤ extVisibilityReplace x k i then table z else ⊥) hmem
      rw [← hcomm]
      simpa only [hinput, ite_true] using hterm
  · simp only [Function.comp_apply, hyx, ite_false]
    exact bot_le

theorem finiteLowerEnvelope_le_visibility
    (s : Finset ExtOrd) (table : ExtOrd → ExtOrd) (g : ℕ → ExtOrd)
    (hBridge : FiniteShifterBlockBridge s table g)
    (x : ExtOrd) (k i : ℕ) (hi : i ≤ k)
    (hActive : finiteLowerEnvelope s table x ≤ g k) :
    finiteLowerEnvelope s table (extVisibilityReplace x k i) ≤
      extVisibilityReplace (finiteLowerEnvelope s table x) k i := by
  unfold finiteLowerEnvelope
  apply Finset.sup_le
  intro z hz
  by_cases hzNew : z ≤ extVisibilityReplace x k i
  · rcases hBridge x k hActive i hi z hz hzNew with
      hzBot | ⟨y, hy, hyx, hzy⟩
    · simp only [hzNew, ite_true, hzBot]
      exact bot_le
    · have hterm := Finset.le_sup
        (s := s) (f := fun w => if w ≤ x then table w else ⊥) hy
      have hfy : table y ≤ s.sup (fun w => if w ≤ x then table w else ⊥) := by
        simpa only [hyx, ite_true] using hterm
      simp only [hzNew, ite_true]
      exact hzy.trans (extVisibilityReplace_mono k i hi hfy)
  · simp only [hzNew, ite_false]
    exact bot_le

/-- **The envelope commutes with replacement at active inputs**, from the weak orbit law and
the bridge. -/
theorem finiteLowerEnvelope_visibility_eq
    (s : Finset ExtOrd) (table : ExtOrd → ExtOrd) (g : ℕ → ExtOrd)
    (hOrbit : FiniteShifterWeakOrbit s table g)
    (hBridge : FiniteShifterBlockBridge s table g)
    (x : ExtOrd) (k i : ℕ) (hi : i ≤ k)
    (hActive : finiteLowerEnvelope s table x ≤ g k) :
    finiteLowerEnvelope s table (extVisibilityReplace x k i) =
      extVisibilityReplace (finiteLowerEnvelope s table x) k i := by
  apply le_antisymm
  · exact finiteLowerEnvelope_le_visibility s table g hBridge x k i hi hActive
  · exact finiteLowerEnvelope_visibility_le s table g hOrbit x k i hi hActive

/-- The canonical suppressor vanishes above every grade. -/
theorem finiteTargetSuppressor_eq_bot_of_lt
    {D : Type*} [Finite D] (grade : D → ℕ) (target : D → ExtOrd) {K k : ℕ}
    (hK : ∀ d, grade d ≤ K) (hk : K < k) : finiteTargetSuppressor grade target k = ⊥ := by
  let := Fintype.ofFinite D
  apply le_bot_iff.mp
  apply Finset.sup_le
  intro d _
  rw [ite_eq_right (by have := hK d; omega)]

/-- **Only the thresholds up to the maximal grade need solving**: for the canonical suppressor,
the weak orbit law at thresholds `≤ K` gives it at every threshold, the rest closing through the
bottom alternative. -/
theorem FiniteShifterWeakOrbit.of_bounded
    {D : Type*} [Finite D] (grade : D → ℕ) (target : D → ExtOrd) {K : ℕ}
    (hK : ∀ d, grade d ≤ K)
    (s : Finset ExtOrd) (table : ExtOrd → ExtOrd)
    (hbounded : ∀ x ∈ s, ∀ k i, k ≤ K → i ≤ k → table x ≤ finiteTargetSuppressor grade target k →
      table x = ⊥ ∨
        (extVisibilityReplace x k i ∈ s ∧
          table (extVisibilityReplace x k i) = extVisibilityReplace (table x) k i)) :
    FiniteShifterWeakOrbit s table (finiteTargetSuppressor grade target) := by
  intro x hx k i hi hActive
  by_cases hk : k ≤ K
  · exact hbounded x hx k i hk hi hActive
  · left
    rw [finiteTargetSuppressor_eq_bot_of_lt grade target hK (Nat.lt_of_not_ge hk)] at hActive
    exact le_bot_iff.mp hActive

/-- **A finite certificate for a faithful transformation.**  It has no global range-normalization
field: the orbit law is bottom-aware, and the bridge is the only condition on inputs outside the
domain. -/
structure FiniteBlockBridgeCertificate
    {D : Type*} [Finite D]
    (grade : D → ℕ) (source target : D → ExtOrd) where
  tableDomain : Finset ExtOrd
  table : ExtOrd → ExtOrd
  bottom : ∀ y ∈ tableDomain, y = ⊥ → table y = ⊥
  monotone : ∀ a ∈ tableDomain, ∀ b ∈ tableDomain,
    a ≤ b → table a ≤ table b
  orbit : FiniteShifterWeakOrbit tableDomain table
    (finiteTargetSuppressor grade target)
  bridge : FiniteShifterBlockBridge tableDomain table
    (finiteTargetSuppressor grade target)
  source_mem : ∀ d, source d ∈ tableDomain
  realizes : ∀ d, target d = min (table (source d))
    (finiteTargetSuppressor grade target (grade d))

/-- **The cashout**: a certificate for an orderly target is a faithful transformation, witnessed
by the canonical suppressor and the lower envelope of the table. -/
theorem FiniteBlockBridgeCertificate.transformsTo
    {D : Type*} [Finite D]
    {grade : D → ℕ} {source target : D → ExtOrd}
    (C : FiniteBlockBridgeCertificate grade source target)
    (hTarget : IsOrderly grade target) :
    TransformsTo grade source target := by
  refine ⟨finiteTargetSuppressor grade target,
    finiteLowerEnvelope C.tableDomain C.table,
    finiteTargetSuppressor_antitone grade target,
    finiteTargetSuppressor_selfVis grade target hTarget,
    finiteLowerEnvelope_bot C.tableDomain C.table C.bottom,
    finiteLowerEnvelope_mono C.tableDomain C.table, ?_, ?_⟩
  · intro x k hActive i hi
    exact finiteLowerEnvelope_visibility_eq
      C.tableDomain C.table (finiteTargetSuppressor grade target)
      C.orbit C.bridge x k i hi hActive
  · intro d
    rw [finiteLowerEnvelope_source C.tableDomain C.table C.monotone (C.source_mem d)]
    exact C.realizes d

end

end VaughtConjecture.Knight

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.RecodingTriangle
section _Consolidated_005

/-! # The `3 → 2 → 1` coherence triangle of the counted recoding

**Canonicality of construction-time sharp coding under iteration.**  Coding a row's grade-one
values directly at grade one, or first coding its grade-`≤ 2` values at grade two and then coding
the resulting witness's grade-one values at grade one, gives **literally the same grade-one
witness row** (`witness_comp_eq`), the same cap code (`capCode_comp_eq`), and decoders that agree
on the generated range, the cap, bottom, and every capped transformation image
(`decode_comp_eq`, `decode_comp_cap`, `decode_comp_bot`, `capped_row_eq`).  Beyond that, the two
decoders are equal on **all** of `ExtOrd` (`compShift_eq_shift`): this global equality is
load-bearing once cross-level locality is required at arbitrary level-one meet values, which
range over the whole grade-one alphabet below the cap.

This is a regression theorem for the recoding algebra of `Knight/CountedRecoding.lean`, not a
load-bearing interface: it certifies that iterated recoding introduces no path dependence, so a
triangular recursive construction may recode each lower level from whichever adjacent level it
likes.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-! ## The triangle

**Acceptance test** (reviewer, 2026-09-05): (1) direct and composite grade-one codes
agree on the generated value set; (2) the composite decoder equals the direct decoder on the
generated range, at the cap, and at `⊥`; (3) the transformation conclusions agree after capping;
(4) equality on the whole alphabet only as a bonus.

**Setting.**  A level-three row `F` on proper cells (values `⊥` or ordinals, self-visible at
each cell's grade, grades positive).  Write `S l` for its nonbottom values at cells of grade
`≤ l` and `φ := code 2 (S 2)` for the level-two coding of a value.

* **Direct route**: the grade-one witness of `F` codes each grade-one value `v ∈ S 1` as
  `code 1 (S 1) v`, decoded by `shift 1 (S 1) γ`.
* **Composite route**: the level-two witness `w₂` codes each value `u ∈ S 2` as `φ u`; its own
  grade-one values are `φ '' S 1` (`valuesAt_witness`), and its grade-one witness codes
  `φ v` as `code 1 (φ '' S 1) (φ v)`, decoded by `shift 1 (φ '' S 1) γ₂` (cap `γ₂ := capCode 2`)
  and then by `shift 2 (S 2) γ`.

**The key lemma** (`key_code_eq_psi`, `psi_strictMonoOn`): the grade-one key of `φ u` is the
image of the grade-one key of `u` under a map `ψ` that is strictly monotone on the grade-one keys
of `S 1` — because `φ` preserves finite parts up to `2`, hence the grade-one key partition (same
`ω`-block for finite part `1`, atomic for finite part `≥ 2`) and its order.  Therefore the key
counts agree (`blockOf_code_eq`) and so do the codes (`code_comp_eq`, acceptance 1): **the
composite grade-one witness is literally the direct one**.

(2) `decode_comp_eq` (generated range), `decode_comp_cap` (the cap), `decode_comp_bot`;
(3) `capped_row_eq`: the capped transformation images of the (common) witness row agree.
No independently chosen enumeration enters: every code is a count over a key set.

Construction-private (not root-exported).  Reviewer scout (2026-09-06), graduated as a
canonicality/regression theorem; the load-bearing interface is `Knight/CountedRecoding.lean`. -/

section Triangle

variable {P : Type*} [Fintype P] [DecidableEq P] (gradeP : P → ℕ)

/-- The ordinal under a nonbottom, non-top extended value (`0` otherwise). -/
def toOrd : ExtOrd → Ordinal.{0}
  | some (some α) => α
  | _ => 0

@[simp] theorem toOrd_ofOrd (α : Ordinal.{0}) : toOrd (ofOrd α) = α := rfl

/-- The nonbottom values of a row at cells of grade `≤ l`, as ordinals. -/
noncomputable def valuesAt (F : P → ExtOrd) (l : ℕ) : Finset Ordinal.{0} :=
  (((Finset.univ.filter fun c => gradeP c ≤ l).image F).filter fun x => x ≠ ⊥ ∧ x ≠ ⊤).image toOrd

omit [DecidableEq P] in
theorem mem_valuesAt {F : P → ExtOrd} {l : ℕ} {v : Ordinal.{0}} :
    v ∈ valuesAt gradeP F l ↔ ∃ c, gradeP c ≤ l ∧ F c = ofOrd v := by
  unfold valuesAt
  constructor
  · intro h
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp h
    obtain ⟨hx1, hx2, hx3⟩ := Finset.mem_filter.mp hx
    obtain ⟨c, hc, rfl⟩ := Finset.mem_image.mp hx1
    refine ⟨c, (Finset.mem_filter.mp hc).2, ?_⟩
    rcases ExtOrd.cases (F c) with h | h | ⟨α, h⟩
    · exact absurd h hx2
    · exact absurd h hx3
    · rw [h]; exact (congrArg ofOrd (toOrd_ofOrd α)).symm
  · rintro ⟨c, hc, hF⟩
    refine Finset.mem_image.mpr ⟨ofOrd v, Finset.mem_filter.mpr ⟨Finset.mem_image.mpr
      ⟨c, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hc⟩, hF⟩, ofOrd_ne_bot v, ofOrd_ne_top v⟩, rfl⟩

/-- The grade-`l` witness row of `F` over a value set `S`: the code at cells of grade `≤ l` with
a nonbottom value, `⊥` elsewhere. -/
noncomputable def witnessRow (F : P → ExtOrd) (l : ℕ) (S : Finset Ordinal.{0}) (c : P) : ExtOrd :=
  if gradeP c ≤ l then
    (match F c with
      | some (some α) => ofOrd (code l S α)
      | _ => ⊥)
  else ⊥

omit [Fintype P] [DecidableEq P] in
theorem witnessRow_ofOrd {F : P → ExtOrd} {l : ℕ} {S : Finset Ordinal.{0}} {c : P}
    (hc : gradeP c ≤ l) {α : Ordinal.{0}} (hF : F c = ofOrd α) :
    witnessRow gradeP F l S c = ofOrd (code l S α) := by
  unfold witnessRow; rw [ite_eq_left hc, hF]; rfl

omit [Fintype P] [DecidableEq P] in
theorem witnessRow_bot {F : P → ExtOrd} {l : ℕ} {S : Finset Ordinal.{0}} {c : P}
    (hc : gradeP c ≤ l) (hF : F c = ⊥) : witnessRow gradeP F l S c = ⊥ := by
  unfold witnessRow; rw [ite_eq_left hc, hF]

/-- A row whose values are self-visible at their cells' grades, with positive grades and no `⊤`. -/
structure OrderlyRow (F : P → ExtOrd) : Prop where
  pos : ∀ c, 1 ≤ gradeP c
  vis : ∀ c, SelfVis (gradeP c) (F c)
  ne_top : ∀ c, F c ≠ ⊤

variable {gradeP}

omit [DecidableEq P] in
/-- The values of `F` at grade-one cells have finite part `≥ 1`. -/
theorem finitePart_pos_of_mem {F : P → ExtOrd} (hF : OrderlyRow gradeP F) {v : Ordinal.{0}}
    (hv : v ∈ valuesAt gradeP F 1) : 1 ≤ finitePart v := by
  obtain ⟨c, hc, hFc⟩ := (mem_valuesAt gradeP).mp hv
  have h := hF.vis c
  rw [hFc, selfVis_ofOrd_iff] at h
  exact (hF.pos c).trans h

omit [DecidableEq P] in
theorem valuesAt_mono {F : P → ExtOrd} {l l' : ℕ} (h : l ≤ l') :
    valuesAt gradeP F l ⊆ valuesAt gradeP F l' := by
  intro v hv
  obtain ⟨c, hc, hFc⟩ := (mem_valuesAt gradeP).mp hv
  exact (mem_valuesAt gradeP).mpr ⟨c, hc.trans h, hFc⟩

omit [DecidableEq P] in
/-- **The grade-one values of the level-two witness are the level-two codes of the grade-one
values of `F`.** -/
theorem valuesAt_witness (F : P → ExtOrd) :
    valuesAt gradeP (witnessRow gradeP F 2 (valuesAt gradeP F 2)) 1 =
      (valuesAt gradeP F 1).image (code 2 (valuesAt gradeP F 2)) := by
  ext u
  rw [mem_valuesAt, Finset.mem_image]
  constructor
  · rintro ⟨c, hc, hw⟩
    unfold witnessRow at hw
    rw [ite_eq_left (by omega)] at hw
    rcases hF : F c with _ | _ | α
    · rw [hF] at hw
      change (⊥ : ExtOrd) = ofOrd u at hw
      exact absurd hw.symm (ofOrd_ne_bot u)
    · rw [hF] at hw
      change (⊥ : ExtOrd) = ofOrd u at hw
      exact absurd hw.symm (ofOrd_ne_bot u)
    · rw [hF] at hw
      have : ofOrd (code 2 (valuesAt gradeP F 2) α) = ofOrd u := hw
      rw [ofOrd_inj] at this
      exact ⟨α, (mem_valuesAt gradeP).mpr ⟨c, hc, hF⟩, this⟩
  · rintro ⟨v, hv, rfl⟩
    obtain ⟨c, hc, hFc⟩ := (mem_valuesAt gradeP).mp hv
    exact ⟨c, hc, witnessRow_ofOrd gradeP (by omega) hFc⟩

/-! ### The key lemma: level-two coding preserves the grade-one key structure -/

section KeyLemma

variable (S₂ : Finset Ordinal.{0})

/-- The image of a grade-one key under level-two coding. -/
noncomputable def psi (κ : Ordinal.{0}) : Ordinal.{0} :=
  if finitePart κ = 0 then Ordinal.omega0 * (blockOfKey 2 S₂ κ : ℕ)
  else Ordinal.omega0 * (blockOfKey 2 S₂ (keyOrd 2 κ) : ℕ) + 2

/-- `keyOrd 2 u` for a value with finite part `≤ 2` is its `ω`-block. -/
theorem keyOrd_two_of_le {u : Ordinal.{0}} (h : finitePart u ≤ 2) : keyOrd 2 u = limitPart u := by
  unfold keyOrd; rw [ite_eq_left h]

theorem keyOrd_two_of_gt {u : Ordinal.{0}} (h : 2 < finitePart u) : keyOrd 2 u = u := by
  unfold keyOrd; rw [ite_eq_right (by omega)]

theorem keyOrd_one_of_eq_one {u : Ordinal.{0}} (h : finitePart u = 1)
    : keyOrd 1 u = limitPart u := by
  unfold keyOrd; rw [ite_eq_left (by omega)]

theorem keyOrd_one_of_ge_two {u : Ordinal.{0}} (h : 2 ≤ finitePart u) : keyOrd 1 u = u := by
  unfold keyOrd; rw [ite_eq_right (by omega)]

/-- **The grade-one key of `φ u` is `ψ` of the grade-one key of `u`** (for `fp u ≥ 1`). -/
theorem key_code_eq_psi {u : Ordinal.{0}} (hu : 1 ≤ finitePart u) :
    keyOrd 1 (code 2 S₂ u) = psi S₂ (keyOrd 1 u) := by
  unfold code
  rcases Nat.lt_or_ge (finitePart u) 2 with h1 | h2
  · have hfp : finitePart u = 1 := by omega
    rw [keyOrd_one_of_eq_one hfp]
    have hmin : min (finitePart u) 2 = 1 := by rw [hfp]; rfl
    rw [hmin]
    unfold psi
    rw [ite_eq_left (finitePart_limitPart u)]
    unfold blockOf
    rw [keyOrd_two_of_le (by omega)]
    rw [keyOrd_one_of_eq_one (by rw [finitePart_mul_add])]
    rw [limitPart_mul_add]
  · rw [keyOrd_one_of_ge_two h2]
    have hmin : min (finitePart u) 2 = 2 := min_eq_right h2
    rw [hmin]
    unfold psi
    rw [ite_eq_right (by omega)]
    unfold blockOf
    rw [keyOrd_one_of_ge_two (by rw [finitePart_mul_add])]
    norm_cast

theorem keyOrd_two_le_of_le {u u' : Ordinal.{0}} (h : u ≤ u') : keyOrd 2 u ≤ keyOrd 2 u' := by
  unfold keyOrd
  split_ifs with h1 h2 h2
  · exact limitPart_mono h
  · exact (limitPart_le u).trans h
  · -- `fp u > 2 ≥ fp u'`, so `u < lp u'`
    rcases lt_or_ge (limitPart u) (limitPart u') with hlt | hge
    · rw [← limitPart_add_finitePart u]
      exact limitPart_add_nat_le_of_lt hlt _
    · have heq : limitPart u = limitPart u' := le_antisymm (limitPart_mono h) hge
      have := finitePart_le_of_le_of_limitPart_eq h heq
      omega
  · exact h

theorem psi_of_fp_one {u : Ordinal.{0}} (h : finitePart u = 1) :
    psi S₂ (keyOrd 1 u) = Ordinal.omega0 * (blockOfKey 2 S₂ (keyOrd 2 u) : ℕ) := by
  rw [keyOrd_one_of_eq_one h]
  unfold psi
  rw [ite_eq_left (finitePart_limitPart u), keyOrd_two_of_le (by omega)]

theorem psi_of_fp_ge_two {u : Ordinal.{0}} (h : 2 ≤ finitePart u) :
    psi S₂ (keyOrd 1 u) = Ordinal.omega0 * (blockOfKey 2 S₂ (keyOrd 2 u) : ℕ) + 2 := by
  rw [keyOrd_one_of_ge_two h]
  unfold psi
  rw [ite_eq_right (by omega)]

/-- Strict order of grade-one keys reflects to the values (for finite parts `≥ 1`). -/
theorem lt_of_keyOrd_one_lt {u u' : Ordinal.{0}} (hu : 1 ≤ finitePart u) (hu' : 1 ≤ finitePart u')
    (h : keyOrd 1 u < keyOrd 1 u') : u < u' := by
  have hne : u ≠ u' := by rintro rfl; exact lt_irrefl _ h
  rcases Nat.lt_or_ge (finitePart u) 2 with h1 | h2
  · have hfp : finitePart u = 1 := by omega
    rw [keyOrd_one_of_eq_one hfp] at h
    rcases Nat.lt_or_ge (finitePart u') 2 with h1' | h2'
    · have hfp' : finitePart u' = 1 := by omega
      rw [keyOrd_one_of_eq_one hfp'] at h
      have h1le := limitPart_add_nat_le_of_lt h 1
      have hu'eq : limitPart u' + ((1 : ℕ) : Ordinal) = u' := by
        have := limitPart_add_finitePart u'; rwa [hfp'] at this
      calc u = limitPart u + (finitePart u : ℕ) := (limitPart_add_finitePart u).symm
        _ = limitPart u + ((1 : ℕ) : Ordinal) := by rw [hfp]
        _ ≤ limitPart u' := h1le
        _ < limitPart u' + ((1 : ℕ) : Ordinal) := by
          rw [Nat.cast_one]; exact Order.lt_add_one_iff.mpr le_rfl
        _ = u' := hu'eq
    · rw [keyOrd_one_of_ge_two h2'] at h
      -- `lp u < u'`, `u = lp u + 1`, `u ≠ u'`
      rcases lt_or_ge (limitPart u) (limitPart u') with hlt | hge
      · refine lt_of_le_of_ne ?_ hne
        calc u = limitPart u + (finitePart u : ℕ) := (limitPart_add_finitePart u).symm
          _ ≤ limitPart u' := limitPart_add_nat_le_of_lt hlt _
          _ ≤ u' := limitPart_le u'
      · have hle : limitPart u ≤ limitPart u' := by
          have := limitPart_mono h.le
          rwa [limitPart_idem] at this
        have heq : limitPart u = limitPart u' := le_antisymm hle hge
        exact lt_of_le_of_ne (le_of_finitePart_le heq (by omega)) hne
  · rw [keyOrd_one_of_ge_two h2] at h
    rcases Nat.lt_or_ge (finitePart u') 2 with h1' | h2'
    · have hfp' : finitePart u' = 1 := by omega
      rw [keyOrd_one_of_eq_one hfp'] at h
      exact h.trans_le (limitPart_le u')
    · rw [keyOrd_one_of_ge_two h2'] at h
      exact h

/-- **`ψ` is strictly monotone on the grade-one keys of values of `S₂` with finite part `≥ 1`.** -/
theorem psi_lt_psi {u u' : Ordinal.{0}} (hu : 1 ≤ finitePart u) (hu' : 1 ≤ finitePart u')
    (hu₂ : u ∈ S₂) (hu'₂ : u' ∈ S₂) (h : keyOrd 1 u < keyOrd 1 u') :
    psi S₂ (keyOrd 1 u) < psi S₂ (keyOrd 1 u') := by
  have huu' : u < u' := lt_of_keyOrd_one_lt hu hu' h
  have hk2 : keyOrd 2 u ≤ keyOrd 2 u' := keyOrd_two_le_of_le huu'.le
  have hb : blockOfKey 2 S₂ (keyOrd 2 u) ≤ blockOfKey 2 S₂ (keyOrd 2 u') := blockOfKey_mono 2 S₂ hk2
  rcases Nat.lt_or_ge (blockOfKey 2 S₂ (keyOrd 2 u)) (blockOfKey 2 S₂ (keyOrd 2 u')) with hlt | hge
  · -- different level-two blocks: `ω·b + 2 < ω·(b + 1) ≤ ω·b'`
    have hupper : psi S₂ (keyOrd 1 u) ≤ Ordinal.omega0 * (blockOfKey 2 S₂ (keyOrd 2 u)
        : ℕ) + 2 := by
      rcases Nat.lt_or_ge (finitePart u) 2 with h1 | h2
      · rw [psi_of_fp_one S₂ (by omega)]; exact le_self_add
      · rw [psi_of_fp_ge_two S₂ h2]
    have hlower : Ordinal.omega0 * (blockOfKey 2 S₂ (keyOrd 2 u') : ℕ) ≤ psi S₂ (keyOrd 1 u') := by
      rcases Nat.lt_or_ge (finitePart u') 2 with h1 | h2
      · rw [psi_of_fp_one S₂ (by omega)]
      · rw [psi_of_fp_ge_two S₂ h2]; exact le_self_add
    refine hupper.trans_lt (lt_of_lt_of_le ?_ hlower)
    calc Ordinal.omega0 * (blockOfKey 2 S₂ (keyOrd 2 u) : ℕ) + 2
        < Ordinal.omega0 * (blockOfKey 2 S₂ (keyOrd 2 u) : ℕ) + Ordinal.omega0 := by
          exact (add_lt_add_iff_left _).mpr (Ordinal.natCast_lt_omega0 2)
      _ = Ordinal.omega0 * ((blockOfKey 2 S₂ (keyOrd 2 u) + 1 : ℕ) : Ordinal) := by
          rw [Nat.cast_succ, mul_add, mul_one]
      _ ≤ Ordinal.omega0 * (blockOfKey 2 S₂ (keyOrd 2 u') : ℕ) := by
          gcongr; exact_mod_cast hlt
  · -- same level-two block: same level-two key, so `fp u = 1`, `fp u' = 2`, same `ω`-block
    have hbe : blockOfKey 2 S₂ (keyOrd 2 u) = blockOfKey 2 S₂ (keyOrd 2 u') := le_antisymm hb hge
    have hke : keyOrd 2 u = keyOrd 2 u' :=
      blockOfKey_injOn 2 S₂ (keyOrd_mem_keys 2 S₂ hu₂) (keyOrd_mem_keys 2 S₂ hu'₂) hbe
    have hfu : finitePart u ≤ 2 := by
      by_contra hgt
      rw [keyOrd_two_of_gt (by omega)] at hke
      rcases Nat.lt_or_ge (finitePart u') 3 with h3 | h3
      · rw [keyOrd_two_of_le (by omega)] at hke
        have := congrArg finitePart hke
        rw [finitePart_limitPart] at this
        omega
      · rw [keyOrd_two_of_gt (by omega)] at hke
        exact absurd hke (ne_of_lt huu')
    have hfu' : finitePart u' ≤ 2 := by
      by_contra hgt
      rw [keyOrd_two_of_le hfu, keyOrd_two_of_gt (by omega)] at hke
      have := congrArg finitePart hke
      rw [finitePart_limitPart] at this
      omega
    rw [keyOrd_two_of_le hfu, keyOrd_two_of_le hfu'] at hke
    have hfpl := finitePart_le_of_le_of_limitPart_eq huu'.le hke
    have hne : finitePart u ≠ finitePart u' := by
      intro heq
      exact absurd (le_antisymm huu'.le (le_of_finitePart_le hke.symm heq.symm.le)) (ne_of_lt huu')
    have hfu1 : finitePart u = 1 := by omega
    have hfu2 : finitePart u' = 2 := by omega
    rw [psi_of_fp_one S₂ hfu1, psi_of_fp_ge_two S₂ (by omega), keyOrd_two_of_le hfu,
      keyOrd_two_of_le hfu', hke]
    exact lt_add_of_pos_right _ (by exact_mod_cast (Nat.succ_pos 1))

end KeyLemma

/-! ### Composition: the composite grade-one witness is the direct one -/

section Composition

variable {F : P → ExtOrd}

omit [DecidableEq P] in
theorem keys_image (hF : OrderlyRow gradeP F) :
    keys 1 ((valuesAt gradeP F 1).image (code 2 (valuesAt gradeP F 2))) =
      (keys 1 (valuesAt gradeP F 1)).image (psi (valuesAt gradeP F 2)) := by
  unfold keys
  rw [Finset.image_image, Finset.image_image]
  apply Finset.image_congr
  intro v hv
  exact key_code_eq_psi _ (finitePart_pos_of_mem hF (Finset.mem_coe.mp hv))

omit [DecidableEq P] in
theorem psi_strictMonoOn (hF : OrderlyRow gradeP F) :
    StrictMonoOn (psi (valuesAt gradeP F 2)) (keys 1 (valuesAt gradeP F 1)) := by
  intro κ hκ κ' hκ' hlt
  obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hκ)
  obtain ⟨u', hu', rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hκ')
  exact psi_lt_psi _ (finitePart_pos_of_mem hF hu) (finitePart_pos_of_mem hF hu')
    (valuesAt_mono (by omega) hu) (valuesAt_mono (by omega) hu') hlt

omit [DecidableEq P] in
/-- **The key counts agree**: the block of `ψ κ` in the composite key set is the block of `κ` in
the direct one. -/
theorem blockOfKey_psi (hF : OrderlyRow gradeP F) {κ : Ordinal.{0}}
    (hκ : κ ∈ keys 1 (valuesAt gradeP F 1)) :
    blockOfKey 1 ((valuesAt gradeP F 1).image (code 2 (valuesAt gradeP F 2)))
        (psi (valuesAt gradeP F 2) κ) =
      blockOfKey 1 (valuesAt gradeP F 1) κ := by
  unfold blockOfKey
  rw [keys_image hF]
  have hmono := psi_strictMonoOn hF
  have hfilt : ((keys 1 (valuesAt gradeP F 1)).image (psi (valuesAt gradeP F 2))).filter
      (fun κ' => κ' ≤ psi (valuesAt gradeP F 2) κ) =
      ((keys 1 (valuesAt gradeP F 1)).filter fun κ'' =>
          κ'' ≤ κ).image (psi (valuesAt gradeP F 2)) := by
    ext x
    simp only [Finset.mem_filter, Finset.mem_image]
    constructor
    · rintro ⟨⟨κ'', hκ'', rfl⟩, hle⟩
      exact ⟨κ'', ⟨hκ'', (hmono.le_iff_le (Finset.mem_coe.mpr hκ'')
          (Finset.mem_coe.mpr hκ)).mp hle⟩,
        rfl⟩
    · rintro ⟨κ'', ⟨hκ'', hle⟩, rfl⟩
      exact ⟨⟨κ'', hκ'', rfl⟩,
        hmono.monotoneOn (Finset.mem_coe.mpr hκ'') (Finset.mem_coe.mpr hκ) hle⟩
  rw [hfilt, Finset.card_image_of_injOn
    (hmono.injOn.mono (Finset.coe_subset.mpr (Finset.filter_subset _ _)))]

omit [DecidableEq P] in
/-- **Acceptance (1): the composite grade-one code of a grade-one value is the direct one.** -/
theorem code_comp_eq (hF : OrderlyRow gradeP F) {v : Ordinal.{0}} (hv : v ∈ valuesAt gradeP F 1) :
    code 1 ((valuesAt gradeP F 1).image (code 2 (valuesAt gradeP F 2)))
        (code 2 (valuesAt gradeP F 2) v) =
      code 1 (valuesAt gradeP F 1) v := by
  have hfp := finitePart_pos_of_mem hF hv
  have h1 : blockOf 1 ((valuesAt gradeP F 1).image (code 2 (valuesAt gradeP F 2)))
      (code 2 (valuesAt gradeP F 2) v) = blockOf 1 (valuesAt gradeP F 1) v := by
    unfold blockOf
    rw [key_code_eq_psi _ hfp, blockOfKey_psi hF (keyOrd_mem_keys 1 _ hv)]
  have h2 : finitePart (code 2 (valuesAt gradeP F 2) v) = min (finitePart v) 2 := by
    unfold code; rw [finitePart_mul_add]
  calc code 1 ((valuesAt gradeP F 1).image (code 2 (valuesAt gradeP F 2)))
        (code 2 (valuesAt gradeP F 2) v)
      = Ordinal.omega0 * (blockOf 1 ((valuesAt gradeP F 1).image (code 2 (valuesAt gradeP F 2)))
          (code 2 (valuesAt gradeP F 2) v) : ℕ) +
          (min (finitePart (code 2 (valuesAt gradeP F 2) v)) 1 : ℕ) := rfl
    _ = Ordinal.omega0 * (blockOf 1 (valuesAt gradeP F 1) v : ℕ) + (min (finitePart v) 1 : ℕ) := by
        rw [h1, h2]
        congr 1
        exact Nat.cast_inj.mpr (by omega)
    _ = code 1 (valuesAt gradeP F 1) v := rfl

omit [DecidableEq P] in
/-- The composite value set has the same number of keys, hence the same cap code. -/
theorem card_keys_comp (hF : OrderlyRow gradeP F) :
    (keys 1 ((valuesAt gradeP F 1).image (code 2 (valuesAt gradeP F 2)))).card =
      (keys 1 (valuesAt gradeP F 1)).card := by
  rw [keys_image hF, Finset.card_image_of_injOn (psi_strictMonoOn hF).injOn]

omit [DecidableEq P] in
theorem capCode_comp_eq (hF : OrderlyRow gradeP F) :
    capCode 1 ((valuesAt gradeP F 1).image (code 2 (valuesAt gradeP F 2))) =
      capCode 1 (valuesAt gradeP F 1) := by
  unfold capCode; rw [card_keys_comp hF]

omit [DecidableEq P] in
/-- **The composite grade-one witness row is literally the direct one.** -/
theorem witness_comp_eq (hF : OrderlyRow gradeP F) :
    witnessRow gradeP (witnessRow gradeP F 2 (valuesAt gradeP F 2)) 1
        (valuesAt gradeP (witnessRow gradeP F 2 (valuesAt gradeP F 2)) 1) =
      witnessRow gradeP F 1 (valuesAt gradeP F 1) := by
  funext c
  rw [valuesAt_witness]
  by_cases hc : gradeP c ≤ 1
  · rcases hFc : F c with _ | _ | α
    · rw [witnessRow_bot gradeP hc hFc, witnessRow_bot gradeP hc (witnessRow_bot gradeP
        (by omega) hFc)]
    · exact absurd hFc (hF.ne_top c)
    · have hα : F c = ofOrd α := hFc
      rw [witnessRow_ofOrd gradeP hc hα,
        witnessRow_ofOrd gradeP hc (witnessRow_ofOrd gradeP (by omega) hα),
        code_comp_eq hF ((mem_valuesAt gradeP).mpr ⟨c, hc, hα⟩)]
  · unfold witnessRow; rw [ite_eq_right hc, ite_eq_right hc]

/-! ### Decoder agreement on the generated range, the cap, and bottom -/

variable (γ : ExtOrd)

/-- The composite decoder: level-one codes to level-two codes (cap `capCode 2`), then to values. -/
noncomputable def compShift : ExtOrd → ExtOrd :=
  fun x => shift 2 (valuesAt gradeP F 2) γ
    (shift 1 ((valuesAt gradeP F 1).image (code 2 (valuesAt gradeP F 2)))
      (ofOrd (capCode 2 (valuesAt gradeP F 2))) x)

omit [DecidableEq P] in
/-- **Acceptance (2), generated range.** -/
theorem decode_comp_eq (hF : OrderlyRow gradeP F) {v : Ordinal.{0}} (hv : v ∈ valuesAt gradeP F 1) :
    compShift (gradeP := gradeP) (F := F) γ (ofOrd (code 1 (valuesAt gradeP F 1) v)) = ofOrd v ∧
    shift 1 (valuesAt gradeP F 1) γ (ofOrd (code 1 (valuesAt gradeP F 1) v)) = ofOrd v := by
  refine ⟨?_, shift_code 1 _ γ hv⟩
  unfold compShift
  rw [← code_comp_eq hF hv, shift_code 1 _ _ (Finset.mem_image_of_mem _ hv),
    shift_code 2 _ γ (valuesAt_mono (by omega) hv)]

omit [DecidableEq P] in
/-- **Acceptance (2), the cap.** -/
theorem decode_comp_cap (hF : OrderlyRow gradeP F) :
    compShift (gradeP := gradeP) (F := F) γ (ofOrd (capCode 1 (valuesAt gradeP F 1))) = γ ∧
    shift 1 (valuesAt gradeP F 1) γ (ofOrd (capCode 1 (valuesAt gradeP F 1))) = γ := by
  refine ⟨?_, shift_capCode 1 _ γ⟩
  unfold compShift
  rw [← capCode_comp_eq hF, shift_capCode 1, shift_capCode 2]

omit [DecidableEq P] in
/-- **Acceptance (2), bottom.** -/
theorem decode_comp_bot :
    compShift (gradeP := gradeP) (F := F) γ ⊥ = ⊥ ∧ shift 1 (valuesAt gradeP F 1) γ ⊥ = ⊥ :=
  ⟨by unfold compShift; rw [shift_bot, shift_bot], shift_bot 1 _ γ⟩

omit [DecidableEq P] in
/-- **Acceptance (3): the two decoders agree on the whole witness row**, hence on every capped
transformation image of it. -/
theorem decode_comp_witness (hF : OrderlyRow gradeP F) (c : P) :
    compShift (gradeP := gradeP) (F := F) γ (witnessRow gradeP F 1 (valuesAt gradeP F 1) c) =
      shift 1 (valuesAt gradeP F 1) γ (witnessRow gradeP F 1 (valuesAt gradeP F 1) c) := by
  by_cases hc : gradeP c ≤ 1
  · rcases hFc : F c with _ | _ | α
    · rw [witnessRow_bot gradeP hc hFc, (decode_comp_bot γ).1, (decode_comp_bot γ).2]
    · exact absurd hFc (hF.ne_top c)
    · have hα : F c = ofOrd α := hFc
      have hv := (mem_valuesAt gradeP).mpr ⟨c, hc, hα⟩
      rw [witnessRow_ofOrd gradeP hc hα, (decode_comp_eq γ hF hv).1, (decode_comp_eq γ hF hv).2]
  · have hb : witnessRow gradeP F 1 (valuesAt gradeP F 1) c = ⊥ := by
      unfold witnessRow; rw [ite_eq_right hc]
    rw [hb, (decode_comp_bot γ).1, (decode_comp_bot γ).2]

omit [DecidableEq P] in
theorem capped_row_eq (hF : OrderlyRow gradeP F) (g : ℕ → ExtOrd) (c : P) :
    min (compShift (gradeP := gradeP) (F := F) γ (witnessRow gradeP F 1 (valuesAt gradeP F 1) c))
        (g (gradeP c)) =
      min (shift 1 (valuesAt gradeP F 1) γ (witnessRow gradeP F 1 (valuesAt gradeP F 1) c))
        (g (gradeP c)) := by
  rw [decode_comp_witness γ hF c]

end Composition

/-! ### Global decoder equality

Load-bearing once locality is required at arbitrary level-one meet values (the mixed square of
`Knight/ThreeLevelFragment.lean`): the composite decoder equals the direct decoder on **all** of
`ExtOrd`, block by block through the key correspondence. -/

section Global

variable {F : P → ExtOrd}

theorem decodeIn_of_fp_zero (l : ℕ) {κ : Ordinal.{0}} (h : finitePart κ = 0) (j : ℕ) :
    decodeIn l κ j = κ + (min j l : ℕ) := by
  unfold decodeIn; rw [ite_eq_left h]

theorem decodeIn_of_fp_ne (l : ℕ) {κ : Ordinal.{0}} (h : finitePart κ ≠ 0) (j : ℕ) :
    decodeIn l κ j = κ := by
  unfold decodeIn; rw [ite_eq_right h]

omit [DecidableEq P] in
/-- On the block of a grade-one key, composite decoding agrees with direct decoding. -/
theorem shift_two_decodeIn_psi (hF : OrderlyRow gradeP F) {κ : Ordinal.{0}}
    (hκ : κ ∈ keys 1 (valuesAt gradeP F 1)) (γ : ExtOrd) (j : ℕ) :
    shift 2 (valuesAt gradeP F 2) γ (ofOrd (decodeIn 1 (psi (valuesAt gradeP F 2) κ) j)) =
      ofOrd (decodeIn 1 κ j) := by
  obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hκ
  have hfp := finitePart_pos_of_mem hF hv
  have hv₂ : v ∈ valuesAt gradeP F 2 := valuesAt_mono (by omega) hv
  rcases Nat.lt_or_ge (finitePart v) 2 with h1 | h2
  · -- `fp v = 1`: an `ω`-block key
    have hfp1 : finitePart v = 1 := by omega
    rw [psi_of_fp_one _ hfp1, keyOrd_two_of_le (by omega), keyOrd_one_of_eq_one hfp1]
    have hk2 : limitPart v ∈ keys 2 (valuesAt gradeP F 2) := by
      have := keyOrd_mem_keys 2 (valuesAt gradeP F 2) hv₂
      rwa [keyOrd_two_of_le (by omega)] at this
    set b := blockOfKey 2 (valuesAt gradeP F 2) (limitPart v) with hb
    rw [decodeIn_of_fp_zero 1 (finitePart_mul _), shift_ofOrd, blockIdx_mul_add]
    have hble : b ≤ (keys 2 (valuesAt gradeP F 2)).card := blockOfKey_le _ _ _
    rw [ite_eq_right (fun h => absurd (by exact_mod_cast h
        : (keys 2 (valuesAt gradeP F 2)).card + 1 ≤ b)
      (by omega))]
    rw [keyAt_eq_of_mem 2 _ hk2]
    simp only
    rw [finitePart_mul_add, decodeIn_of_fp_zero 2 (finitePart_limitPart v),
      decodeIn_of_fp_zero 1 (finitePart_limitPart v)]
    congr 2
    exact Nat.cast_inj.mpr (by omega)
  · -- `fp v ≥ 2`: an atomic grade-one key
    rw [psi_of_fp_ge_two _ h2, keyOrd_one_of_ge_two h2]
    set b := blockOfKey 2 (valuesAt gradeP F 2) (keyOrd 2 v) with hb
    have hfp2 : finitePart (Ordinal.omega0 * (b : ℕ) + 2) = 2 := by
      have := finitePart_mul_add b 2; rwa [Nat.cast_ofNat] at this
    have hbi : blockIdx (Ordinal.omega0 * (b : ℕ) + 2) = b := by
      have := blockIdx_mul_add b 2; rwa [Nat.cast_ofNat] at this
    rw [decodeIn_of_fp_ne 1 (by rw [hfp2]; omega), shift_ofOrd, hbi]
    have hble : b ≤ (keys 2 (valuesAt gradeP F 2)).card := blockOfKey_le _ _ _
    rw [ite_eq_right (fun h => absurd (by exact_mod_cast h
        : (keys 2 (valuesAt gradeP F 2)).card + 1 ≤ b)
      (by omega))]
    rw [keyAt_eq_of_mem 2 _ (keyOrd_mem_keys 2 _ hv₂)]
    simp only
    rw [hfp2, decodeIn_of_fp_ne 1 (by omega)]
    rcases Nat.lt_or_ge (finitePart v) 3 with h3 | h3
    · have hfp2' : finitePart v = 2 := by omega
      rw [keyOrd_two_of_le (by omega), decodeIn_of_fp_zero 2 (finitePart_limitPart v)]
      congr 1
      conv_rhs => rw [← limitPart_add_finitePart v]
      rw [hfp2']
      rfl
    · rw [keyOrd_two_of_gt (by omega), decodeIn_of_fp_ne 2 (by omega)]

omit [DecidableEq P] in
/-- **Global decoder equality**: the composite decoder is the direct one on all of `ExtOrd`. -/
theorem compShift_eq_shift (hF : OrderlyRow gradeP F) (γ : ExtOrd) (x : ExtOrd) :
    compShift (gradeP := gradeP) (F := F) γ x = shift 1 (valuesAt gradeP F 1) γ x := by
  unfold compShift
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rw [shift_bot, shift_bot, shift_bot]
  · rw [shift_top, shift_top, shift_capCode]
  · have hK := card_keys_comp hF
    rw [shift_ofOrd 1 _ _ α]
    rw [shift_ofOrd 1 (valuesAt gradeP F 1) γ α]
    rw [hK]
    split_ifs with h
    · exact shift_capCode 2 _ γ
    · obtain ⟨n, hn, hnle⟩ := exists_nat_of_lt_card 1 (valuesAt gradeP F 1) (not_le.mp h)
      rw [hn]
      rcases Nat.eq_zero_or_pos n with rfl | hpos
      · rw [Nat.cast_zero, keyAt_zero, keyAt_zero]
        exact shift_bot 2 _ γ
      · obtain ⟨κ, hκ, hk, hbκ⟩ := keyAt_nat_eq_some 1 (valuesAt gradeP F 1) hpos hnle
        have hψ : keyAt 1 ((valuesAt gradeP F 1).image (code 2 (valuesAt gradeP F 2))) n =
            some (psi (valuesAt gradeP F 2) κ) := by
          have hmem : psi (valuesAt gradeP F 2) κ ∈
              keys 1 ((valuesAt gradeP F 1).image (code 2 (valuesAt gradeP F 2))) := by
            rw [keys_image hF]; exact Finset.mem_image_of_mem _ hκ
          have := keyAt_eq_of_mem 1 _ hmem
          rw [blockOfKey_psi hF hκ, hbκ] at this
          exact this
        rw [hk, hψ]
        simp only
        exact shift_two_decodeIn_psi hF hκ γ (finitePart α)

end Global

end Triangle

end VaughtConjecture.Knight

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.RowFactorization
section _Consolidated_006

/-! # Whole-lower-row factorization through an owned witness gives mixed-grade locality

Consistency of a designed row at a higher-grade cell `x` asks, at every lower controller `y`, for
a transformation of the row of `y` onto the row of `x` capped at `E_x(y)`.  Rather than a list of
mixed-grade equations, the invariant proposed in simplify.md §8 is **factorization of the entire
lower row through an owned lower witness**: `x` designates, at each lower grade `j`, a witness
`w` of grade `j` over its whole scope and a monotone **decoder** `Dec` with

    E_x(z) = Dec (E_w(z))       for every cell `z` of grade at most `j`.               (13)

If the same-grade rows of `w` and `y` agree below their meet value `a = E_w(y)`,

    min (E_w(z), a) = min (E_y(z), a)       for every `z` below `y`,                  (14)

then, since `E_x(y) = Dec a` and `Dec` is monotone (so preserves minima),

    min (E_x(z), E_x(y)) = Dec (min (E_w(z), a)) = Dec (min (E_y(z), a))
                         = min (Dec (E_y(z)), Dec a),                                  (15)

which **is** the locality witness at `y`: shifter `Dec`, step suppressor with cap `Dec a` up to
grade `j` (`⊥` above), self-visible because `Dec a = E_x(y)` is a label of a grade-`j` cell of
an orderly row.  `locality_of_factorization` proves this; `consistent_of_factorization` packages
it: a row whose every lower controller is served by some owned witness and decoder in this way
respects the semantics on its lower set — the consistency half of arbitrary-depth assembly under
the stated representation invariants.  Cap closure, availability toward full scope, and
bountifulness are not addressed.

The decoder hypotheses are exactly the clauses of a Def. 2.3.9 shifter under the cap: `Dec ⊥ =
⊥`, monotone, with `⊥` outputs stable under visibility replacement of the input (so that the
suppressor's `⊥` above grade `j` is compatible with clause 5; the counted decoder of
`Knight/CountedRecoding.lean` sends its whole zero block to `⊥`, so it does not reflect `⊥`),
and commuting with visibility replacement at thresholds `≤ j` under the cap.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open CellScheme Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

/-! ## Step suppressors and decoders -/

/-- The **step suppressor** with cap `c` at grades `≤ j` and `⊥` above. -/
def stepSuppressor (j : ℕ) (c : ExtOrd) (i : ℕ) : ExtOrd := if i ≤ j then c else ⊥

theorem stepSuppressor_of_le {j : ℕ} {c : ExtOrd} {i : ℕ} (h : i ≤ j) :
    stepSuppressor j c i = c := by
  simp only [stepSuppressor, h, ↓reduceIte]

theorem stepSuppressor_of_lt {j : ℕ} {c : ExtOrd} {i : ℕ} (h : j < i) :
    stepSuppressor j c i = ⊥ := by
  simp only [stepSuppressor, not_le.mpr h, ↓reduceIte]

/-- The step suppressor is antitone. -/
theorem stepSuppressor_anti (j : ℕ) (c : ExtOrd) {n m : ℕ} (hnm : n < m) :
    stepSuppressor j c m ≤ stepSuppressor j c n := by
  by_cases hm : m ≤ j
  · rw [stepSuppressor_of_le hm, stepSuppressor_of_le (hnm.le.trans hm)]
  · rw [stepSuppressor_of_lt (not_le.mp hm)]
    exact bot_le

/-- The step suppressor with a cap self-visible at `j` is self-visible at every grade. -/
theorem stepSuppressor_selfVis {j : ℕ} {c : ExtOrd} (hc : SelfVis j c) (n : ℕ) :
    SelfVis n (stepSuppressor j c n) := by
  by_cases hn : n ≤ j
  · rw [stepSuppressor_of_le hn]
    exact selfVis_mono hc hn
  · rw [stepSuppressor_of_lt (not_le.mp hn)]
    exact extVisibilityReplace_bot n n

/-- A **decoder** at grade `j` under the cap `c`: a shifter fixing `⊥`, monotone, reflecting `⊥`,
and commuting with visibility replacement at thresholds `≤ j` under the cap. -/
structure Decoder (j : ℕ) (c : ExtOrd) where
  /-- The decoding map. -/
  toFun : ExtOrd → ExtOrd
  /-- It fixes `⊥`. -/
  bot : toFun ⊥ = ⊥
  /-- It is monotone. -/
  mono : Monotone toFun
  /-- `⊥` outputs are stable under visibility replacement of the input. -/
  bot_evr : ∀ (a : ExtOrd) (k i : ℕ), toFun a = ⊥ → toFun (extVisibilityReplace a k i) = ⊥
  /-- Clause 5 under the cap, at thresholds `≤ j`. -/
  comm : ∀ (a : ExtOrd) (k : ℕ), k ≤ j → toFun a ≤ c → ∀ i ≤ k,
    toFun (extVisibilityReplace a k i) = extVisibilityReplace (toFun a) k i

/-! ## Factorization data at one lower controller -/

/-- The cell `z` below `x` of grade `≤ j` as a cell below the full-scope witness at grade `j`. -/
def toWitness {x : Cell D} {w : D.below (D.cell x)} {j : ℕ}
    (hw : D.cell w.1 = ((D.cell x).1, j)) (z : D.below (D.cell x)) (hz : D.grade z.1 ≤ j) :
    D.below (D.cell w.1) :=
  ⟨z.1, by rw [hw]; exact ⟨z.2.1, hz⟩⟩

@[simp] theorem toWitness_val {x : Cell D} {w : D.below (D.cell x)} {j : ℕ}
    (hw : D.cell w.1 = ((D.cell x).1, j)) (z : D.below (D.cell x)) (hz : D.grade z.1 ≤ j) :
    (toWitness hw z hz).1 = z.1 := rfl

/-- **Factorization of the row of `x` at the controller `y`** through the owned witness `w` at
grade `j` with decoder `Dec`: (13) on every cell of grade `≤ j`, and (14) below `y`. -/
structure Factorization (sem : Semantics D) (x : Cell D) (y : D.below (D.cell x)) where
  /-- The lower grade. -/
  j : ℕ
  /-- `y` has grade `j`. -/
  grade_y : D.grade y.1 = j
  /-- The owned witness. -/
  w : D.below (D.cell x)
  /-- … over the whole scope of `x`, at grade `j`. -/
  cell_w : D.cell w.1 = ((D.cell x).1, j)
  /-- The decoder, capped at `E_x(y)`. -/
  Dec : Decoder j (sem.E x y)
  /-- **(13)**: the row of `x` factors through the row of `w` on cells of grade `≤ j`. -/
  factor : ∀ (z : D.below (D.cell x)) (hz : D.grade z.1 ≤ j),
    sem.E x z = Dec.toFun (sem.E w.1 (toWitness cell_w z hz))
  /-- **(14)**: the rows of `w` and `y` agree below the meet value `a = E_w(y)`. -/
  meet : ∀ z : D.below (D.cell y.1),
    min (sem.E w.1 (toWitness cell_w (below.incl y z) (by
      rw [show D.grade (below.incl y z).1 = D.grade z.1 from rfl]
      exact (z.2.2 : D.grade z.1 ≤ D.grade y.1).trans grade_y.le)))
      (sem.E w.1 (toWitness cell_w y grade_y.le)) =
    min (sem.E y.1 z) (sem.E w.1 (toWitness cell_w y grade_y.le))

variable {sem : Semantics D} {x : Cell D} {y : D.below (D.cell x)}

/-- **(15): factorization gives the locality witness at `y`.**  The row of `y` transforms, by the
decoder and the step suppressor, onto the row of `x` capped at `E_x(y)`. -/
theorem Factorization.locality (F : Factorization sem x y) :
    TransformsTo (fun d : D.below (D.cell y.1) => D.grade d.1) (sem.E y.1)
      (fun d => min (sem.E x (below.incl y d)) (sem.E x y)) := by
  -- the meet value and the cap
  set a : ExtOrd := sem.E F.w.1 (toWitness F.cell_w y F.grade_y.le) with ha
  have hxy : sem.E x y = F.Dec.toFun a := F.factor y F.grade_y.le
  have hsv : SelfVis F.j (sem.E x y) := by
    have := sem.orderly x y
    dsimp only at this
    rw [F.grade_y] at this
    exact this.symm
  refine ⟨stepSuppressor F.j (sem.E x y), F.Dec.toFun, fun n m hnm => ?_, fun n => ?_,
    F.Dec.bot, F.Dec.mono, fun b k hbk i hik => ?_, fun d => ?_⟩
  · exact stepSuppressor_anti _ _ hnm
  · exact (stepSuppressor_selfVis hsv n).symm
  · by_cases hk : k ≤ F.j
    · rw [stepSuppressor_of_le hk] at hbk
      exact F.Dec.comm b k hk hbk i hik
    · rw [stepSuppressor_of_lt (not_le.mp hk)] at hbk
      have hb : F.Dec.toFun b = ⊥ := le_bot_iff.mp hbk
      rw [F.Dec.bot_evr b k i hb, hb, extVisibilityReplace_bot]
  · have hgr : D.grade (below.incl y d).1 ≤ F.j :=
      (d.2.2 : D.grade d.1 ≤ D.grade y.1).trans F.grade_y.le
    change min (sem.E x (below.incl y d)) (sem.E x y) =
      min (F.Dec.toFun (sem.E y.1 d)) (stepSuppressor F.j (sem.E x y) (D.grade d.1))
    have hgr' : D.grade d.1 ≤ F.j := hgr
    rw [stepSuppressor_of_le hgr', F.factor (below.incl y d) hgr]
    calc min (F.Dec.toFun (sem.E F.w.1 (toWitness F.cell_w (below.incl y d) hgr))) (sem.E x y)
        = min (F.Dec.toFun (sem.E F.w.1 (toWitness F.cell_w (below.incl y d) hgr)))
            (F.Dec.toFun a) := congrArg _ hxy
      _ = F.Dec.toFun (min (sem.E F.w.1 (toWitness F.cell_w (below.incl y d) hgr)) a) :=
            (F.Dec.mono.map_min).symm
      _ = F.Dec.toFun (min (sem.E y.1 d) a) := by rw [F.meet d]
      _ = min (F.Dec.toFun (sem.E y.1 d)) (F.Dec.toFun a) := F.Dec.mono.map_min
      _ = min (F.Dec.toFun (sem.E y.1 d)) (sem.E x y) := by rw [← hxy]

/-! ## Consistency of a factored row -/

/-- **Consistency from factorization**: a row that is orderly, is served at every lower controller
by a factorization, and has availability on its lower set, respects the semantics there. -/
theorem consistent_of_factorization (sem : Semantics D) (x : Cell D)
    (hF : ∀ y : D.below (D.cell x), Nonempty (Factorization sem x y))
    (hav : ∀ Sig Xi₀ : D.below (D.cell x), D.scope Sig.1 ⊆ D.scope Xi₀.1 →
      D.grade Sig.1 = D.grade Xi₀.1 →
      ∃ Xi : D.below (D.cell x), D.cell Xi.1 = D.cell Xi₀.1 ∧ sem.E x Sig ≤ sem.E x Xi) :
    RespectsSemanticsBelow sem (D.cell x) (sem.E x) where
  orderly := sem.orderly x
  locality y := (hF y).some.locality
  availability := hav

end VaughtConjecture.Knight

end

end _Consolidated_006
