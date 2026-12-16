/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Knight.Part10
public import VaughtConjecture.Knight.Part12
public import VaughtConjecture.Knight.Part16
public import VaughtConjecture.Knight.Part17
public import VaughtConjecture.Knight.Part21
public import VaughtConjecture.Knight.Part22
public import VaughtConjecture.Knight.Part23
public import VaughtConjecture.Knight.Part24

/-!
# `VaughtConjecture.Knight.Part25`

Consolidated from 38 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.RelativeLadderRankRendering
section _Consolidated_001

/-! # Rendering a new numerical table on a retained ladder anchor

Only field ranks are identified. The installed rows continue to use the birth
catalogue, while the rendered vector reads the incoming numerical values.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.RelativeLadderLayer
open Transform Value ExtOrd LadderScalarRendering
noncomputable section
variable {ι X Q : Type*} [DecidableEq ι] [Fintype X] [Fintype Q] {A : Finset ι}
variable (D : CellScheme A) (sem : Semantics D) (hA : 0 < A.card)
  (field : Cell D → X) (fields : Q → X → ExtOrd) (hp : ∀ d, D.scope d ≠ A)

def renderWith (a : Q) (p : X → ExtOrd) (C : ExtOrd) :
    Cell (carrier D hA (X := X) (Q := Q)) → ExtOrd :=
  image D hA field fields a (LadderScalarRendering.level (values p) C)

theorem renderWith_old (a : Q) (p : X → ExtOrd) (C : ExtOrd)
    (hr : ∀ x, ranks fields a x = fieldRank p x) (d : Cell D) :
    renderWith D hA field fields a p C (old D hA d) = p (field d) := by
  simp only [renderWith, image, rankIndex_old, hr, field_readback]

theorem renderWith_bound (a : Q) (p : X → ExtOrd) {C : ExtOrd}
    (hC : ∀ x, p x ≤ C) (d : Cell (carrier D hA (X := X) (Q := Q))) :
    renderWith D hA field fields a p C d ≤ C := level_le (values_bound hC) _

theorem renderWith_respects {j : ℕ} (a : Q) (p : X → ExtOrd) {C : ExtOrd}
    (hr : ∀ x, ranks fields a x = fieldRank p x)
    (hC : ∀ x, p x ≤ C) (hv : ∀ x, SelfVis 1 (p x)) (hvis : SelfVis 1 C)
    (ha : RespectsSemanticsBelow sem (A, j) (fun d => p (field d.1))) :
    RespectsSemanticsBelow (rows D sem hA field fields hp) (A, j)
      (fun d => renderWith D hA field fields a p C d.1) := by
  by_cases hz : C = ⊥
  · have he (d : Cell (carrier D hA (X := X) (Q := Q))) :
        renderWith D hA field fields a p C d = ⊥ :=
      le_bot_iff.mp ((renderWith_bound D hA field fields a p hC d).trans_eq hz)
    simp only [he]
    exact ⟨fun _ => (selfVis_bot _).symm, fun c => by
      simpa only [min_self] using TransformsTo.to_bot ((rows D sem hA field fields hp).E c.1),
      fun _ t _ _ => ⟨t, rfl, le_rfl⟩⟩
  · apply image_respects D sem hA field fields hp a _ (level_mono (values_bound hC))
      (level_zero _ _) (level_visible hv hvis)
      (fun _ hi _ => level_pos (bot_not_values _) (values_bound hC) hz hi)
    simpa only [hr, field_readback] using ha

/-- Agreement includes unused rungs and shadows of every retained anchor. -/
theorem renderWith_agreement {a b : Q} {p q : X → ExtOrd} {C h : ExtOrd}
    (hra : ∀ x, ranks fields a x = fieldRank p x)
    (hrb : ∀ x, ranks fields b x = fieldRank q x)
    (ha : ∀ x, p x ≤ C) (hb : ∀ x, q x ≤ C) (hC : h ≤ C)
    (hag : ∀ x, min (p x) h = min (q x) h)
    (d : Cell (carrier D hA (X := X) (Q := Q))) :
    min (renderWith D hA field fields a p C d) h =
      min (renderWith D hA field fields b q C d) h := by
  rcases cell_cases D hA d with ⟨d, rfl⟩ | ⟨v, rfl⟩
  · rw [renderWith_old D hA field fields a p C hra,
      renderWith_old D hA field fields b q C hrb]; exact hag _
  · have hh := render_cap_agreement (L := rungs (X := X)) (ranks fields)
      (a := a) (b := b) le_rfl hra hrb ha hb hC hag v
    change min (LadderScalarRendering.level (values p) C
      (rankIndex D hA field fields a (added D hA v))) h = _
    rw [rankIndex_added]
    change min (LadderScalarRendering.level (values p) C
      (SupportLadderRows.index (ranks fields) a v)) h =
      min (LadderScalarRendering.level (values q) C
        (rankIndex D hA field fields b (added D hA v))) h
    rw [rankIndex_added]
    exact hh

theorem renderWith_supported (a : Q) (p : X → ExtOrd) (C : ExtOrd)
    (d : Cell (carrier D hA (X := X) (Q := Q))) :
    renderWith D hA field fields a p C d = ⊥ ∨
      (∃ x, renderWith D hA field fields a p C d = p x) ∨
      renderWith D hA field fields a p C d = C := by
  rcases level_supported (values p) C (rankIndex D hA field fields a d) with hz | hm | hc
  · exact Or.inl hz
  · obtain ⟨_, x, hx⟩ := mem_values.mp hm
    exact Or.inr (Or.inl ⟨x, hx.symm⟩)
  · exact Or.inr (Or.inr hc)

end
end VaughtConjecture.Knight.RelativeLadderLayer

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.RelativeLadderDecodedPrefix
section _Consolidated_002

/-! # Decoded agreement on the complete installed ladder

The two renderings use one fixed outer ceiling. Scalar agreement and fixation
imply agreement on every actual occurrence, not just original readouts. Support
and the raw physical prefix are derived from the complete rank table. In
particular there is no shortness hypothesis on the long grade-one tips.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.RelativeLadderLayer
open Transform Value ExtOrd LadderScalarRendering
noncomputable section
variable {ι X Q : Type*} [DecidableEq ι] [Fintype X] [Fintype Q] {A : Finset ι}
variable (D : CellScheme A) (hA : 0 < A.card)
  (field : Cell D → X) (fields : Q → X → ExtOrd)

/-- Complete physical receipt, including unused ranks, foreign rungs and all
ceiling parents. No physical-support or physical-agreement premise is required. -/
theorem renderWith_decoded_agreement {a b : Q} {p q : X → ExtOrd} {C h : ExtOrd}
    (hra : ∀ x, ranks fields a x = fieldRank p x)
    (hrb : ∀ x, ranks fields b x = fieldRank q x)
    (ha : ∀ x, p x ≤ C) (hb : ∀ x, q x ≤ C) (hC : h ≤ C)
    (hag : ∀ x, min (p x) h = min (q x) h)
    {σ : ExtOrd → ExtOrd} (hm : Monotone σ) (hbot : σ ⊥ = ⊥)
    (hreach : h ≤ σ h) (hfix : ∀ x, p x < h → σ (p x) = p x)
    (d : Cell (carrier D hA (X := X) (Q := Q))) :
    min (σ (renderWith D hA field fields b q C d)) h =
      min (renderWith D hA field fields a p C d) h := by
  let u := renderWith D hA field fields a p C d
  let v := renderWith D hA field fields b q C d
  have hpref : min u h = min v h :=
    renderWith_agreement D hA field fields hra hrb ha hb hC hag d
  have hcap : min (σ u) h = min u h := by
    by_cases hu : u < h
    · have he : σ u = u := by
        rcases renderWith_supported D hA field fields a p C d with hz | ⟨x, hx⟩ | hc
        · change u = ⊥ at hz
          rw [hz, hbot]
        · change u = p x at hx
          rw [hx] at hu ⊢
          exact hfix x hu
        · exact (not_lt_of_ge hC (hc ▸ hu)).elim
      rw [he]
    · have hle := le_of_not_gt hu
      rw [min_eq_right hle, min_eq_right (hreach.trans (hm hle))]
  calc
    min (σ v) h = min (σ (min v h)) h := by
      rw [hm.map_min, min_assoc, min_eq_right hreach]
    _ = min (σ (min u h)) h := by rw [hpref]
    _ = min (σ u) h := by rw [hm.map_min, min_assoc, min_eq_right hreach]
    _ = min u h := hcap

/-- Once original restrictions are lawful, the actual installed rows are lawful
after decoding. Lawfulness transport is used once, after all cap equations.
Neither selected renderings at different grades nor short ladder tips are used. -/
theorem renderWith_decoded_respects (sem : Semantics D) (hp : ∀ d, D.scope d ≠ A)
    {j k : ℕ} (hjk : j ≤ k) {a b : Q} {p q : X → ExtOrd} {C h : ExtOrd}
    (hra : ∀ x, ranks fields a x = fieldRank p x)
    (hrb : ∀ x, ranks fields b x = fieldRank q x)
    (ha : ∀ x, p x ≤ C) (hb : ∀ x, q x ≤ C) (hC : h ≤ C)
    (hvp : ∀ x, SelfVis 1 (p x)) (hvq : ∀ x, SelfVis 1 (q x)) (hvC : SelfVis 1 C)
    (hlp : RespectsSemanticsBelow sem (A, j) (fun d => p (field d.1)))
    (hlq : RespectsSemanticsBelow sem (A, j) (fun d => q (field d.1)))
    (hag : ∀ x, min (p x) h = min (q x) h)
    {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop k) σ) (hpos : h ≠ ⊥)
    (hreach : h ≤ σ h) (hfix : ∀ x, p x < h → σ (p x) = p x) :
    RespectsSemanticsBelow (rows D sem hA field fields hp) (A, j)
      (fun d => σ (renderWith D hA field fields b q C d.1)) := by
  have hp' := renderWith_respects D sem hA field fields hp a p hra ha hvp hvC hlp
  have hq' := renderWith_respects D sem hA field fields hp b q hrb hb hvq hvC hlq
  exact SharpWitnessComposition.map_respects_of_positive_cap_agreement hq' hp'
    (fun d => d.2.2.trans hjk) (SharpWitnessComposition.boundedMap_of_witness hσ) hpos
    (fun d => renderWith_decoded_agreement D hA field fields hra hrb ha hb hC hag
      hσ.mono hσ.bot hreach hfix d.1)

end
end VaughtConjecture.Knight.RelativeLadderLayer

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.LowOnlyLadderRepair
section _Consolidated_003

/-! # LOW repairs retain the entire padded ladder prefix

The fixed index set is the full canonical admitted catalogue at the chosen birth
grade. Replacement membership is constructed by the existing LOW fibres and the
protected inverse. The installed rank rows are not changed or filtered by a
lifting request. All coordinates, including unused and foreign rungs, use the
same external ceiling before and after repair.

This proves physical source receipts, not extraction from an arbitrary ambient
or unrestricted lifting on a higher LOW tower. It does not promote birth-grade
profiles to higher-grade admission.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnly.Family
open Transform Value ExtOrd AmalgamationPlan CappedDonor CanonicalPairedInverse
open RelativeLadderLayer
noncomputable section
variable {n K j B : ℕ} {P C : SemScheme n} (F : Family P C K)

def catalogue (j : ℕ) : Set (Field P C → ExtOrd) :=
  {a | a ∈ CanonicalPairedProfiles.inventory (Field P C) j ∧
    ∃ S : State P C, F.Admissible j S ∧ S.profile = a}

theorem catalogue_finite (j : ℕ) : (F.catalogue j).Finite :=
  (CanonicalPairedProfiles.inventory_finite (Field P C) j).subset (fun _ h => h.1)

abbrev Anchor (j : ℕ) := {a // a ∈ F.catalogue j}

instance (j : ℕ) : Fintype (F.Anchor j) := (F.catalogue_finite j).fintype

def fields (j : ℕ) (a : F.Anchor j) : Field P C → ExtOrd := a.val

/-- The same ceiling is used by both physical renderings, even at unused ranks. -/
def ladderCeiling (j B : ℕ) : ExtOrd :=
  max (grid j B) (PairedSlotProfiles.sourceCeiling j (Field P C))

theorem anchor_bound (a : F.Anchor j) (d : Field P C) :
    F.fields j a d ≤ ladderCeiling (P := P) (C := C) j B :=
  (CanonicalPairedProfiles.inventory_bound _ _ a.property.1 d).trans (le_max_right _ _)

variable {F}

def ProtectedRepair.anchor {a : Field P C → ExtOrd} {S : State P C}
    (r : F.ProtectedRepair a S j B) : F.Anchor j :=
  ⟨r.encoded.profile, r.canonical, r.encoded, r.admitted, rfl⟩

section Physical
variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
  (D : CellScheme A) (hA : 0 < A.card) (field : Cell D → Field P C)

/-- Actual original occurrences decode literally, including top. -/
theorem ProtectedRepair.ladder_readback {a : Field P C → ExtOrd} {S : State P C}
    (r : F.ProtectedRepair a S j B) (d : Cell D) :
    r.decoder (selected D hA field (F.fields j) r.anchor
      (ladderCeiling (P := P) (C := C) j B) (old D hA d)) = S.profile (field d) := by
  rw [selected_old]
  exact r.readback _

/-- No caller-supplied physical support or physical agreement: both are derived
from the full rank table on the unchanged carrier. -/
theorem ProtectedRepair.ladder_caps {a : F.Anchor j} {S : State P C}
    (r : F.ProtectedRepair a.val S j B)
    (d : Cell (carrier D hA (X := Field P C) (Q := F.Anchor j))) :
    min (r.decoder (selected D hA field (F.fields j) r.anchor
      (ladderCeiling (P := P) (C := C) j B) d)) (grid j B) =
    min (selected D hA field (F.fields j) a
      (ladderCeiling (P := P) (C := C) j B) d) (grid j B) := by
  exact renderWith_decoded_agreement D hA field (F.fields j)
    (a := a) (b := r.anchor) (fun _ => rfl) (fun _ => rfl)
    (F.anchor_bound a) (F.anchor_bound r.anchor) (le_max_left _ _)
    (fun x => (r.prefix_eq x).symm) r.witness.mono r.witness.bot r.reaches r.boundary_fixed d

/-- Private repair constructs the member of the fixed catalogue and all physical
prefix receipts. Only the lawful original prescription and its scalar cap
compatibility are inputs; the future vector is retained by the fibre. -/
theorem private_ladder_repair (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S) (hc : S.profile ∈ CanonicalPairedProfiles.inventory (Field P C) j)
    {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v)
    (hag : ∀ d, min (v d) (grid j B) = min (S.lowerC j d) (grid j B)) :
    ∃ S' : State P C, F.Admissible j S' ∧ S'.lowerC j = v ∧ S.FutureEq j S' ∧
      ∃ r : F.ProtectedRepair S.profile S' j B,
        ∀ d : Cell (carrier D hA (X := Field P C) (Q := F.Anchor j)),
          min (r.decoder (selected D hA field (F.fields j) r.anchor
            (ladderCeiling (P := P) (C := C) j B) d)) (grid j B) =
          min (selected D hA field (F.fields j) ⟨S.profile, hc, S, hS, rfl⟩
            (ladderCeiling (P := P) (C := C) j B) d) (grid j B) := by
  obtain ⟨S', hS', hv', _, hf, ⟨r⟩⟩ := F.private_protected_repair hj hS hc hv hag
  exact ⟨S', hS', hv', hf, r, ProtectedRepair.ladder_caps D hA field
    (a := ⟨S.profile, hc, S, hS, rfl⟩) r⟩

/-- The other direction consumes donor release, with identical physical receipts. -/
theorem donor_ladder_repair (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S) (hc : S.profile ∈ CanonicalPairedProfiles.inventory (Field P C) j)
    {u : P.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u)
    (hag : ∀ d, min (u d) (grid j B) = min (S.lowerP j d) (grid j B)) :
    ∃ S' : State P C, F.Admissible j S' ∧ S'.lowerP j = u ∧ S.FutureEq j S' ∧
      ∃ r : F.ProtectedRepair S.profile S' j B,
        ∀ d : Cell (carrier D hA (X := Field P C) (Q := F.Anchor j)),
          min (r.decoder (selected D hA field (F.fields j) r.anchor
            (ladderCeiling (P := P) (C := C) j B) d)) (grid j B) =
          min (selected D hA field (F.fields j) ⟨S.profile, hc, S, hS, rfl⟩
            (ladderCeiling (P := P) (C := C) j B) d) (grid j B) := by
  obtain ⟨S', hS', hu', _, hf, ⟨r⟩⟩ := F.donor_protected_repair hj hS hc hu hag
  exact ⟨S', hS', hu', hf, r, ProtectedRepair.ladder_caps D hA field
    (a := ⟨S.profile, hc, S, hS, rfl⟩) r⟩

end Physical
end
end VaughtConjecture.Knight.LowOnly.Family

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.LowOnlyGradeOneSource
section _Consolidated_004

/-! # From an actual grade-one chart to an admitted LOW replacement

The separator and lawful encoding are constructed, not alignment hypotheses.
The complete LOW fibre supplies the replacement, and bounded decoding orders
the literal prescription. The physical lift consuming this producer is separate.
The rank-table and bounded interpolation proofs are reused from the checked
fixed receiving construction, without importing its LOW/HIGH family.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnly.Family
open Transform Value ExtOrd CappedDonor CanonicalPairedInverse
open LadderScalarRendering SharpWitnessComposition
noncomputable section
variable {n K : ℕ} {P C : SemScheme n} (F : Family P C K)

theorem Admissible.profile_visible_one {S : State P C} (hS : F.Admissible 1 S)
    (d : Field P C) : SelfVis 1 (S.profile d) := by
  rcases d with d | d | d
  · by_cases hd : 1 < P.scheme.grade d
    · exact hS.futureP d hd
    · have hg : P.scheme.grade d = 1 := le_antisymm (not_lt.mp hd) (P.scheme.grade_pos d)
      exact hg ▸ (hS.lawfulP.orderly
        ⟨d, Finset.subset_univ _, by
          have := F.gap.K_pos; have := F.gap.K_le
          change P.scheme.grade d ≤ min 1 n
          omega⟩).symm
  · by_cases hd : 1 < C.scheme.grade d
    · exact hS.futureC d hd
    · have hg : C.scheme.grade d = 1 := le_antisymm (not_lt.mp hd) (C.scheme.grade_pos d)
      exact hg ▸ (hS.lawfulC.orderly
        ⟨d, Finset.subset_univ _, by
          have := F.gap.K_pos; have := F.gap.K_le
          change C.scheme.grade d ≤ min 1 n
          omega⟩).symm
  · simpa only [State.profile, min_eq_left (Nat.succ_le_of_lt F.gap.K_pos)] using hS.cutoff

theorem anchor_visible_one (a : F.Anchor 1) (d : Field P C) :
    SelfVis 1 (F.fields 1 a d) := by
  obtain ⟨S, hS, he⟩ := a.property.2
  change SelfVis 1 (a.val d)
  rw [← he]
  exact hS.profile_visible_one F d

/-- A positive visible canonical grade-one field is an actual grid endpoint. -/
theorem anchor_grid_one (a : F.Anchor 1) (d : Field P C)
    (hd : F.fields 1 a d ≠ ⊥) : ∃ B, grid 1 B = F.fields 1 a d := by
  rcases (ExtOrd.mem_codedAlphabet_iff.mp
    (CanonicalPairedProfiles.inventory_coded _ _ a.property.1 d)) with hz | ⟨b, i, _, _, he⟩
  · exact (hd hz).elim
  have hvis := F.anchor_visible_one a d
  have hs := CanonicalPairedProfiles.inventory_short _ _ a.property.1 d
  change SelfVis 1 (a.val d) at hvis
  rw [he, selfVis_ofOrd_iff] at hvis
  rw [he] at hs
  simp only [Short, ofOrd_ne_bot, ofOrd_ne_top, false_or, ofOrd_inj] at hs
  obtain ⟨_, rfl, hs⟩ := hs
  have hf : finitePart (Ordinal.omega0 * b + i) = i := by
    simpa only [limitPart_omega0_mul] using
      finitePart_limitPart_add_nat (Ordinal.omega0 * b) i
  rw [hf] at hvis hs
  have hi : i = 1 := le_antisymm hs hvis
  subst i
  exact ⟨b, he.symm⟩

local instance : Fintype (C.scheme.below (effC n 1)) := Fintype.ofFinite _

/-- The chart, prescription and original cap determine a lawful encoded private
source and an actual member of the unchanged birth-grade catalogue. -/
theorem exists_private_rank_repair (a : F.Anchor 1) {σ : ExtOrd → ExtOrd}
    (hσ : Witness (gTop 1) σ)
    {p : C.scheme.below (effC n 1) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (effC n 1) p)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (σ (SupportLadderRows.source (RelativeLadderLayer.rungs
        (X := Field P C)) (fieldRank a.val (.inr (.inl d.1))))) γ = min (p d) γ)
    (c : C.scheme.below (effC n 1)) (hactive : γ < p c) :
    ∃ b : F.Anchor 1, ∃ ν : ExtOrd → ExtOrd, ∃ B : ℕ,
      BoundedMap 1 ν ∧
      (∀ f, a.val f < grid 1 B ↔
        σ (SupportLadderRows.source (RelativeLadderLayer.rungs (X := Field P C))
          (fieldRank a.val f)) < γ) ∧
      (∀ d, ν (b.val (.inr (.inl d.1))) = p d) ∧
      ∀ f, min (a.val f) (grid 1 B) = min (b.val f) (grid 1 B) := by
  classical
  let H := RelativeLadderLayer.rungs (X := Field P C)
  let v : Field P C → ExtOrd := fun f => σ (SupportLadderRows.source H (fieldRank a.val f))
  let high := Finset.univ.filter (fun f => γ ≤ v f)
  have hact : γ ≤ v (.inr (.inl c.1)) :=
    min_eq_right_iff.mp ((hag c).trans (min_eq_right hactive.le))
  obtain ⟨f, hf, hmin⟩ := Finset.exists_min_image high a.val
    ⟨.inr (.inl c.1), Finset.mem_filter.mpr ⟨Finset.mem_univ _, hact⟩⟩
  have hfg : γ ≤ v f := (Finset.mem_filter.mp hf).2
  have hbot (x) (hx : a.val x = ⊥) : v x = ⊥ := by
    simp only [v, fieldRank, hx, rank_bot (bot_not_values _), SupportLadderRows.source_zero,
      hσ.bot]
  have hfb : a.val f ≠ ⊥ := fun hz => hpos.not_ge (hfg.trans_eq (hbot f hz))
  obtain ⟨B, hB⟩ := F.anchor_grid_one a f hfb
  have hcut (d) : a.val d < grid 1 B ↔ v d < γ := by
    rw [hB]
    constructor
    · intro hd
      by_contra hn
      exact hd.not_ge (hmin d (Finset.mem_filter.mpr ⟨Finset.mem_univ _, not_lt.mp hn⟩))
    · intro hd
      by_contra hn
      exact hd.not_ge (hfg.trans (hσ.mono (SupportLadderRows.source_mono H
        (rank_mono (values a.val) (not_lt.mp hn)))))
  let s : C.scheme.below (effC n 1) → ExtOrd := fun d => a.val (.inr (.inl d.1))
  have halign (d) (hd : γ < p d) : grid 1 B ≤ s d := by
    apply not_lt.mp
    intro hl
    have hh := (hcut (.inr (.inl d.1))).mp hl
    have he := hag d
    rw [min_eq_left hh.le, min_eq_right hd.le] at he
    exact hh.ne he
  have hroom : grid 1 B < ofOrd (Ordinal.omega0 * (↑(B + 1) : Ordinal)) :=
    ofOrd_lt_ofOrd.mpr (code_add_lt_mul (Nat.cast_lt.mpr (Nat.lt_succ_self B)) 1)
  obtain ⟨S, hS, heS⟩ := a.property.2
  have hs : RespectsSemanticsBelow C.rows (effC n 1) s := by
    have he : s = S.lowerC 1 := funext (fun d => (congrFun heS (.inr (.inl d.1))).symm)
    exact he ▸ hS.lawfulC
  let p' := AlignedCutEncoding.encode s p 1 (B + 1) (grid 1 B) γ
  have hp' : RespectsSemanticsBelow C.rows (effC n 1) p' :=
    AlignedCutEncoding.encode_respects hs hp (fun d => d.2.2.trans (min_le_left _ _))
      (grid_visible 1 B) (ofOrd_ne_bot _) hγ hroom halign
  have hp'cap (d) : min (p' d) (grid 1 B) = min (S.lowerC 1 d) (grid 1 B) := by
    rw [show S.lowerC 1 d = s d from congrFun heS (.inr (.inl d.1))]
    exact AlignedCutEncoding.encode_cap s p hroom halign d
  have hcanon : S.profile ∈ CanonicalPairedProfiles.inventory (Field P C) 1 :=
    heS.symm ▸ a.property.1
  obtain ⟨T, _, hT, _, _, ⟨r⟩⟩ := F.private_protected_repair (by decide) hS hcanon hp' hp'cap
  obtain ⟨τ, hτ, hτcut, hτread⟩ := ReceivingCutDecoder.exists_chart
    (F.anchor_visible_one a)
    (fun f => CappedDonor.Ref.selfVis_map hσ le_rfl (SupportLadderRows.source_visible _ _))
    (grid_visible 1 B) (ofOrd_ne_bot _) hγ
    (fun f g h => hσ.mono (SupportLadderRows.source_mono H (rank_mono (values a.val) h)))
    hbot hcut
  let μ := PaddedSourceDecoder.extend (RelativePrefixEncoding.inventory p γ) 1 (B + 1) τ γ
  have hμ : BoundedMap 1 μ := ReceivingCutDecoder.extend_bounded _ hτ hγ
  have hμread (d) : μ (p' d) = p d := by
    apply AlignedCutEncoding.decode_encode s p hτ.mono hroom hτcut.ge
    intro e
    have hh := hτread (.inr (.inl e.1))
    change τ (s e) = min (v (.inr (.inl e.1))) γ at hh
    rw [hh, min_assoc, min_self]
    exact hag e
  let ν := μ ∘ r.decoder
  have hν : BoundedMap 1 ν := by
    refine ⟨by dsimp only [ν, Function.comp_apply]; rw [r.witness.bot, hμ.bot],
      hμ.mono.comp r.witness.mono, ?_⟩
    intro x k i hk hi
    dsimp only [ν, Function.comp_apply]
    rw [r.witness.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi,
      hμ.comm _ k i hk hi]
  refine ⟨r.anchor, ν, B, hν, hcut, ?_, ?_⟩
  · intro d
    change μ (r.decoder (r.encoded.profile (.inr (.inl d.1)))) = p d
    rw [r.readback]
    exact (congrArg μ (congrFun hT d)).trans (hμread d)
  · intro f
    exact (congrArg (fun z => min (z f) (grid 1 B)) heS).symm.trans (r.prefix_eq f).symm

end
end VaughtConjecture.Knight.LowOnly.Family

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.LowOnlyDonorGradeOneSource
section _Consolidated_005

/-! # Donor-side source repair from an actual grade-one chart

The first-reaching represented cut and rank decoding follow
`LowOnlyGradeOneSource.exists_private_rank_repair`. The lawfulness input is the
actual donor restriction, and the asymmetric step consumes
`donor_protected_repair`. The LOW family and its two face roles are never swapped.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnly.Family
open Transform Value ExtOrd CappedDonor CanonicalPairedInverse
open LadderScalarRendering SharpWitnessComposition
noncomputable section
variable {n K : ℕ} {P C : SemScheme n} (F : Family P C K)

local instance donorSourceFintype : Fintype (P.scheme.below (effC n 1)) := Fintype.ofFinite _

/-- The chart, prescription and original cap determine a lawful encoded donor
source and an actual member of the unchanged birth-grade catalogue. -/
theorem exists_donor_rank_repair (a : F.Anchor 1) {σ : ExtOrd → ExtOrd}
    (hσ : Witness (gTop 1) σ)
    {p : P.scheme.below (effC n 1) → ExtOrd}
    (hp : RespectsSemanticsBelow P.rows (effC n 1) p)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (σ (SupportLadderRows.source (RelativeLadderLayer.rungs
        (X := Field P C)) (fieldRank a.val (.inl d.1)))) γ = min (p d) γ)
    (c : P.scheme.below (effC n 1)) (hactive : γ < p c) :
    ∃ b : F.Anchor 1, ∃ ν : ExtOrd → ExtOrd, ∃ B : ℕ,
      BoundedMap 1 ν ∧
      (∀ f, a.val f < grid 1 B ↔
        σ (SupportLadderRows.source (RelativeLadderLayer.rungs (X := Field P C))
          (fieldRank a.val f)) < γ) ∧
      (∀ d, ν (b.val (.inl d.1)) = p d) ∧
      ∀ f, min (a.val f) (grid 1 B) = min (b.val f) (grid 1 B) := by
  classical
  let H := RelativeLadderLayer.rungs (X := Field P C)
  let v : Field P C → ExtOrd := fun f => σ (SupportLadderRows.source H (fieldRank a.val f))
  let high := Finset.univ.filter (fun f => γ ≤ v f)
  have hact : γ ≤ v (.inl c.1) :=
    min_eq_right_iff.mp ((hag c).trans (min_eq_right hactive.le))
  obtain ⟨f, hf, hmin⟩ := Finset.exists_min_image high a.val
    ⟨.inl c.1, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hact⟩⟩
  have hfg : γ ≤ v f := (Finset.mem_filter.mp hf).2
  have hbot (x) (hx : a.val x = ⊥) : v x = ⊥ := by
    simp only [v, fieldRank, hx, rank_bot (bot_not_values _), SupportLadderRows.source_zero,
      hσ.bot]
  have hfb : a.val f ≠ ⊥ := fun hz => hpos.not_ge (hfg.trans_eq (hbot f hz))
  obtain ⟨B, hB⟩ := F.anchor_grid_one a f hfb
  have hcut (d) : a.val d < grid 1 B ↔ v d < γ := by
    rw [hB]
    constructor
    · intro hd
      by_contra hn
      exact hd.not_ge (hmin d (Finset.mem_filter.mpr ⟨Finset.mem_univ _, not_lt.mp hn⟩))
    · intro hd
      by_contra hn
      exact hd.not_ge (hfg.trans (hσ.mono (SupportLadderRows.source_mono H
        (rank_mono (values a.val) (not_lt.mp hn)))))
  let s : P.scheme.below (effC n 1) → ExtOrd := fun d => a.val (.inl d.1)
  have halign (d) (hd : γ < p d) : grid 1 B ≤ s d := by
    apply not_lt.mp
    intro hl
    have hh := (hcut (.inl d.1)).mp hl
    have he := hag d
    rw [min_eq_left hh.le, min_eq_right hd.le] at he
    exact hh.ne he
  have hroom : grid 1 B < ofOrd (Ordinal.omega0 * (↑(B + 1) : Ordinal)) :=
    ofOrd_lt_ofOrd.mpr (code_add_lt_mul (Nat.cast_lt.mpr (Nat.lt_succ_self B)) 1)
  obtain ⟨S, hS, heS⟩ := a.property.2
  have hs : RespectsSemanticsBelow P.rows (effC n 1) s := by
    have he : s = S.lowerP 1 := funext (fun d => (congrFun heS (.inl d.1)).symm)
    exact he ▸ hS.lawfulP
  let p' := AlignedCutEncoding.encode s p 1 (B + 1) (grid 1 B) γ
  have hp' : RespectsSemanticsBelow P.rows (effC n 1) p' :=
    AlignedCutEncoding.encode_respects hs hp (fun d => d.2.2.trans (min_le_left _ _))
      (grid_visible 1 B) (ofOrd_ne_bot _) hγ hroom halign
  have hp'cap (d) : min (p' d) (grid 1 B) = min (S.lowerP 1 d) (grid 1 B) := by
    rw [show S.lowerP 1 d = s d from congrFun heS (.inl d.1)]
    exact AlignedCutEncoding.encode_cap s p hroom halign d
  have hcanon : S.profile ∈ CanonicalPairedProfiles.inventory (Field P C) 1 :=
    heS.symm ▸ a.property.1
  obtain ⟨T, _, hT, _, _, ⟨r⟩⟩ := F.donor_protected_repair (by decide) hS hcanon hp' hp'cap
  obtain ⟨τ, hτ, hτcut, hτread⟩ := ReceivingCutDecoder.exists_chart
    (F.anchor_visible_one a)
    (fun f => CappedDonor.Ref.selfVis_map hσ le_rfl (SupportLadderRows.source_visible _ _))
    (grid_visible 1 B) (ofOrd_ne_bot _) hγ
    (fun f g h => hσ.mono (SupportLadderRows.source_mono H (rank_mono (values a.val) h)))
    hbot hcut
  let μ := PaddedSourceDecoder.extend (RelativePrefixEncoding.inventory p γ) 1 (B + 1) τ γ
  have hμ : BoundedMap 1 μ := ReceivingCutDecoder.extend_bounded _ hτ hγ
  have hμread (d) : μ (p' d) = p d := by
    apply AlignedCutEncoding.decode_encode s p hτ.mono hroom hτcut.ge
    intro e
    have hh := hτread (.inl e.1)
    change τ (s e) = min (v (.inl e.1)) γ at hh
    rw [hh, min_assoc, min_self]
    exact hag e
  let ν := μ ∘ r.decoder
  have hν : BoundedMap 1 ν := by
    refine ⟨by dsimp only [ν, Function.comp_apply]; rw [r.witness.bot, hμ.bot],
      hμ.mono.comp r.witness.mono, ?_⟩
    intro x k i hk hi
    dsimp only [ν, Function.comp_apply]
    rw [r.witness.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi,
      hμ.comm _ k i hk hi]
  refine ⟨r.anchor, ν, B, hν, hcut, ?_, ?_⟩
  · intro d
    change μ (r.decoder (r.encoded.profile (.inl d.1))) = p d
    rw [r.readback]
    exact (congrArg μ (congrFun hT d)).trans (hμread d)
  · intro f
    exact (congrArg (fun z => min (z f) (grid 1 B)) heS).symm.trans (r.prefix_eq f).symm

end
end VaughtConjecture.Knight.LowOnly.Family

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.LowOnlyGradeOneLift
section _Consolidated_006

/-! # Positive-cap private lifting on the padded LOW grade-one layer

The old-boundary interpretation and occurrence map are explicit inputs. No
physical source lawfulness, source cut, replacement anchor, alignment, output
lawfulness or predecessor lift is supplied. Actual installed ladder lawfulness
is derived from the original-boundary interpretation. This module makes no
claim about higher layers or bottom-cap supply.

The rank-table endgame follows `ReceivingGradeOneActiveLift`, specialized here
to the LOW birth-grade catalogue and the actual `RelativeLadderLayer` rows.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnly.Family
open Transform Value ExtOrd CappedDonor CanonicalPairedInverse
open LadderScalarRendering SharpWitnessComposition RelativeLadderLayer
noncomputable section
variable {n K : ℕ} {P C : SemScheme n} (F : Family P C K)
variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
  (D : CellScheme A) (sem : Semantics D) (hA : 0 < A.card)
  (field : Cell D → Field P C) (hproper : ∀ d, D.scope d ≠ A)
  (hboundary : ∀ S : State P C, F.Admissible 1 S →
    RespectsSemanticsBelow sem (A, 1) (fun d => S.profile (field d.1)))
  (incl : C.scheme.below (effC n 1) → D.below (A, 1))
  (hfield : ∀ (S : State P C), F.Admissible 1 S → ∀ d,
    S.profile (field (incl d).1) = S.v d.1)

local notation "L" => carrier D hA (X := Field P C) (Q := F.Anchor 1)
local notation "E" => rows D sem hA field (F.fields 1) hproper
local notation "H" => rungs (X := Field P C)
local instance : Fintype (C.scheme.below (effC n 1)) := Fintype.ofFinite _

def privateAt (d : C.scheme.below (effC n 1)) : (L).below (A, 1) :=
  ⟨old D hA (incl d).1, by rw [old_index]; exact (incl d).2⟩

include hfield in
theorem anchor_private (a : F.Anchor 1) (d : C.scheme.below (effC n 1)) :
    F.fields 1 a (field (incl d).1) = a.val (.inr (.inl d.1)) := by
  obtain ⟨S, hs, he⟩ := a.property.2
  change a.val (field (incl d).1) = a.val (.inr (.inl d.1))
  rw [← he]
  exact hfield S hs d

def leafSource (a : F.Anchor 1) (d : Cell L) : ExtOrd :=
  image D hA field (F.fields 1) a (SupportLadderRows.source H) d

theorem leafSource_eq (a : F.Anchor 1) (d : Cell L) :
    leafSource F D hA field a d = ladderRow D hA field (F.fields 1)
      (SupportLadderRows.leaf (Nat.succ_pos _) a) d := by
  simp only [leafSource, ladderRow]
  rfl

include hfield in
theorem leafSource_private (a : F.Anchor 1) (d : C.scheme.below (effC n 1)) :
    leafSource F D hA field a (privateAt F D hA incl d).1 =
      SupportLadderRows.source H (fieldRank a.val (.inr (.inl d.1))) := by
  simp only [leafSource, privateAt, image, rankIndex_old, ranks, fieldRank,
    anchor_private F D field incl hfield a d]
  rfl

include hboundary in
theorem leafSource_lawful (a : F.Anchor 1) :
    RespectsSemanticsBelow E (A, 1) (fun d => leafSource F D hA field a d.1) := by
  simp only [leafSource_eq]
  apply ladder_respects D sem hA field (F.fields 1) hproper _ _
  intro b
  obtain ⟨S, hs, he⟩ := b.property.2
  have hv : (fun d : D.below (A, 1) => F.fields 1 b (field d.1)) =
      (fun d => S.profile (field d.1)) := funext (fun d => (congrFun he _).symm)
  exact hv ▸ hboundary S hs

include hboundary hfield in
/-- Arbitrary-input active lifting. All replacement/source data are constructed;
the hypotheses describe only the original boundary and the actual input query. -/
theorem private_active_lift
    {p : C.scheme.below (effC n 1) → ExtOrd} {q : (L).below (A, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (effC n 1) p)
    (hq : RespectsSemanticsBelow E (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (q (privateAt F D hA incl d)) γ = min (p d) γ)
    (c : C.scheme.below (effC n 1)) (hactive : γ < p c) :
    ∃ w : (L).below (A, 1) → ExtOrd, RespectsSemanticsBelow E (A, 1) w ∧
      (∀ d, w (privateAt F D hA incl d) = p d) ∧ ∀ d, min (w d) γ = min (q d) γ := by
  classical
  let Z := (zero : State P C).normalize 1
  have hz := F.normalize_admissible (by decide : 1 ≤ 1) (F.zero_admissible 1)
  have hzc : Z.profile ∈ CanonicalPairedProfiles.inventory (Field P C) 1 :=
    normalize_inventory 1 (fun d => by cases d with
      | inl d => exact bot_ne_top
      | inr d => cases d <;> exact bot_ne_top)
  let seed : F.Anchor 1 := ⟨Z.profile, hzc, Z, hz, rfl⟩
  obtain ⟨a, σ, hσ, _, hread⟩ :=
    exists_capped_leaf_chart D sem hA field (F.fields 1) hproper seed hq hγ
  have hread' (d) : σ (leafSource F D hA field a d.1) = min (q d) γ := by
    rw [leafSource_eq]; exact hread d
  have hpr (d) : min (σ (SupportLadderRows.source H (fieldRank a.val (.inr (.inl d.1))))) γ =
      min (p d) γ := by
    rw [← leafSource_private F D hA field incl hfield a d,
      hread', min_assoc, min_self]
    exact hag d
  obtain ⟨b, ν, B, hν, hcut, hνread, hpref⟩ :=
    F.exists_private_rank_repair a hσ hp hγ hpos hpr c hactive
  let δ := grid 1 B
  let k := next (values a.val) δ
  let f : ℕ → ExtOrd := fun i => σ (SupportLadderRows.source H i)
  have hf : Monotone f := hσ.mono.comp (SupportLadderRows.source_mono H)
  have hf0 : f 0 = ⊥ := by simp only [f, SupportLadderRows.source_zero, hσ.bot]
  have hfv (i) : SelfVis 1 (f i) :=
    CappedDonor.Ref.selfVis_map hσ le_rfl (SupportLadderRows.source_visible _ _)
  have hfieldc : δ ≤ a.val (.inr (.inl c.1)) := by
    apply not_lt.mp
    intro hh
    have hl := (hcut (.inr (.inl c.1))).mp hh
    have he := hpr c
    rw [min_eq_left hl.le, min_eq_right hactive.le] at he
    exact hl.ne he
  have hcmem : a.val (.inr (.inl c.1)) ∈ values a.val :=
    mem_values.mpr ⟨ne_of_gt ((bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)).trans_le hfieldc), _, rfl⟩
  have hkc : k ≤ (values a.val).card := by
    apply le_trans _ (rank_le_card _ (a.val (.inr (.inl c.1))))
    apply not_lt.mp
    intro h
    exact ((rank_lt_next hcmem).mp h).not_ge hfieldc
  have hkpos : 0 < k := Nat.succ_pos _
  have hkbound : k ≤ H := hkc.trans ((values_card_le a.val).trans (Nat.le_succ _))
  have hab : FiniteProfileControllers.Agree (fieldRank a.val) (fieldRank b.val) k :=
    fieldRank_agreement (bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)) hpref
  have hlow (i) (hi : i < k) : f i < γ := by
    by_cases hz : i = 0
    · rw [hz, hf0]; exact hpos
    obtain ⟨d, hd⟩ := ReceivingRankLift.exists_field_rank a.val
      (Nat.pos_of_ne_zero hz) (hi.le.trans hkc)
    have hdb : a.val d ≠ ⊥ := by
      intro he
      have hr : fieldRank a.val d = 0 := by simp only [fieldRank, he, rank_bot (bot_not_values _)]
      exact hz (hd.symm.trans hr)
    have hr : fieldRank a.val d < next (values a.val) δ := hd ▸ hi
    have hl := (rank_lt_next (mem_values.mpr ⟨hdb, d, rfl⟩)).mp hr
    simpa only [hd] using (hcut d).mp hl
  have hreach : γ ≤ f k := by
    obtain ⟨d, hd⟩ := ReceivingRankLift.exists_field_rank a.val hkpos hkc
    apply not_lt.mp
    intro hl
    have hlt : a.val d < δ := (hcut d).mpr (by simpa only [hd] using hl)
    have hdb : a.val d ≠ ⊥ := by
      intro he
      have hr : fieldRank a.val d = 0 := by simp only [fieldRank, he, rank_bot (bot_not_values _)]
      have := hd.symm.trans hr
      omega
    have hr := (rank_lt_next (mem_values.mpr ⟨hdb, d, rfl⟩)).mpr hlt
    change fieldRank a.val d < k at hr
    rw [show fieldRank a.val d = k from hd] at hr
    exact (lt_irrefl k) hr
  have hpvis (d : C.scheme.below (effC n 1)) : SelfVis 1 (p d) := by
    have hg : C.scheme.grade d.1 = 1 :=
      le_antisymm (d.2.2.trans (min_le_left _ _)) (C.scheme.grade_pos d.1)
    exact hg ▸ (hp.orderly d).symm
  have horder (d e : C.scheme.below (effC n 1))
      (h : fieldRank b.val (.inr (.inl d.1)) ≤ fieldRank b.val (.inr (.inl e.1))) : p d ≤ p e := by
    rw [← hνread d, ← hνread e]
    apply hν.mono
    by_contra hn
    have hh := not_le.mp hn
    have hm : b.val (.inr (.inl d.1)) ∈ values b.val :=
      mem_values.mpr ⟨ne_of_gt (bot_le.trans_lt hh), _, rfl⟩
    exact (rank_strict hm hh).not_ge h
  obtain ⟨g, hg, hg0, hgv, hglow, hgreach, hgread⟩ := ReceivingRankLift.exists_table
    (fun d : C.scheme.below (effC n 1) => fieldRank a.val (.inr (.inl d.1)))
    (fun d : C.scheme.below (effC n 1) => fieldRank b.val (.inr (.inl d.1))) p f
    hkpos hf hf0 hfv hpvis hγ hlow hreach (fun d => hab (.inr (.inl d.1))) hpr horder
  obtain ⟨τ, hτ, hτread⟩ := ReceivingRankLift.exists_rank_decoder H g hg hg0 hgv
  have hcaps (d : (L).below (A, 1)) :
      min (τ (leafSource F D hA field b d.1)) γ = min (q d) γ := by
    change min (τ (SupportLadderRows.source H (rankIndex D hA field (F.fields 1) b d.1))) γ = _
    rw [hτread _ (rankIndex_bound D hA field (F.fields 1) b d.1), ← hread' d]
    change min (g _) γ = f _
    have hc := FiniteProfileControllers.le_cut hkbound hab
    have hh := rankIndex_agreement D hA field (F.fields 1) a b d.1
    change min (rankIndex D hA field (F.fields 1) a d.1)
      (FiniteProfileControllers.cut H (fieldRank a.val) (fieldRank b.val)) =
      min (rankIndex D hA field (F.fields 1) b d.1)
      (FiniteProfileControllers.cut H (fieldRank a.val) (fieldRank b.val)) at hh
    by_cases hia : rankIndex D hA field (F.fields 1) a d.1 < k
    · have he : rankIndex D hA field (F.fields 1) b d.1 =
          rankIndex D hA field (F.fields 1) a d.1 := by omega
      rw [he, hglow _ hia, min_eq_left (hlow _ hia).le]
    · have hib : k ≤ rankIndex D hA field (F.fields 1) b d.1 := by omega
      rw [min_eq_right (hgreach.trans (hg hib))]
      have hle : γ ≤ f (rankIndex D hA field (F.fields 1) a d.1) :=
        hreach.trans (hf (not_lt.mp hia))
      have hbound : f (rankIndex D hA field (F.fields 1) a d.1) ≤ γ := by
        change σ (leafSource F D hA field a d.1) ≤ γ
        rw [hread']; exact min_le_right _ _
      exact le_antisymm hle hbound
  refine ⟨fun d => τ (leafSource F D hA field b d.1),
    map_respects_of_positive_cap_agreement
      (leafSource_lawful F D sem hA field hproper hboundary b) hq
      (fun d => d.2.2) hτ (ne_of_gt hpos) hcaps, ?_, hcaps⟩
  intro d
  exact (congrArg τ (leafSource_private F D hA field incl hfield b d)).trans
    ((hτread _ (Nat.le_succ_of_le (fieldRank_le _ _))).trans (hgread d))

include hboundary hfield in
/-- Every positive visible cap, including top; the inactive case is just the
lawful capped ambient, with the literal prescription pinned by its cap. -/
theorem private_positive_lift
    {p : C.scheme.below (effC n 1) → ExtOrd} {q : (L).below (A, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (effC n 1) p)
    (hq : RespectsSemanticsBelow E (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (q (privateAt F D hA incl d)) γ = min (p d) γ) :
    ∃ w : (L).below (A, 1) → ExtOrd, RespectsSemanticsBelow E (A, 1) w ∧
      (∀ d, w (privateAt F D hA incl d) = p d) ∧ ∀ d, min (w d) γ = min (q d) γ := by
  classical
  by_cases hsmall : ∀ d, p d ≤ γ
  · exact ⟨fun d => min (q d) γ, hq.cap hγ,
      fun d => (hag d).trans (min_eq_left (hsmall d)),
      fun _ => by rw [min_assoc, min_self]⟩
  · obtain ⟨c, hc⟩ := not_forall.mp hsmall
    exact private_active_lift F D sem hA field hproper hboundary incl hfield
      hp hq hγ hpos hag c (not_le.mp hc)

end
end VaughtConjecture.Knight.LowOnly.Family

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.LowOnlyDonorGradeOneLift
section _Consolidated_007

/-! # Positive-cap donor lifting on the unchanged padded LOW ladder

Attribution: the physical rank-table endgame is the donor-occurrence
specialization of `LowOnlyGradeOneLift`. It reuses the actual capped leaf chart,
rank-table interpolation, rank decoder and raw-row lawfulness. Admission is
constructed by the donor release fibre, not a symmetry of LOW.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnly.Family
open Transform Value ExtOrd CappedDonor CanonicalPairedInverse
open LadderScalarRendering SharpWitnessComposition RelativeLadderLayer
noncomputable section
variable {n K : ℕ} {P C : SemScheme n} (F : Family P C K)
variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
  (D : CellScheme A) (sem : Semantics D) (hA : 0 < A.card)
  (field : Cell D → Field P C) (hproper : ∀ d, D.scope d ≠ A)
  (hboundary : ∀ S : State P C, F.Admissible 1 S →
    RespectsSemanticsBelow sem (A, 1) (fun d => S.profile (field d.1)))
  (incl : P.scheme.below (effC n 1) → D.below (A, 1))
  (hfield : ∀ (S : State P C), F.Admissible 1 S → ∀ d,
    S.profile (field (incl d).1) = S.u d.1)

local notation "L" => carrier D hA (X := Field P C) (Q := F.Anchor 1)
local notation "E" => rows D sem hA field (F.fields 1) hproper
local notation "H" => rungs (X := Field P C)
local instance donorLiftFintype : Fintype (P.scheme.below (effC n 1)) := Fintype.ofFinite _

def donorAt (d : P.scheme.below (effC n 1)) : (L).below (A, 1) :=
  ⟨old D hA (incl d).1, by rw [old_index]; exact (incl d).2⟩

include hfield in
theorem anchor_donor (a : F.Anchor 1) (d : P.scheme.below (effC n 1)) :
    F.fields 1 a (field (incl d).1) = a.val (.inl d.1) := by
  obtain ⟨S, hs, he⟩ := a.property.2
  change a.val (field (incl d).1) = a.val (.inl d.1)
  rw [← he]
  exact hfield S hs d

include hfield in
theorem leafSource_donor (a : F.Anchor 1) (d : P.scheme.below (effC n 1)) :
    leafSource F D hA field a (donorAt F D hA incl d).1 =
      SupportLadderRows.source H (fieldRank a.val (.inl d.1)) := by
  simp only [leafSource, donorAt, image, rankIndex_old, ranks, fieldRank,
    anchor_donor F D field incl hfield a d]
  rfl

include hboundary hfield in
/-- Arbitrary-input active lifting. All replacement/source data are constructed;
the hypotheses describe only the original boundary and the actual input query. -/
theorem donor_active_lift
    {p : P.scheme.below (effC n 1) → ExtOrd} {q : (L).below (A, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow P.rows (effC n 1) p)
    (hq : RespectsSemanticsBelow E (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (q (donorAt F D hA incl d)) γ = min (p d) γ)
    (c : P.scheme.below (effC n 1)) (hactive : γ < p c) :
    ∃ w : (L).below (A, 1) → ExtOrd, RespectsSemanticsBelow E (A, 1) w ∧
      (∀ d, w (donorAt F D hA incl d) = p d) ∧ ∀ d, min (w d) γ = min (q d) γ := by
  classical
  let Z := (zero : State P C).normalize 1
  have hz := F.normalize_admissible (by decide : 1 ≤ 1) (F.zero_admissible 1)
  have hzc : Z.profile ∈ CanonicalPairedProfiles.inventory (Field P C) 1 :=
    normalize_inventory 1 (fun d => by cases d with
      | inl d => exact bot_ne_top
      | inr d => cases d <;> exact bot_ne_top)
  let seed : F.Anchor 1 := ⟨Z.profile, hzc, Z, hz, rfl⟩
  obtain ⟨a, σ, hσ, _, hread⟩ :=
    exists_capped_leaf_chart D sem hA field (F.fields 1) hproper seed hq hγ
  have hread' (d) : σ (leafSource F D hA field a d.1) = min (q d) γ := by
    rw [leafSource_eq]; exact hread d
  have hpr (d) : min (σ (SupportLadderRows.source H (fieldRank a.val (.inl d.1)))) γ =
      min (p d) γ := by
    rw [← leafSource_donor F D hA field incl hfield a d,
      hread', min_assoc, min_self]
    exact hag d
  obtain ⟨b, ν, B, hν, hcut, hνread, hpref⟩ :=
    F.exists_donor_rank_repair a hσ hp hγ hpos hpr c hactive
  let δ := grid 1 B
  let k := next (values a.val) δ
  let f : ℕ → ExtOrd := fun i => σ (SupportLadderRows.source H i)
  have hf : Monotone f := hσ.mono.comp (SupportLadderRows.source_mono H)
  have hf0 : f 0 = ⊥ := by simp only [f, SupportLadderRows.source_zero, hσ.bot]
  have hfv (i) : SelfVis 1 (f i) :=
    CappedDonor.Ref.selfVis_map hσ le_rfl (SupportLadderRows.source_visible _ _)
  have hfieldc : δ ≤ a.val (.inl c.1) := by
    apply not_lt.mp
    intro hh
    have hl := (hcut (.inl c.1)).mp hh
    have he := hpr c
    rw [min_eq_left hl.le, min_eq_right hactive.le] at he
    exact hl.ne he
  have hcmem : a.val (.inl c.1) ∈ values a.val :=
    mem_values.mpr ⟨ne_of_gt ((bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)).trans_le hfieldc), _, rfl⟩
  have hkc : k ≤ (values a.val).card := by
    apply le_trans _ (rank_le_card _ (a.val (.inl c.1)))
    apply not_lt.mp
    intro h
    exact ((rank_lt_next hcmem).mp h).not_ge hfieldc
  have hkpos : 0 < k := Nat.succ_pos _
  have hkbound : k ≤ H := hkc.trans ((values_card_le a.val).trans (Nat.le_succ _))
  have hab : FiniteProfileControllers.Agree (fieldRank a.val) (fieldRank b.val) k :=
    fieldRank_agreement (bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)) hpref
  have hlow (i) (hi : i < k) : f i < γ := by
    by_cases hz : i = 0
    · rw [hz, hf0]; exact hpos
    obtain ⟨d, hd⟩ := ReceivingRankLift.exists_field_rank a.val
      (Nat.pos_of_ne_zero hz) (hi.le.trans hkc)
    have hdb : a.val d ≠ ⊥ := by
      intro he
      have hr : fieldRank a.val d = 0 := by simp only [fieldRank, he, rank_bot (bot_not_values _)]
      exact hz (hd.symm.trans hr)
    have hr : fieldRank a.val d < next (values a.val) δ := hd ▸ hi
    have hl := (rank_lt_next (mem_values.mpr ⟨hdb, d, rfl⟩)).mp hr
    simpa only [hd] using (hcut d).mp hl
  have hreach : γ ≤ f k := by
    obtain ⟨d, hd⟩ := ReceivingRankLift.exists_field_rank a.val hkpos hkc
    apply not_lt.mp
    intro hl
    have hlt : a.val d < δ := (hcut d).mpr (by simpa only [hd] using hl)
    have hdb : a.val d ≠ ⊥ := by
      intro he
      have hr : fieldRank a.val d = 0 := by simp only [fieldRank, he, rank_bot (bot_not_values _)]
      have := hd.symm.trans hr
      omega
    have hr := (rank_lt_next (mem_values.mpr ⟨hdb, d, rfl⟩)).mpr hlt
    change fieldRank a.val d < k at hr
    rw [show fieldRank a.val d = k from hd] at hr
    exact (lt_irrefl k) hr
  have hpvis (d : P.scheme.below (effC n 1)) : SelfVis 1 (p d) := by
    have hg : P.scheme.grade d.1 = 1 :=
      le_antisymm (d.2.2.trans (min_le_left _ _)) (P.scheme.grade_pos d.1)
    exact hg ▸ (hp.orderly d).symm
  have horder (d e : P.scheme.below (effC n 1))
      (h : fieldRank b.val (.inl d.1) ≤ fieldRank b.val (.inl e.1)) : p d ≤ p e := by
    rw [← hνread d, ← hνread e]
    apply hν.mono
    by_contra hn
    have hh := not_le.mp hn
    have hm : b.val (.inl d.1) ∈ values b.val :=
      mem_values.mpr ⟨ne_of_gt (bot_le.trans_lt hh), _, rfl⟩
    exact (rank_strict hm hh).not_ge h
  obtain ⟨g, hg, hg0, hgv, hglow, hgreach, hgread⟩ := ReceivingRankLift.exists_table
    (fun d : P.scheme.below (effC n 1) => fieldRank a.val (.inl d.1))
    (fun d : P.scheme.below (effC n 1) => fieldRank b.val (.inl d.1)) p f
    hkpos hf hf0 hfv hpvis hγ hlow hreach (fun d => hab (.inl d.1)) hpr horder
  obtain ⟨τ, hτ, hτread⟩ := ReceivingRankLift.exists_rank_decoder H g hg hg0 hgv
  have hcaps (d : (L).below (A, 1)) :
      min (τ (leafSource F D hA field b d.1)) γ = min (q d) γ := by
    change min (τ (SupportLadderRows.source H (rankIndex D hA field (F.fields 1) b d.1))) γ = _
    rw [hτread _ (rankIndex_bound D hA field (F.fields 1) b d.1), ← hread' d]
    change min (g _) γ = f _
    have hc := FiniteProfileControllers.le_cut hkbound hab
    have hh := rankIndex_agreement D hA field (F.fields 1) a b d.1
    change min (rankIndex D hA field (F.fields 1) a d.1)
      (FiniteProfileControllers.cut H (fieldRank a.val) (fieldRank b.val)) =
      min (rankIndex D hA field (F.fields 1) b d.1)
      (FiniteProfileControllers.cut H (fieldRank a.val) (fieldRank b.val)) at hh
    by_cases hia : rankIndex D hA field (F.fields 1) a d.1 < k
    · have he : rankIndex D hA field (F.fields 1) b d.1 =
          rankIndex D hA field (F.fields 1) a d.1 := by omega
      rw [he, hglow _ hia, min_eq_left (hlow _ hia).le]
    · have hib : k ≤ rankIndex D hA field (F.fields 1) b d.1 := by omega
      rw [min_eq_right (hgreach.trans (hg hib))]
      have hle : γ ≤ f (rankIndex D hA field (F.fields 1) a d.1) :=
        hreach.trans (hf (not_lt.mp hia))
      have hbound : f (rankIndex D hA field (F.fields 1) a d.1) ≤ γ := by
        change σ (leafSource F D hA field a d.1) ≤ γ
        rw [hread']; exact min_le_right _ _
      exact le_antisymm hle hbound
  refine ⟨fun d => τ (leafSource F D hA field b d.1),
    map_respects_of_positive_cap_agreement
      (leafSource_lawful F D sem hA field hproper hboundary b) hq
      (fun d => d.2.2) hτ (ne_of_gt hpos) hcaps, ?_, hcaps⟩
  intro d
  exact (congrArg τ (leafSource_donor F D hA field incl hfield b d)).trans
    ((hτread _ (Nat.le_succ_of_le (fieldRank_le _ _))).trans (hgread d))

include hboundary hfield in
/-- Every positive visible cap, including top; the inactive case is just the
lawful capped ambient, with the literal prescription pinned by its cap. -/
theorem donor_positive_lift
    {p : P.scheme.below (effC n 1) → ExtOrd} {q : (L).below (A, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow P.rows (effC n 1) p)
    (hq : RespectsSemanticsBelow E (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (q (donorAt F D hA incl d)) γ = min (p d) γ) :
    ∃ w : (L).below (A, 1) → ExtOrd, RespectsSemanticsBelow E (A, 1) w ∧
      (∀ d, w (donorAt F D hA incl d) = p d) ∧ ∀ d, min (w d) γ = min (q d) γ := by
  classical
  by_cases hsmall : ∀ d, p d ≤ γ
  · exact ⟨fun d => min (q d) γ, hq.cap hγ,
      fun d => (hag d).trans (min_eq_left (hsmall d)),
      fun _ => by rw [min_assoc, min_self]⟩
  · obtain ⟨c, hc⟩ := not_forall.mp hsmall
    exact donor_active_lift F D sem hA field hproper hboundary incl hfield
      hp hq hγ hpos hag c (not_le.mp hc)

end
end VaughtConjecture.Knight.LowOnly.Family

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.RungTableRendering
section _Consolidated_008

/-! # Exact decoding of the complete rung table

The numerical table is defined at every retained anchor and every rung, even
when the input profile has no chosen anchor in the catalogue. Prefix agreement
does not need catalogue coverage. Lawfulness is asserted only when an actual
anchor has the input's rank profile.

Decoding a normalized table recovers its entire ceiling-filled table, not just
the represented field values. This is the base identity used by the recursive
renderer; it does not assert exact restriction between construction grades.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.RungTableRendering
open Transform Value ExtOrd LadderScalarRendering
noncomputable section
variable {X B : Type*} [Fintype X] {H : ℕ}

/-- A monotone finite round trip transports every occupied and unused level. -/
theorem level_decode (p : X → ExtOrd) {f g : ExtOrd → ExtOrd}
    (hf : Monotone f) (hg : Monotone g) (hfbot : f ⊥ = ⊥) (hgbot : g ⊥ = ⊥)
    (hinv : ∀ d, g (f (p d)) = p d) (C : ExtOrd) (i : ℕ) :
    g (LadderScalarRendering.level (values (fun d => f (p d))) C i) =
      LadderScalarRendering.level (values p) (g C) i := by
  classical
  have hpos (d : X) : f (p d) ≠ ⊥ ↔ p d ≠ ⊥ := by
    constructor
    · intro h he; exact h (he ▸ hfbot)
    · intro h he
      exact h ((hinv d).symm.trans ((congrArg g he).trans hgbot))
  have himage : values (fun d => f (p d)) = (values p).image f := by
    ext y
    constructor
    · intro hy
      obtain ⟨hy, d, rfl⟩ := mem_values.mp hy
      exact Finset.mem_image.mpr ⟨p d, mem_values.mpr ⟨(hpos d).mp hy, d, rfl⟩, rfl⟩
    · intro hy
      obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hy
      obtain ⟨hx, d, rfl⟩ := mem_values.mp hx
      exact mem_values.mpr ⟨(hpos d).mpr hx, d, rfl⟩
  have hcard : (values (fun d => f (p d))).card = (values p).card := by
    rw [himage]
    apply Finset.card_image_of_injOn
    intro x hx y hy he
    obtain ⟨_, d, rfl⟩ := mem_values.mp hx
    obtain ⟨_, e, rfl⟩ := mem_values.mp hy
    simpa only [hinv] using congrArg g he
  have hr := ReceivingCatalogueRanks.fieldRank_of_leftInverse p hf hg hfbot hgbot hinv
  unfold LadderScalarRendering.level
  rw [hcard]
  split_ifs with hi
  · rfl
  · apply le_antisymm
    · by_cases hn : ((values (fun d => f (p d))).filter
          (fun x => rank (values (fun d => f (p d))) x ≤ i)).Nonempty
      · obtain ⟨x, hx, he⟩ := Finset.sup_mem_of_nonempty (f := id) hn
        rw [← he]
        obtain ⟨hxv, hxi⟩ := Finset.mem_filter.mp hx
        obtain ⟨hx, d, rfl⟩ := mem_values.mp hxv
        simp only [id_eq, hinv]
        apply Finset.le_sup (f := id)
        refine Finset.mem_filter.mpr ⟨mem_values.mpr ⟨(hpos d).mp hx, d, rfl⟩, ?_⟩
        change fieldRank p d ≤ i
        change fieldRank (fun e => f (p e)) d ≤ i at hxi
        rwa [hr d] at hxi
      · rw [Finset.not_nonempty_iff_eq_empty.mp hn, Finset.sup_empty, hgbot]
        exact bot_le
    · apply Finset.sup_le
      intro x hx
      obtain ⟨hxv, hxi⟩ := Finset.mem_filter.mp hx
      obtain ⟨hx, d, rfl⟩ := mem_values.mp hxv
      rw [← hinv d]
      apply hg
      apply Finset.le_sup (f := id)
      refine Finset.mem_filter.mpr ⟨mem_values.mpr ⟨(hpos d).mpr hx, d, rfl⟩, ?_⟩
      change fieldRank (fun e => f (p e)) d ≤ i
      rw [hr d]
      exact hxi

/-- The full rank table, including foreign anchors and the unused ceiling tail. -/
def render (ranks : B → X → ℕ) (p : X → ExtOrd) (C : ExtOrd)
    (v : RungOnlyLadder.Point H B) : ExtOrd :=
  LadderScalarRendering.level (values p) C
    (min (FiniteProfileControllers.cut H (fieldRank p) (ranks v.1)) (v.2.val + 1))

theorem render_eq_image (ranks : B → X → ℕ) (a : B) (p : X → ExtOrd) (C : ExtOrd)
    (ha : ranks a = fieldRank p) (v : RungOnlyLadder.Point H B) :
    render ranks p C v =
      RungOnlyLadder.image ranks a (LadderScalarRendering.level (values p) C) v := by
  simp only [render, RungOnlyLadder.image, RungOnlyLadder.toFull,
    SupportLadderRows.image, SupportLadderRows.index, SupportLadderRows.rung,
    SupportLadderRows.parent, SupportLadderRows.ceiling, ha]

theorem render_lawful [Finite B] (ranks : B → X → ℕ) (a : B)
    {p : X → ExtOrd} {C : ExtOrd} (ha : ranks a = fieldRank p)
    (hp : ∀ d, SelfVis 1 (p d)) (hC : SelfVis 1 C) (hb : ∀ d, p d ≤ C) :
    RungOnlyLadder.Lawful (H := H) ranks (render ranks p C) := by
  have he : render (H := H) ranks p C =
      RungOnlyLadder.restrict (LadderScalarRendering.render ranks a p C) := by
    funext v
    exact render_eq_image ranks a p C ha v
  rw [he]
  exact RungOnlyLadder.Lawful.restrict (LadderScalarRendering.render_lawful ranks a hp hC hb)

/-- No anchor realizing either input is required for the numerical prefix theorem. -/
theorem render_agreement (ranks : B → X → ℕ) {p q : X → ExtOrd} {C h : ExtOrd}
    (hH : Fintype.card X + 1 ≤ H) (hp : ∀ d, p d ≤ C) (hq : ∀ d, q d ≤ C)
    (hC : h ≤ C) (hag : SourcePrefixRows.Agree p q h) :
    SourcePrefixRows.Agree (render (H := H) ranks p C) (render ranks q C) h := by
  let extended : B ⊕ Bool → X → ℕ := Sum.elim ranks
    (fun b => if b then fieldRank p else fieldRank q)
  intro v
  exact LadderScalarRendering.render_cap_agreement extended
    (a := .inr true) (b := .inr false) hH (fun _ => rfl) (fun _ => rfl)
    hp hq hC hag (.inl v.1, .inl v.2)

theorem render_bound (ranks : B → X → ℕ) {p : X → ExtOrd} {C : ExtOrd}
    (hb : ∀ d, p d ≤ C) (v : RungOnlyLadder.Point H B) : render ranks p C v ≤ C :=
  level_le (values_bound hb) _

theorem render_supported (ranks : B → X → ℕ) (p : X → ExtOrd) (C : ExtOrd)
    (v : RungOnlyLadder.Point H B) :
    render ranks p C v = ⊥ ∨ (∃ d, render ranks p C v = p d) ∨ render ranks p C v = C := by
  rcases level_supported (values p) C _ with hb | hv | hc
  · exact Or.inl hb
  · obtain ⟨_, d, hd⟩ := mem_values.mp hv
    exact Or.inr (Or.inl ⟨d, hd.symm⟩)
  · exact Or.inr (Or.inr hc)

/-- Exact whole-base decoding, with no omission of unused ranks or spare tips. -/
theorem decode_normalized (ranks : B → X → ℕ) (j : ℕ) (p : X → ExtOrd)
    (hp : ∀ d, p d ≠ ⊤) {G : Finset ExtOrd} {C D : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C)
    (hD : PairedSlotDecoder.decode j (PairedSlotEncoding.values p) G C D = C)
    (v : RungOnlyLadder.Point H B) :
    PairedSlotDecoder.decode j (PairedSlotEncoding.values p) G C
      (render ranks (PairedSlotEncoding.normalize j p) D v) = render ranks p C v := by
  let f := PairedSlotIncoming.encoder j (PairedSlotEncoding.values p)
  let g := PairedSlotDecoder.decode j (PairedSlotEncoding.values p) G C
  have hf := PairedSlotIncoming.encoder_bounded j (PairedSlotEncoding.values p)
  have hg : Witness (gTop j) g := PairedSlotDecoder.decode_witness hG hC
  have hinv (d : X) : g (f (p d)) = p d := by
    dsimp only [f, g]
    rw [PairedSlotIncoming.encoder_profile]
    exact PairedSlotDecoder.decode_normalize hG hC hp d
  have hr : fieldRank (PairedSlotEncoding.normalize j p) = fieldRank p :=
    funext (ReceivingCatalogueRanks.fieldRank_normalize j p hp)
  unfold render
  rw [hr]
  have he := level_decode p hf.mono hg.mono hf.bot hg.bot hinv D
    (min (FiniteProfileControllers.cut H (fieldRank p) (ranks v.1)) (v.2.val + 1))
  simpa only [f, g, PairedSlotIncoming.encoder_profile, hD] using he

end
end VaughtConjecture.Knight.RungTableRendering

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.RecursiveRungRendering
section _Consolidated_009

/-! # Recursive raw rows and rendered prefixes over the long rung base

Stage `n` retains the entire rung base and the leaf catalogues of grades
2 through `n + 1`. The catalogue and every occurrence are fixed before an
input is rendered. Raw rows use the previous renderer at the new native grid;
rendered vectors apply one outer paired-slot decoder to the normalized row.

The prefix theorem is proved by grade induction, not carried as a field of
an invariant. Support follows from the outer decoder. The exact base formula
includes every unused rung and follows from whole-table decoding.

These are numerical master vectors, including complete original fields. No
admission, geometric installation, consistency, or bountifulness is asserted.
In particular, retaining the occurrence type does not assert equality of
independently selected renderings at different construction grades.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.RecursiveRungRendering
open Transform Value ExtOrd SourcePrefixRows
open PairedSlotEncoding PairedSlotComparison
noncomputable section

universe u v
variable {X : Type u} {B : Type v} [Fintype X] {Q : ℕ → Type v}

abbrev height (X : Type*) [Fintype X] : ℕ := Fintype.card X + 1
abbrev Base (X B : Type*) [Fintype X] := RungOnlyLadder.Point (height X) B

/-- Every earlier leaf and every base rung stays a separate coordinate. -/
def Aux (X : Type u) (B : Type v) [Fintype X] (Q : ℕ → Type v) : ℕ → Type v
  | 0 => Base X B
  | n + 1 => Aux X B Q n ⊕ Q (n + 2)

instance [Fintype B] [∀ j, Fintype (Q j)] (n : ℕ) : Fintype (Aux X B Q n) := by
  induction n with
  | zero => exact inferInstanceAs (Fintype (Base X B))
  | succ n ih =>
    letI := ih
    exact inferInstanceAs (Fintype (Aux X B Q n ⊕ Q (n + 2)))

abbrev Point (X : Type u) (B : Type v) [Fintype X] (Q : ℕ → Type v) (n : ℕ) :=
  X ⊕ Aux X B Q n
abbrev grid (X : Type*) [Fintype X] (j : ℕ) := sourceGrid j (Fintype.card X)
abbrev ceiling (X : Type*) [Fintype X] (j : ℕ) := CanonicalFieldLayer.ceiling j X

def baseAt : (n : ℕ) → Base X B → Aux X B Q n
  | 0, v => v
  | n + 1, v => .inl (baseAt n v)

variable (ranks : B → X → ℕ) (fields : (j : ℕ) → Q j → X → ExtOrd)

/-- Native lower calls use the upper profile's own numerical values. -/
def renderAux : (n : ℕ) → (X → ExtOrd) → Finset ExtOrd → ExtOrd → Aux X B Q n → ExtOrd
  | 0, p, _, C, v => RungTableRendering.render ranks p C v
  | n + 1, p, G, C, v =>
    PairedSlotDecoder.decode (n + 2) (values p) G C
      (Sum.elim
        (renderAux n (normalize (n + 2) p) (grid X (n + 2)) (ceiling X (n + 2)))
        (fun q => cut (grid X (n + 2)) (normalize (n + 2) p) (fields (n + 2) q)) v)

def rawAux (n : ℕ) (a : X → ExtOrd) : Aux X B Q (n + 1) → ExtOrd :=
  Sum.elim (renderAux ranks fields n a (grid X (n + 2)) (ceiling X (n + 2)))
    (fun q => cut (grid X (n + 2)) a (fields (n + 2) q))

def render (n : ℕ) (p : X → ExtOrd) (G : Finset ExtOrd) (C : ExtOrd) :
    Point X B Q n → ExtOrd := Sum.elim p (renderAux ranks fields n p G C)

def raw (n : ℕ) (a : X → ExtOrd) : Point X B Q (n + 1) → ExtOrd :=
  Sum.elim a (rawAux ranks fields n a)

theorem renderAux_succ (n : ℕ) (p : X → ExtOrd) (G : Finset ExtOrd) (C : ExtOrd)
    (v : Aux X B Q (n + 1)) :
    renderAux ranks fields (n + 1) p G C v =
      PairedSlotDecoder.decode (n + 2) (values p) G C
        (rawAux ranks fields n (normalize (n + 2) p) v) := rfl

theorem render_field (n : ℕ) (p : X → ExtOrd) (G : Finset ExtOrd) (C : ExtOrd) (d : X) :
    render ranks fields n p G C (.inl d) = p d := rfl

theorem raw_lower (n : ℕ) (a : X → ExtOrd) (v : Aux X B Q n) :
    rawAux ranks fields n a (.inl v) =
      renderAux ranks fields n a (grid X (n + 2)) (ceiling X (n + 2)) v := rfl

private theorem normalized_bound (j : ℕ) {p : X → ExtOrd} (hp : ∀ d, p d ≠ ⊤) (d : X) :
    normalize j p d ≤ ceiling X j := by
  apply (PairedSlotProfiles.normalize_le_ceiling hp d).trans
  apply ofOrd_le_ofOrd.mpr
  exact add_le_add (by gcongr; omega) le_rfl

private theorem normalized_proper (j : ℕ) {p : X → ExtOrd} (hp : ∀ d, p d ≠ ⊤) :
    ∀ d, normalize j p d ≠ ⊤ :=
  (CanonicalPairedProfiles.normalize_mem_inventory X j hp).2

omit [Fintype X] in
private theorem cut_prefix {G : Finset ExtOrd} (hbot : ⊥ ∈ G)
    {p q : X → ExtOrd} {h : ExtOrd} (hh : h ∈ G) (hag : Agree p q h) (r : X → ExtOrd) :
    min (cut G p r) h = min (cut G q r) h := by
  have he := congrArg (fun x => min x h) (cross_agreement hbot p q r)
  simpa only [min_assoc, min_eq_right (le_cut hh hag)] using he

/-- The two halves of PREFIX are composed in the successor case. The only
recursive call is the previous grade's already proved rendered prefix. -/
theorem renderAux_agreement (n : ℕ) {p q : X → ExtOrd} {G : Finset ExtOrd} {C h : ExtOrd}
    (hp : ∀ d, p d ≠ ⊤) (hq : ∀ d, q d ≠ ⊤)
    (hG : ∀ z ∈ G, SelfVis (n + 1) z) (hC : SelfVis (n + 1) C)
    (hpC : ∀ d, p d ≤ C) (hqC : ∀ d, q d ≤ C)
    (hh : h ∈ G) (hhC : h ≤ C) (hag : Agree p q h) :
    Agree (renderAux ranks fields n p G C) (renderAux ranks fields n q G C) h := by
  induction n generalizing p q G C h with
  | zero => exact RungTableRendering.render_agreement ranks le_rfl hpC hqC hhC hag
  | succ n ih =>
    obtain ⟨e, heG, he, hpe, hqe, hcompare⟩ :=
      exists_common_cut hG hC hC hh hhC hhC hp hq hag
    have hraw : Agree (rawAux ranks fields n (normalize (n + 2) p))
        (rawAux ranks fields n (normalize (n + 2) q)) e := by
      intro v
      cases v with
      | inl v =>
        exact ih (normalized_proper _ hp) (normalized_proper _ hq)
          (fun _ hz => selfVis_mono (sourceGrid_visible hz) (by omega))
          (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) (by omega))
          (normalized_bound _ hp) (normalized_bound _ hq) heG
          (CanonicalFieldLayer.grid_bound _ _ heG) he v
      | inr a => exact cut_prefix (sourceGrid_bot _ _) heG he (fields (n + 2) a)
    exact hraw.decode (PairedSlotDecoder.decode_witness hG hC).mono
      (PairedSlotDecoder.decode_witness hG hC).mono hpe hqe (fun _ _ => hcompare _)

theorem render_agreement (n : ℕ) {p q : X → ExtOrd} {G : Finset ExtOrd} {C h : ExtOrd}
    (hp : ∀ d, p d ≠ ⊤) (hq : ∀ d, q d ≠ ⊤)
    (hG : ∀ z ∈ G, SelfVis (n + 1) z) (hC : SelfVis (n + 1) C)
    (hpC : ∀ d, p d ≤ C) (hqC : ∀ d, q d ≤ C)
    (hh : h ∈ G) (hhC : h ≤ C) (hag : Agree p q h) :
    Agree (render ranks fields n p G C) (render ranks fields n q G C) h := by
  intro v
  cases v with
  | inl d => exact hag d
  | inr v => exact renderAux_agreement ranks fields n hp hq hG hC hpC hqC hh hhC hag v

/-- Raw agreement is derived on the entire master vector, including each leaf. -/
theorem raw_agreement (n : ℕ) {p q : X → ExtOrd} {h : ExtOrd}
    (hp : ∀ d, p d ≠ ⊤) (hq : ∀ d, q d ≠ ⊤)
    (hpC : ∀ d, p d ≤ ceiling X (n + 2)) (hqC : ∀ d, q d ≤ ceiling X (n + 2))
    (hh : h ∈ grid X (n + 2)) (hag : Agree p q h) :
    Agree (raw ranks fields n p) (raw ranks fields n q) h := by
  intro v
  rcases v with d | (v | a)
  · exact hag d
  · exact renderAux_agreement ranks fields n hp hq
      (fun _ hz => selfVis_mono (sourceGrid_visible hz) (by omega))
      (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) (by omega))
      hpC hqC hh (CanonicalFieldLayer.grid_bound _ _ hh) hag v
  · exact cut_prefix (sourceGrid_bot _ _) hh hag (fields (n + 2) a)

/-- Original readback and numerical decoding agree, including at every auxiliary. -/
theorem render_eq_decode (n : ℕ) {p : X → ExtOrd} {G : Finset ExtOrd} {C : ExtOrd}
    (hp : ∀ d, p d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis (n + 2) z) (hC : SelfVis (n + 2) C)
    (v : Point X B Q (n + 1)) :
    render ranks fields (n + 1) p G C v =
      PairedSlotDecoder.decode (n + 2) (values p) G C
        (raw ranks fields n (normalize (n + 2) p) v) := by
  cases v with
  | inl d => exact (PairedSlotDecoder.decode_normalize hG hC hp d).symm
  | inr v => rfl

theorem renderAux_bound (n : ℕ) {p : X → ExtOrd} {G : Finset ExtOrd} {C : ExtOrd}
    (hC : SelfVis (n + 1) C) (hpC : ∀ d, p d ≤ C) (v : Aux X B Q n) :
    renderAux ranks fields n p G C v ≤ C := by
  cases n with
  | zero => exact RungTableRendering.render_bound ranks hpC v
  | succ n =>
    apply PairedSlotDecoder.decode_le hC
    intro a ha
    obtain ⟨d, hd⟩ := PairedSlotEncoding.mem_values.mp ha
    simpa only [hd] using hpC d

omit [Fintype X] in
private theorem field_supported {K : ℕ} {G : Set ExtOrd} {p : X → ExtOrd} (d : X) :
    OrbitPrefixSupport.Supported K G p (p d) := by
  rcases ExtOrd.cases (p d) with hb | ht | ⟨a, ha⟩
  · exact Or.inl hb
  · exact Or.inr (Or.inr ⟨d, K, le_rfl, by rw [ht, extVisibilityReplace_top]⟩)
  · by_cases hk : finitePart a < K
    · exact Or.inr (Or.inr ⟨d, finitePart a, hk.le, by
        rw [ha, extVisibilityReplace_of_finitePart_lt hk, limitPart_add_finitePart]⟩)
    · exact Or.inr (Or.inr ⟨d, K, le_rfl, by
        rw [ha, extVisibilityReplace_of_le_finitePart (not_lt.mp hk)]⟩)

/-- Support of higher coordinates comes directly from the one outer decoder. -/
theorem render_supported (n : ℕ) {p : X → ExtOrd} {G : Finset ExtOrd} {C : ExtOrd}
    {K : ℕ} (hnK : n + 1 ≤ K) (hCG : C ∈ G) (v : Point X B Q n) :
    OrbitPrefixSupport.Supported K (G : Set ExtOrd) p (render ranks fields n p G C v) := by
  cases v with
  | inl d => exact field_supported d
  | inr v =>
    cases n with
    | zero =>
      rcases RungTableRendering.render_supported ranks p C v with hz | ⟨d, hd⟩ | hc
      · exact Or.inl hz
      · rw [show render ranks fields 0 p G C (.inr v) = p d from hd]
        exact field_supported d
      · change OrbitPrefixSupport.Supported K (G : Set ExtOrd) p
          (RungTableRendering.render ranks p C v)
        rw [hc]
        exact Or.inr (Or.inl hCG)
    | succ n => exact PairedSlotDecoder.decode_supported hnK hCG _

/-- BASE-FORM: the entire base restriction is the original ceiling-filled
table. No cross-grade identity on the higher leaves is used or asserted. -/
theorem render_base (n : ℕ) {p : X → ExtOrd} {G : Finset ExtOrd} {C : ExtOrd}
    (hp : ∀ d, p d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis (n + 1) z)
    (hC : SelfVis (n + 1) C) (hpC : ∀ d, p d ≤ C) (v : Base X B) :
    renderAux ranks fields n p G C (baseAt n v) = RungTableRendering.render ranks p C v := by
  induction n generalizing p G C with
  | zero => rfl
  | succ n ih =>
    change PairedSlotDecoder.decode (n + 2) (values p) G C
      (renderAux ranks fields n (normalize (n + 2) p)
        (grid X (n + 2)) (ceiling X (n + 2)) (baseAt n v)) = _
    rw [ih (p := normalize (n + 2) p) (G := grid X (n + 2))
      (C := ceiling X (n + 2)) (normalized_proper _ hp)
      (fun _ hz => selfVis_mono (sourceGrid_visible hz) (by omega))
      (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) (by omega))
      (normalized_bound _ hp)]
    exact RungTableRendering.decode_normalized ranks (n + 2) p hp hG hC
      (decode_reserved_ceiling hC hpC) v

/-- The long base is lawful by its exact table, not by unrestricted composition. -/
theorem render_base_lawful [Finite B] (n : ℕ) (a : B) {p : X → ExtOrd}
    {G : Finset ExtOrd} {C : ExtOrd} (ha : ranks a = LadderScalarRendering.fieldRank p)
    (hp : ∀ d, p d ≠ ⊤) (hv : ∀ d, SelfVis 1 (p d))
    (hG : ∀ z ∈ G, SelfVis (n + 1) z) (hC : SelfVis (n + 1) C)
    (hpC : ∀ d, p d ≤ C) :
    RungOnlyLadder.Lawful ranks (fun v => renderAux ranks fields n p G C (baseAt n v)) := by
  have he := funext (render_base ranks fields n hp hG hC hpC)
  rw [he]
  exact RungTableRendering.render_lawful ranks a ha hv (selfVis_mono hC (by omega)) hpC

/-- Every base anchor retains its spare tip; a matching anchor reads the ceiling. -/
theorem render_base_ceiling (n : ℕ) (a : B) {p : X → ExtOrd}
    {G : Finset ExtOrd} {C : ExtOrd} (ha : ranks a = LadderScalarRendering.fieldRank p)
    (hp : ∀ d, p d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis (n + 1) z)
    (hC : SelfVis (n + 1) C) (hpC : ∀ d, p d ≤ C) :
    renderAux ranks fields n p G C (baseAt n (a, Fin.last (Fintype.card X))) = C := by
  rw [render_base ranks fields n hp hG hC hpC]
  simp only [RungTableRendering.render, ha, FiniteProfileControllers.cut_refl,
    Fin.val_last, height, min_self]
  exact ite_eq_left (Nat.lt_succ_of_le (LadderScalarRendering.values_card_le p))

theorem raw_bound (n : ℕ) {p : X → ExtOrd}
    (hpC : ∀ d, p d ≤ ceiling X (n + 2)) (v : Point X B Q (n + 1)) :
    raw ranks fields n p v ≤ ceiling X (n + 2) := by
  rcases v with d | (v | a)
  · exact hpC d
  · exact renderAux_bound ranks fields n
      (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) (by omega)) hpC v
  · exact cut_le (fun _ hh => CanonicalFieldLayer.grid_bound _ _ hh) _ _

theorem raw_supported (n : ℕ) (p : X → ExtOrd) (v : Point X B Q (n + 1)) :
    OrbitPrefixSupport.Supported (n + 2) (grid X (n + 2) : Set ExtOrd) p
      (raw ranks fields n p v) := by
  rcases v with d | (v | a)
  · exact field_supported d
  · exact render_supported ranks fields n (by omega) (sourceGrid_endpoint le_rfl) (.inr v)
  · exact Or.inr (Or.inl (cut_mem (sourceGrid_bot _ _) _ _))

/-- Only the higher native rows are shown short at their own grade.
The long grade-one table is deliberately not covered by this statement. -/
theorem raw_short (n : ℕ) {p : X → ExtOrd}
    (hp : ∀ d, SharpWitnessComposition.Short (n + 2) (p d))
    (v : Point X B Q (n + 1)) : SharpWitnessComposition.Short (n + 2) (raw ranks fields n p v) :=
  PairedCoupledSections.supported_short (fun _ hh => CanonicalFieldLayer.grid_short _ _ hh)
    hp (raw_supported ranks fields n p v)

theorem raw_diagonal (n : ℕ) (a : Q (n + 2)) :
    raw ranks fields n (fields (n + 2) a) (.inr (.inr a)) = ceiling X (n + 2) :=
  cut_refl (sourceGrid_endpoint le_rfl) (fun _ hh => CanonicalFieldLayer.grid_bound _ _ hh) _

/-- New-controller locality follows from the derived raw prefix at its actual
cross-reading. This is one incidence class, not whole native consistency. -/
theorem raw_controller_locality (n : ℕ) (a b : Q (n + 2))
    (grade : Point X B Q (n + 1) → ℕ) (hg : ∀ d, grade d ≤ n + 2)
    (ha : ∀ d, fields (n + 2) a d ≠ ⊤) (hb : ∀ d, fields (n + 2) b d ≠ ⊤)
    (haC : ∀ d, fields (n + 2) a d ≤ ceiling X (n + 2))
    (hbC : ∀ d, fields (n + 2) b d ≤ ceiling X (n + 2)) :
    TransformsTo grade (raw ranks fields n (fields (n + 2) a))
      (fun d => min (raw ranks fields n (fields (n + 2) b) d)
        (raw ranks fields n (fields (n + 2) b) (.inr (.inr a)))) := by
  have hm := cut_mem (sourceGrid_bot (n + 2) (Fintype.card X))
    (fields (n + 2) b) (fields (n + 2) a)
  have he := raw_agreement ranks fields n hb ha hbC haC hm
    (agree_cut (sourceGrid_bot _ _) _ _)
  have ht := (TransformsTo.refl (grade := grade) (raw ranks fields n (fields (n + 2) a))).cap
    hg (sourceGrid_visible hm)
  convert ht using 1
  exact funext (fun d => he d)

/-- An actual catalogue entry for the normalized profile supplies the upper ceiling. -/
theorem render_leaf_ceiling (n : ℕ) {p : X → ExtOrd} {G : Finset ExtOrd} {C : ExtOrd}
    (a : Q (n + 2)) (ha : fields (n + 2) a = normalize (n + 2) p)
    (hC : SelfVis (n + 2) C) (hpC : ∀ d, p d ≤ C) :
    renderAux ranks fields (n + 1) p G C (.inr a) = C := by
  change PairedSlotDecoder.decode (n + 2) (values p) G C
    (cut (grid X (n + 2)) (normalize (n + 2) p) (fields (n + 2) a)) = C
  rw [ha, cut_refl (sourceGrid_endpoint le_rfl)
    (fun _ hh => CanonicalFieldLayer.grid_bound _ _ hh)]
  exact decode_reserved_ceiling hC hpC

end
end VaughtConjecture.Knight.RecursiveRungRendering

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.RelativeLadderTableDecode
section _Consolidated_010

/-! # Exact decoding of every retained padded coordinate

The same installed birth anchor is used before and after decoding. A finite
round trip recovers the entire numerical level table, not just its occupied
field ranks. Thus unused rungs, spare tips and zero shadows are included.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.RelativeLadderLayer
open Transform Value ExtOrd
noncomputable section
variable {ι X Q : Type*} [DecidableEq ι] [Fintype X] [Fintype Q] {A : Finset ι}
  (D : CellScheme A) (hA : 0 < A.card) (field : Cell D → X) (fields : Q → X → ExtOrd)

theorem renderWith_decode_normalized (j : ℕ) (a : Q) (p : X → ExtOrd)
    (hp : ∀ x, p x ≠ ⊤) {G : Finset ExtOrd} {H T : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis j z) (hH : SelfVis j H)
    (hT : PairedSlotDecoder.decode j (PairedSlotEncoding.values p) G H T = H)
    (d : Cell (carrier D hA (X := X) (Q := Q))) :
    PairedSlotDecoder.decode j (PairedSlotEncoding.values p) G H
      (renderWith D hA field fields a (PairedSlotEncoding.normalize j p) T d) =
        renderWith D hA field fields a p H d := by
  let f := PairedSlotIncoming.encoder j (PairedSlotEncoding.values p)
  let g := PairedSlotDecoder.decode j (PairedSlotEncoding.values p) G H
  have hf := PairedSlotIncoming.encoder_bounded j (PairedSlotEncoding.values p)
  have hg : Witness (gTop j) g := PairedSlotDecoder.decode_witness hG hH
  have hinv (x : X) : g (f (p x)) = p x := by
    dsimp only [f, g]
    rw [PairedSlotIncoming.encoder_profile]
    exact PairedSlotDecoder.decode_normalize hG hH hp x
  have he := RungTableRendering.level_decode p hf.mono hg.mono hf.bot hg.bot hinv T
    (rankIndex D hA field fields a d)
  simpa only [renderWith, image, f, g, PairedSlotIncoming.encoder_profile, hT] using he

end
end VaughtConjecture.Knight.RelativeLadderLayer

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.RungMasterLocality
section _Consolidated_011

/-! # Long-rung charts including every original field

The fixed master row includes the complete field vector as well as every base
rung. Its locality is constructed from the rank table, without shortness of
the long diagonal or a catalogue anchor for the rendered profile. Actual field
grades and scope restrictions can subsequently restrict these exact readings.
This does not install a cell scheme or prove original-owner lawfulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.RungMasterLocality
open Transform Value ExtOrd LadderScalarRendering
open RecursiveRungRendering
noncomputable section
variable {X B : Type*} [Fintype X]

abbrev Master (X B : Type*) [Fintype X] := X ⊕ Base X B

def index (ranks : B → X → ℕ) (r : X → ℕ) : Master X B → ℕ
  | .inl d => r d
  | .inr v => min (FiniteProfileControllers.cut (height X) r (ranks v.1)) (v.2.val + 1)

def row (ranks : B → X → ℕ) (c : Base X B) (d : Master X B) : ExtOrd :=
  SupportLadderRows.source (c.2.val + 1) (index ranks (ranks c.1) d)

def table (ranks : B → X → ℕ) (p : X → ExtOrd) (C : ExtOrd) : Master X B → ExtOrd :=
  Sum.elim p (RungTableRendering.render ranks p C)

theorem index_agreement (ranks : B → X → ℕ) (r s : X → ℕ) (d : Master X B) :
    min (index ranks r d) (FiniteProfileControllers.cut (height X) r s) =
      min (index ranks s d) (FiniteProfileControllers.cut (height X) r s) := by
  cases d with
  | inl d => exact FiniteProfileControllers.agree_cut _ _ _ d
  | inr v =>
    have h := FiniteProfileControllers.cross_agreement (height X) r s (ranks v.1)
    dsimp only [index]
    omega

theorem table_eq_level (ranks : B → X → ℕ) (p : X → ExtOrd) (C : ExtOrd)
    (d : Master X B) :
    table ranks p C d = LadderScalarRendering.level (values p) C (index ranks (fieldRank p) d) := by
  cases d with
  | inl d => exact (field_readback p C d).symm
  | inr v => rfl

/-- The interpolation includes the old field columns, not just rung columns. -/
theorem locality [Finite B] (ranks : B → X → ℕ) (c : Base X B)
    {p : X → ExtOrd} {C : ExtOrd} (hp : ∀ d, SelfVis 1 (p d))
    (hC : SelfVis 1 C) (hb : ∀ d, p d ≤ C) :
    TransformsTo (fun _ : Master X B => 1) (row ranks c)
      (fun d => min (table ranks p C d) (table ranks p C (.inr c))) := by
  let f := LadderScalarRendering.level (values p) C
  have hf : Monotone f := level_mono (values_bound hb)
  let e := index ranks (fieldRank p) (.inr c)
  have he : e ≤ c.2.val + 1 := min_le_right _ _
  have ht (d : Master X B) :
      min (table ranks p C d) (table ranks p C (.inr c)) =
        f (min (index ranks (ranks c.1) d) e) := by
    rw [table_eq_level, table_eq_level, ← hf.map_min]
    apply congrArg f
    have ha := index_agreement ranks (fieldRank p) (ranks c.1) d
    change min (index ranks (fieldRank p) d)
      (min (FiniteProfileControllers.cut (height X) (fieldRank p) (ranks c.1))
        (c.2.val + 1)) = _
    change min (index ranks (fieldRank p) d)
      (min (FiniteProfileControllers.cut (height X) (fieldRank p) (ranks c.1))
        (c.2.val + 1)) =
      min (index ranks (ranks c.1) d)
        (min (FiniteProfileControllers.cut (height X) (fieldRank p) (ranks c.1))
          (c.2.val + 1))
    omega
  rw [funext ht]
  by_cases hzero : C = ⊥
  · have hz : ∀ i, f i = ⊥ := fun i => le_bot_iff.mp ((level_le (values_bound hb) i).trans_eq hzero)
    simp only [hz]
    exact TransformsTo.to_bot _
  by_cases hezero : e = 0
  · simp only [hezero, Nat.min_zero, show f 0 = ⊥ from level_zero _ _]
    exact TransformsTo.to_bot _
  have hlocal := SupportLadderRows.transforms_positive
    (index ranks (ranks c.1)) (c.2.val + 1) (fun i => f (min i e))
    (fun _ _ h => hf (min_le_min_right _ h))
    (by simpa only [Nat.zero_min] using level_zero (values p) C)
    (fun i => level_visible hp hC _)
    (fun i hi _ => level_pos (bot_not_values p) (values_bound hb) hzero (by omega))
  unfold row
  convert hlocal using 1
  funext d
  rw [min_assoc, min_eq_right he]

/-- A faithful normalized chart is available at the actual capped rung value. -/
theorem exists_chart [Finite B] (ranks : B → X → ℕ) (c : Base X B)
    {p : X → ExtOrd} {C : ExtOrd} (hp : ∀ d, SelfVis 1 (p d))
    (hC : SelfVis 1 C) (hb : ∀ d, p d ≤ C) :
    ∃ σ : ExtOrd → ExtOrd, Witness (gTop 1) σ ∧
      (∀ x, σ x ≤ table ranks p C (.inr c)) ∧
      ∀ d, σ (row ranks c d) = min (table ranks p C d) (table ranks p C (.inr c)) := by
  apply exists_bounded_exact_capped_witness (grade := fun _ : Master X B => 1)
    (c := .inr c) (fun _ => le_rfl) _ (locality ranks c hp hC hb)
  rw [table_eq_level]
  exact level_visible hp hC _

end
end VaughtConjecture.Knight.RungMasterLocality

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.RecursiveRungLocality
section _Consolidated_012

/-! # Charts at every inherited auxiliary owner of the recursive renderer

Higher leaf charts propagate through each later outer decoder by repaired
composition on that leaf's native short row. Long base-rung charts are instead
read directly from the exact whole-base formula. Every chart includes complete
original fields and all auxiliaries at or below the owner's birth grade.

This proves the auxiliary-owner locality incidences on the tagged master
inventory. Geometric installation, original-owner lawfulness, catalogue
admission and the availability ledger remain separate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.RecursiveRungLocality
open Transform Value ExtOrd SourcePrefixRows SharpWitnessComposition
open PairedSlotEncoding PairedSlotComparison RecursiveRungRendering
noncomputable section
universe u v
variable {X : Type u} {B : Type v} [Fintype X] {Q : ℕ → Type v}

/-- Literal inclusion: each later grade retains every earlier coordinate. -/
def raiseAux {n : ℕ} : (t : ℕ) → Aux X B Q n → Aux X B Q (n + t)
  | 0, d => d
  | t + 1, d => .inl (raiseAux t d)

def raise {n : ℕ} (t : ℕ) : Point X B Q n → Point X B Q (n + t) :=
  Sum.map id (raiseAux t)

theorem raise_zero {n : ℕ} (d : Point X B Q n) : raise 0 d = d := by
  cases d <;> rfl

theorem raise_injective {n : ℕ} (t : ℕ) :
    Function.Injective (raise (X := X) (B := B) (Q := Q) (n := n) t) := by
  have hi : Function.Injective (raiseAux (X := X) (B := B) (Q := Q) (n := n) t) := by
    induction t with
    | zero => exact Function.injective_id
    | succ t ih => exact Sum.inl_injective.comp ih
  exact Sum.map_injective.mpr ⟨Function.injective_id, hi⟩

variable (ranks : B → X → ℕ) (fields : (j : ℕ) → Q j → X → ExtOrd)

/-- Restriction of a later rendering is an outer image of a new lower call,
not an equality with the earlier rendering at the old parameters. -/
theorem render_raise_succ {n : ℕ} (t : ℕ) {p : X → ExtOrd}
    {G : Finset ExtOrd} {C : ExtOrd} (hp : ∀ d, p d ≠ ⊤)
    (hG : ∀ z ∈ G, SelfVis (n + t + 2) z) (hC : SelfVis (n + t + 2) C)
    (d : Point X B Q n) :
    render ranks fields (n + (t + 1)) p G C (raise (t + 1) d) =
      PairedSlotDecoder.decode (n + t + 2) (values p) G C
        (render ranks fields (n + t) (normalize (n + t + 2) p)
          (grid X (n + t + 2)) (ceiling X (n + t + 2)) (raise t d)) := by
  cases d with
  | inl d => exact (PairedSlotDecoder.decode_normalize hG hC hp d).symm
  | inr d => rfl

private theorem normalized_bound (j : ℕ) {p : X → ExtOrd} (hp : ∀ d, p d ≠ ⊤) (d : X) :
    normalize j p d ≤ ceiling X j := by
  apply (PairedSlotProfiles.normalize_le_ceiling hp d).trans
  apply ofOrd_le_ofOrd.mpr
  exact add_le_add (by gcongr; omega) le_rfl

private theorem normalized_proper (j : ℕ) {p : X → ExtOrd} (hp : ∀ d, p d ≠ ⊤) :
    ∀ d, normalize j p d ≠ ⊤ :=
  (CanonicalPairedProfiles.normalize_mem_inventory X j hp).2

private theorem cap_bounded {j : ℕ} {h : ExtOrd} (hh : SelfVis j h) :
    BoundedMap j (fun x : ExtOrd => min x h) where
  bot := min_eq_left bot_le
  mono := fun _ _ hxy => min_le_min_right _ hxy
  comm x k i hk hi := by
    rw [(extVisibilityReplace_mono k i hi).map_min,
      evr_eq_self_of_selfVis (selfVis_mono hh hk) i]

/-- At its birth grade, every catalogue leaf has a constructed faithful chart.
The rendered input need not itself have a catalogue entry. -/
theorem leaf_chart (n : ℕ) (a : Q (n + 2))
    (ha : ∀ d, fields (n + 2) a d ≠ ⊤)
    (haC : ∀ d, fields (n + 2) a d ≤ ceiling X (n + 2))
    (haS : ∀ d, Short (n + 2) (fields (n + 2) a d))
    {p : X → ExtOrd} {G : Finset ExtOrd} {C : ExtOrd}
    (hp : ∀ d, p d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis (n + 2) z) (hC : SelfVis (n + 2) C) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop (n + 2)) τ ∧
      ∀ d, τ (raw ranks fields n (fields (n + 2) a) d) =
        min (render ranks fields (n + 1) p G C d)
          (render ranks fields (n + 1) p G C (.inr (.inr a))) := by
  let q := normalize (n + 2) p
  let h := cut (grid X (n + 2)) q (fields (n + 2) a)
  have hh : h ∈ grid X (n + 2) := cut_mem (sourceGrid_bot _ _) _ _
  have hag := raw_agreement ranks fields n (normalized_proper _ hp) ha
    (normalized_bound _ hp) haC hh (agree_cut (sourceGrid_bot _ _) _ _)
  let σ := (fun x : ExtOrd => min x h) ∘ trim (n + 2)
  have hσ : Witness (gTop (n + 2)) σ := (cap_bounded (sourceGrid_visible hh)).witness
  have hshort (d : Point X B Q (n + 1)) :
      Short (n + 2) (raw ranks fields n (fields (n + 2) a) d) :=
    raw_short ranks fields n haS d
  obtain ⟨τ, hτ, hread⟩ := comp_read hσ (PairedSlotDecoder.decode_witness hG hC) le_rfl
  refine ⟨τ, hτ, fun d => ?_⟩
  rw [hread _ (hshort d)]
  change PairedSlotDecoder.decode (n + 2) (values p) G C
    (min (trim (n + 2) (raw ranks fields n (fields (n + 2) a) d)) h) = _
  rw [trim_of_short (hshort d), ← hag d,
    (PairedSlotDecoder.decode_witness hG hC).mono.map_min,
    ← render_eq_decode ranks fields n hp hG hC d]
  rfl

/-- A leaf's native row stays literal through arbitrarily many later grades.
Only its source row is short; the inherited long rung rows are not flattened. -/
theorem inherited_leaf_chart (n t : ℕ) (a : Q (n + 2))
    (ha : ∀ d, fields (n + 2) a d ≠ ⊤)
    (haC : ∀ d, fields (n + 2) a d ≤ ceiling X (n + 2))
    (haS : ∀ d, Short (n + 2) (fields (n + 2) a d))
    {p : X → ExtOrd} {G : Finset ExtOrd} {C : ExtOrd}
    (hp : ∀ d, p d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis (n + t + 2) z)
    (hC : SelfVis (n + t + 2) C) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop (n + 2)) τ ∧
      ∀ d : Point X B Q (n + 1), τ (raw ranks fields n (fields (n + 2) a) d) =
        min (render ranks fields (n + 1 + t) p G C (raise t d))
          (render ranks fields (n + 1 + t) p G C (raise t (.inr (.inr a)))) := by
  induction t generalizing p G C with
  | zero =>
    simpa only [Nat.add_zero, raise_zero] using leaf_chart ranks fields n a ha haC haS hp hG hC
  | succ t ih =>
    have hj : n + (t + 1) + 2 = n + 1 + t + 2 := by omega
    have hG' : ∀ z ∈ G, SelfVis (n + 1 + t + 2) z := hj ▸ hG
    have hC' : SelfVis (n + 1 + t + 2) C := hj ▸ hC
    obtain ⟨σ, hσ, hs⟩ := ih (p := normalize (n + 1 + t + 2) p)
      (G := grid X (n + 1 + t + 2)) (C := ceiling X (n + 1 + t + 2))
      (normalized_proper (n + 1 + t + 2) hp)
      (fun _ hz => selfVis_mono (sourceGrid_visible hz) (by omega))
      (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) (by omega))
    have hν := PairedSlotDecoder.decode_witness (S := values p) hG' hC'
    obtain ⟨τ, hτ, ht⟩ := comp_read hσ hν (by omega : n + 2 ≤ n + 1 + t + 2)
    refine ⟨τ, hτ, fun d => ?_⟩
    rw [ht _ (raw_short ranks fields n haS d), hs,
      hν.mono.map_min,
      render_raise_succ ranks fields (n := n + 1) t hp hG' hC' d,
      render_raise_succ ranks fields (n := n + 1) t hp hG' hC' (.inr (.inr a))]

def basePoint (n : ℕ) : RungMasterLocality.Master X B → Point X B Q n :=
  Sum.map id (baseAt n)

/-- The exact base formula includes original field columns as well as rungs. -/
theorem render_base_master (n : ℕ) {p : X → ExtOrd} {G : Finset ExtOrd} {C : ExtOrd}
    (hp : ∀ d, p d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis (n + 1) z)
    (hC : SelfVis (n + 1) C) (hb : ∀ d, p d ≤ C) (d : RungMasterLocality.Master X B) :
    render ranks fields n p G C (basePoint n d) = RungMasterLocality.table ranks p C d := by
  cases d with
  | inl d => rfl
  | inr v =>
    exact render_base ranks fields n hp hG hC hb v

/-- Long inherited rung charts use the direct table interpolation, not composition. -/
theorem inherited_rung_chart [Finite B] (n : ℕ) (c : Base X B)
    {p : X → ExtOrd} {G : Finset ExtOrd} {C : ExtOrd}
    (hp : ∀ d, p d ≠ ⊤) (hv : ∀ d, SelfVis 1 (p d))
    (hG : ∀ z ∈ G, SelfVis (n + 1) z) (hC : SelfVis (n + 1) C)
    (hb : ∀ d, p d ≤ C) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop 1) τ ∧
      ∀ d : RungMasterLocality.Master X B, τ (RungMasterLocality.row ranks c d) =
        min (render ranks fields n p G C (basePoint n d))
          (render ranks fields n p G C (basePoint n (.inr c))) := by
  obtain ⟨τ, hτ, _, hr⟩ := RungMasterLocality.exists_chart ranks c hv
    (selfVis_mono hC (by omega)) hb
  refine ⟨τ, hτ, fun d => ?_⟩
  rw [render_base_master ranks fields n hp hG hC hb,
    render_base_master ranks fields n hp hG hC hb]
  exact hr d

end
end VaughtConjecture.Knight.RecursiveRungLocality

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.LowOnlyRecursiveCharts
section _Consolidated_013

/-! # Recursive auxiliary charts for the actual LOW catalogues

Every source grade uses its own finite admitted catalogue. Canonical membership
supplies properness, bounds and native shortness; present-cell lawfulness and
future visibility supply grade-one visibility on the complete field vector.
Thus the recursive charts specialize without an abstract source-row contract.

This is numerical auxiliary locality, not original-owner lawfulness or an
installed scope geometry. It neither promotes admission to a higher cutoff nor
asserts equality of renderings made at different construction grades.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyRecursiveCharts
open Transform Value ExtOrd CappedDonor LowOnly
open PairedSlotEncoding RecursiveRungRendering RecursiveRungLocality
open SharpWitnessComposition
noncomputable section
variable {m K : ℕ} {P C : SemScheme m} (F : LowOnly.Family P C K)

private theorem lower_visible_one {D : SemScheme m} {j : ℕ}
    {v : Cell D.scheme → ExtOrd}
    (hv : RespectsSemanticsBelow D.rows (effC m j) (fun d => v d.1))
    (hf : ∀ d, j < D.scheme.grade d → SelfVis 1 (v d)) (d : Cell D.scheme) :
    SelfVis 1 (v d) := by
  by_cases hd : D.scheme.grade d ≤ j
  · let d' : D.scheme.below (effC m j) :=
      ⟨d, Finset.subset_univ _, le_min hd (gradeC_le d)⟩
    exact selfVis_mono (hv.orderly d').symm (D.scheme.grade_pos d)
  · exact hf d (Nat.lt_of_not_ge hd)

/-- Future fields and the free cutoff are covered too. -/
theorem profile_visible_one {j : ℕ} (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S) (d : Field P C) : SelfVis 1 (S.profile d) := by
  rcases d with d | d | d
  · exact lower_visible_one hS.lawfulP hS.futureP d
  · exact lower_visible_one hS.lawfulC hS.futureC d
  · exact selfVis_mono hS.cutoff (le_min hj F.gap.K_pos)

def ranks (a : F.Anchor 1) : Field P C → ℕ :=
  LadderScalarRendering.fieldRank (F.fields 1 a)

theorem anchor_proper {j : ℕ} (a : F.Anchor j) (d : Field P C) :
    F.fields j a d ≠ ⊤ := a.property.1.2 d

theorem anchor_bound {j : ℕ} (a : F.Anchor j) (d : Field P C) :
    F.fields j a d ≤ ceiling (Field P C) j := by
  apply (CanonicalPairedProfiles.inventory_bound _ _ a.property.1 d).trans
  exact ofOrd_le_ofOrd.mpr (add_le_add (by gcongr; omega) le_rfl)

theorem anchor_short {j : ℕ} (a : F.Anchor j) (d : Field P C) :
    Short j (F.fields j a d) :=
  CanonicalPairedProfiles.inventory_short _ _ a.property.1 d

theorem anchor_visible_one {j : ℕ} (hj : 1 ≤ j) (a : F.Anchor j) (d : Field P C) :
    SelfVis 1 (F.fields j a d) := by
  obtain ⟨S, hS, he⟩ := a.property.2
  change SelfVis 1 (a.val d)
  rw [← he]
  exact profile_visible_one F hj hS d

/-- All higher catalogue leaves, at every later rendering stage. The source
assumptions in the generic chart theorem are discharged by actual membership. -/
theorem leaf_chart (n t : ℕ) (a : F.Anchor (n + 2))
    (p : F.Anchor (n + t + 2)) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop (n + 2)) τ ∧
      ∀ d : Point (Field P C) (F.Anchor 1) F.Anchor (n + 1),
        τ (raw (ranks F) F.fields n (F.fields (n + 2) a) d) =
          min (render (ranks F) F.fields (n + 1 + t) (F.fields (n + t + 2) p)
            (grid (Field P C) (n + t + 2)) (ceiling (Field P C) (n + t + 2)) (raise t d))
            (render (ranks F) F.fields (n + 1 + t) (F.fields (n + t + 2) p)
              (grid (Field P C) (n + t + 2)) (ceiling (Field P C) (n + t + 2))
                (raise t (.inr (.inr a)))) :=
  inherited_leaf_chart (ranks F) F.fields n t a
    (anchor_proper F a) (anchor_bound F a) (anchor_short F a)
    (anchor_proper F p) (fun _ hz => PairedSlotComparison.sourceGrid_visible hz)
    (PairedSlotComparison.sourceGrid_visible (PairedSlotComparison.sourceGrid_endpoint le_rfl))

/-- Native long-rung rows read every admitted source at every later grade. -/
theorem rung_chart (n : ℕ) (c : Base (Field P C) (F.Anchor 1)) (p : F.Anchor (n + 1)) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop 1) τ ∧
      ∀ d : RungMasterLocality.Master (Field P C) (F.Anchor 1),
        τ (RungMasterLocality.row (ranks F) c d) =
          min (render (ranks F) F.fields n (F.fields (n + 1) p)
            (grid (Field P C) (n + 1)) (ceiling (Field P C) (n + 1)) (basePoint n d))
            (render (ranks F) F.fields n (F.fields (n + 1) p)
              (grid (Field P C) (n + 1)) (ceiling (Field P C) (n + 1))
                (basePoint n (.inr c))) :=
  inherited_rung_chart (ranks F) F.fields n c
    (anchor_proper F p) (anchor_visible_one F (by omega) p)
    (fun _ hz => PairedSlotComparison.sourceGrid_visible hz)
    (PairedSlotComparison.sourceGrid_visible (PairedSlotComparison.sourceGrid_endpoint le_rfl))
    (anchor_bound F p)

end
end VaughtConjecture.Knight.LowOnlyRecursiveCharts

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.LowOnlyRecursiveCoverage
section _Consolidated_014

/-! # Constructed catalogue coverage for recursive LOW rendering

Downward admission keeps the complete source vector, including crossing and
future fields. Normalizing at the lower grade therefore constructs an actual
member of that grade's fixed catalogue. The base rank match and the ceiling
leaf at every retained higher grade are consequences, not coverage premises.

Original fields are read literally, so their lawful restrictions are inherited
without composing witnesses on long original rows. These are numerical master
vectors: scope placement and the physical availability and lifting ledgers are
not asserted here. No upward admission or cross-grade rendering equality is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyRecursiveCoverage
open Transform Value ExtOrd CappedDonor LowOnly
open PairedSlotEncoding PairedSlotComparison RecursiveRungRendering RecursiveRungLocality
open LowOnlyRecursiveCharts
noncomputable section
variable {m K : ℕ} {P C : SemScheme m} (F : LowOnly.Family P C K)

/-- The same complete state is admitted at every lower cutoff. Crossing fields
are one-visible by their old lawfulness, not by a new source-family assumption. -/
theorem admissible_down {i j : ℕ} (hj : 1 ≤ j) (hij : i ≤ j)
    {S : State P C} (hS : F.Admissible j S) : F.Admissible i S where
  lawfulP := hS.lawfulP.mono (CappedDonor.Ref.effC_mono hij)
  lawfulC := hS.lawfulC.mono (CappedDonor.Ref.effC_mono hij)
  shared := hS.shared
  futureP d _ := profile_visible_one F hj hS (.inl d)
  futureC d _ := profile_visible_one F hj hS (.inr (.inl d))
  cutoff := selfVis_mono hS.cutoff (min_le_min_right K hij)
  low hKi hm d hd := hS.low (hKi.trans hij) hm d hd

/-- Canonical normalization at a lower grade lands in the existing catalogue. -/
def normalizedAnchor {i j : ℕ} (hi : 1 ≤ i) (hij : i ≤ j)
    {S : State P C} (hS : F.Admissible j S) (hp : ∀ d, S.profile d ≠ ⊤) : F.Anchor i :=
  ⟨(S.normalize i).profile, LowOnly.Family.normalize_inventory i hp,
    S.normalize i, F.normalize_admissible hi (admissible_down F (hi.trans hij) hij hS), rfl⟩

theorem normalizedAnchor_fields {i j : ℕ} (hi : 1 ≤ i) (hij : i ≤ j)
    {S : State P C} (hS : F.Admissible j S) (hp : ∀ d, S.profile d ≠ ⊤) :
    F.fields i (normalizedAnchor F hi hij hS hp) = normalize i S.profile :=
  funext (State.profile_normalize i S)

/-- The grade-one catalogue contains the rank profile of every proper admitted
source, even when its numerical fields were born at higher grades. -/
theorem base_rank_match {j : ℕ} (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S) (hp : ∀ d, S.profile d ≠ ⊤) :
    ranks F (normalizedAnchor F le_rfl hj hS hp) =
      LadderScalarRendering.fieldRank S.profile := by
  unfold ranks
  rw [normalizedAnchor_fields]
  exact funext (ReceivingCatalogueRanks.fieldRank_normalize 1 S.profile hp)

/-- Actual base lawfulness, with the matching anchor now constructed. -/
theorem base_lawful (n : ℕ) {S : State P C} (hS : F.Admissible (n + 1) S)
    (hp : ∀ d, S.profile d ≠ ⊤) {G : Finset ExtOrd} {h : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis (n + 1) z) (hh : SelfVis (n + 1) h)
    (hb : ∀ d, S.profile d ≤ h) :
    RungOnlyLadder.Lawful (ranks F)
      (fun v => renderAux (ranks F) F.fields n S.profile G h (baseAt n v)) :=
  render_base_lawful (ranks F) F.fields n (normalizedAnchor F le_rfl (by omega) hS hp)
    (base_rank_match F (by omega) hS hp) hp (profile_visible_one F (by omega) hS) hG hh hb

/-- A named spare tip in the unchanged grade-one catalogue reads the ceiling. -/
theorem base_ceiling (n : ℕ) {S : State P C} (hS : F.Admissible (n + 1) S)
    (hp : ∀ d, S.profile d ≠ ⊤) {G : Finset ExtOrd} {h : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis (n + 1) z) (hh : SelfVis (n + 1) h)
    (hb : ∀ d, S.profile d ≤ h) :
    ∃ a : F.Anchor 1,
      renderAux (ranks F) F.fields n S.profile G h
        (baseAt n (a, Fin.last (Fintype.card (Field P C)))) = h :=
  ⟨normalizedAnchor F le_rfl (by omega) hS hp,
    render_base_ceiling (ranks F) F.fields n _
      (base_rank_match F (by omega) hS hp) hp hG hh hb⟩

/-- Every retained higher birth grade has an actual ceiling leaf. In a later
call the leaf is selected from the normalized lower call, not from an assumed
equality with an independently rendered section. -/
theorem inherited_leaf_ceiling (n t : ℕ) {S : State P C}
    (hS : F.Admissible (n + t + 2) S) (hp : ∀ d, S.profile d ≠ ⊤)
    {G : Finset ExtOrd} {h : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis (n + t + 2) z) (hh : SelfVis (n + t + 2) h)
    (hb : ∀ d, S.profile d ≤ h) :
    ∃ a : F.Anchor (n + 2),
      render (ranks F) F.fields (n + 1 + t) S.profile G h
        (raise t (.inr (.inr a))) = h := by
  induction t generalizing S G h with
  | zero =>
    let a := normalizedAnchor F (by omega : 1 ≤ n + 2) le_rfl hS hp
    refine ⟨a, ?_⟩
    change renderAux (ranks F) F.fields (n + 1) S.profile G h (.inr a) = h
    exact
      render_leaf_ceiling (ranks F) F.fields n a
        (normalizedAnchor_fields F (by omega) le_rfl hS hp) hh hb
  | succ t ih =>
    have hj : n + (t + 1) + 2 = n + 1 + t + 2 := by omega
    have hS' : F.Admissible (n + 1 + t + 2) S := hj ▸ hS
    have hG' : ∀ z ∈ G, SelfVis (n + 1 + t + 2) z := hj ▸ hG
    have hh' : SelfVis (n + 1 + t + 2) h := hj ▸ hh
    let T := S.normalize (n + 1 + t + 2)
    have hT := F.normalize_admissible (by omega : 1 ≤ n + 1 + t + 2) hS'
    have hmem := LowOnly.Family.normalize_inventory (n + 1 + t + 2) hp
    have hproper : ∀ d, T.profile d ≠ ⊤ := hmem.2
    have hbound : ∀ d, T.profile d ≤ ceiling (Field P C) (n + 1 + t + 2) :=
      anchor_bound F (⟨T.profile, hmem, T, hT, rfl⟩ : F.Anchor (n + 1 + t + 2))
    obtain ⟨a, ha⟩ := ih (admissible_down F (by omega) (by omega) hT) hproper
      (G := grid (Field P C) (n + 1 + t + 2))
      (h := ceiling (Field P C) (n + 1 + t + 2))
      (fun _ hz => selfVis_mono (sourceGrid_visible hz) (by omega))
      (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) (by omega)) hbound
    refine ⟨a, ?_⟩
    rw [render_raise_succ (ranks F) F.fields (n := n + 1) t hp hG' hh']
    have hprofile : T.profile = normalize (n + 1 + t + 2) S.profile :=
      funext (State.profile_normalize _ S)
    rw [← hprofile, ha]
    exact decode_reserved_ceiling hh' hb

/-- The birth grade of an auxiliary in the fixed recursive inventory. -/
def auxGrade : (n : ℕ) → Aux (Field P C) (F.Anchor 1) F.Anchor n → ℕ
  | 0, _ => 1
  | n + 1, .inl d => auxGrade n d
  | n + 1, .inr _ => n + 2

theorem raiseAux_grade {n : ℕ} (t : ℕ)
    (d : Aux (Field P C) (F.Anchor 1) F.Anchor n) :
    auxGrade F (n + t) (raiseAux t d) = auxGrade F n d := by
  induction t with
  | zero => rfl
  | succ t ih => exact ih

theorem baseAt_grade (n : ℕ) (d : Base (Field P C) (F.Anchor 1)) :
    auxGrade F n (baseAt n d) = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => exact ih

/-- Every present positive grade has a ceiling occurrence. This supplies the
numerical witness for availability; actual scope membership is still separate. -/
theorem ceiling_at_grade (n k : ℕ) (hk : 1 ≤ k) (hkn : k ≤ n + 1)
    {S : State P C} (hS : F.Admissible (n + 1) S) (hp : ∀ d, S.profile d ≠ ⊤)
    {G : Finset ExtOrd} {h : ExtOrd} (hG : ∀ z ∈ G, SelfVis (n + 1) z)
    (hh : SelfVis (n + 1) h) (hb : ∀ d, S.profile d ≤ h) :
    ∃ a : Aux (Field P C) (F.Anchor 1) F.Anchor n,
      auxGrade F n a = k ∧ renderAux (ranks F) F.fields n S.profile G h a = h := by
  rcases k with _ | k
  · omega
  rcases k with _ | k
  · obtain ⟨a, ha⟩ := base_ceiling F n hS hp hG hh hb
    exact ⟨baseAt n (a, Fin.last (Fintype.card (Field P C))), baseAt_grade F n _, ha⟩
  · obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le (show k + 1 ≤ n by omega)
    have he : k + 1 + t + 1 = k + t + 2 := by omega
    obtain ⟨a, ha⟩ := inherited_leaf_ceiling F k t (he ▸ hS) hp (he ▸ hG) (he ▸ hh) hb
    refine ⟨raiseAux t (.inr a), ?_, ha⟩
    exact raiseAux_grade F (n := k + 1) t (.inr a)

/-- A constructed same-grade auxiliary dominates any chosen master coordinate.
No matching anchor or ceiling-leaf premise is passed by the caller. -/
theorem exists_dominating_at_grade (n k : ℕ) (hk : 1 ≤ k) (hkn : k ≤ n + 1)
    {S : State P C} (hS : F.Admissible (n + 1) S) (hp : ∀ d, S.profile d ≠ ⊤)
    {G : Finset ExtOrd} {h : ExtOrd} (hG : ∀ z ∈ G, SelfVis (n + 1) z)
    (hh : SelfVis (n + 1) h) (hb : ∀ d, S.profile d ≤ h)
    (d : Point (Field P C) (F.Anchor 1) F.Anchor n) :
    ∃ a : Aux (Field P C) (F.Anchor 1) F.Anchor n, auxGrade F n a = k ∧
      render (ranks F) F.fields n S.profile G h d ≤
        renderAux (ranks F) F.fields n S.profile G h a := by
  obtain ⟨a, hgrade, ha⟩ := ceiling_at_grade F n k hk hkn hS hp hG hh hb
  refine ⟨a, hgrade, ?_⟩
  rw [ha]
  cases d with
  | inl d => exact hb d
  | inr d => exact renderAux_bound (ranks F) F.fields n hh hb d

/-- Literal original-field columns retain donor lawfulness at every lower grade.
This includes long rows; no decoding-composition premise is used. -/
theorem donor_respects (n : ℕ) {i : ℕ} (hi : i ≤ n + 1) {S : State P C}
    (hS : F.Admissible (n + 1) S) (G : Finset ExtOrd) (h : ExtOrd) :
    RespectsSemanticsBelow P.rows (effC m i)
      (fun d => render (ranks F) F.fields n S.profile G h (.inl (.inl d.1))) :=
  hS.lawfulP.mono (CappedDonor.Ref.effC_mono hi)

/-- The private restriction is likewise the original lawful section, literally. -/
theorem private_respects (n : ℕ) {i : ℕ} (hi : i ≤ n + 1) {S : State P C}
    (hS : F.Admissible (n + 1) S) (G : Finset ExtOrd) (h : ExtOrd) :
    RespectsSemanticsBelow C.rows (effC m i)
      (fun d => render (ranks F) F.fields n S.profile G h (.inl (.inr (.inl d.1)))) :=
  hS.lawfulC.mono (CappedDonor.Ref.effC_mono hi)

end
end VaughtConjecture.Knight.LowOnlyRecursiveCoverage

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.ScopeBoundary
section _Consolidated_015

/-! # Literal restriction to a point scope without changing point names

This restriction keeps the actual ordered occurrences whose supports lie in
`B`. Every retained owner's entire lower domain is preserved. It is used before
installing a full-scope source layer on a proper mixed scope of a larger carrier.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ScopeBoundary
open AmalgamationPlan Transform Value ExtOrd
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
variable (D : CellScheme A) (B : Finset ι) (hB : B ∈ D.plan)

def inventory : Finset (Cell D) := Finset.univ.filter (fun d => D.scope d ⊆ B)

def scheme : CellScheme B where
  plan := Plan.restrictPlan D.plan B
  isPlan := Plan.restrict_isPlan D.isPlan hB
  card := (inventory D B).card
  cell c := D.cell ((inventory D B).orderEmbOfFin rfl c)
  cell_mem c := by
    obtain ⟨hs, hk, hc⟩ := Plan.mem_gradedPlan.mp
      (D.cell_mem ((inventory D B).orderEmbOfFin rfl c))
    exact Plan.mem_gradedPlan.mpr ⟨Finset.mem_inter.mpr
      ⟨hs, Finset.mem_powerset.mpr
        (Finset.mem_filter.mp ((inventory D B).orderEmbOfFin_mem rfl c)).2⟩, hk, hc⟩

def toCell : Cell (scheme D B hB) ↪o Cell D := (inventory D B).orderEmbOfFin rfl

theorem cell_eq (d : Cell (scheme D B hB)) :
    (scheme D B hB).cell d = D.cell (toCell D B hB d) := rfl

theorem scope_bound (d : Cell (scheme D B hB)) : D.scope (toCell D B hB d) ⊆ B :=
  (Finset.mem_filter.mp ((inventory D B).orderEmbOfFin_mem rfl d)).2

theorem exhaustive {d : Cell D} (hd : D.scope d ⊆ B) : ∃ c, toCell D B hB c = d := by
  have hm : d ∈ Set.range ((inventory D B).orderEmbOfFin (k := (inventory D B).card) rfl) := by
    rw [Finset.range_orderEmbOfFin]
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd⟩
  exact hm

def belowEquiv (BJ : Finset ι × ℕ) (hBJ : BJ.1 ⊆ B) :
    (scheme D B hB).below BJ ≃ D.below BJ :=
  Equiv.ofBijective (fun d => ⟨toCell D B hB d.1, d.2⟩) ⟨by
    intro a b hab
    exact Subtype.ext ((toCell D B hB).injective
      (congrArg (fun z : D.below BJ => z.1) hab)), by
    intro d
    obtain ⟨c, hc⟩ := exhaustive D B hB (d.2.1.trans hBJ)
    refine ⟨⟨c, ?_⟩, Subtype.ext hc⟩
    simpa only [cell_eq, hc] using d.2⟩

variable (sem : Semantics D)

def rows : Semantics (scheme D B hB) where
  E c d := sem.E (toCell D B hB c)
    (belowEquiv D B hB ((scheme D B hB).cell c) (scope_bound D B hB c) d)
  orderly c _d := sem.orderly (toCell D B hB c) _

theorem row_read (c : Cell (scheme D B hB))
    (d : (scheme D B hB).below ((scheme D B hB).cell c)) :
    (rows D B hB sem).E c d = sem.E (toCell D B hB c)
      (belowEquiv D B hB ((scheme D B hB).cell c) (scope_bound D B hB c) d) := rfl

theorem respects_iff (BJ : Finset ι × ℕ) (hBJ : BJ.1 ⊆ B)
    (p : (scheme D B hB).below BJ → ExtOrd) :
    RespectsSemanticsBelow (rows D B hB sem) BJ p ↔
      RespectsSemanticsBelow sem BJ (p ∘ (belowEquiv D B hB BJ hBJ).symm) :=
  respects_iff_of_equiv (belowEquiv D B hB BJ hBJ) (fun _ => rfl) (fun _ _ => Iff.rfl)
    (fun _ _ _ => rfl) p

theorem pullback_respects {BJ : Finset ι × ℕ} (hBJ : BJ.1 ⊆ B)
    {p : D.below BJ → ExtOrd} (hp : RespectsSemanticsBelow sem BJ p) :
    RespectsSemanticsBelow (rows D B hB sem) BJ (p ∘ belowEquiv D B hB BJ hBJ) := by
  apply (respects_iff D B hB sem BJ hBJ _).mpr
  simpa only [Function.comp_def, Equiv.apply_symm_apply] using hp

theorem consistent (hs : sem.IsConsistent) : (rows D B hB sem).IsConsistent := by
  intro c
  exact pullback_respects D B hB sem (scope_bound D B hB c) (hs (toCell D B hB c))

theorem coded (hs : sem.IsCoded) : (rows D B hB sem).IsCoded := fun _ _ => hs _ _

end
end VaughtConjecture.Knight.ScopeBoundary

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.ScopedSourcePrefixLayer
section _Consolidated_016

/-! # Prefix rows on their actual lower domain

Unlike `SourcePrefixLayer.Data`, this installer allows retained proper owners
above the new full-scope grade. The selected lower profiles need be lawful only
at owners belonging to the new row's lower domain. Separation protects all
other old rows. Construction of the selected profiles is a separate producer.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ScopedSourcePrefixLayer
open Transform Value ExtOrd SourcePrefixRows SourcePrefixLayer
noncomputable section

variable {ι X : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {k : ℕ}

theorem respects_below_of_lower (sem : Semantics D) (J : Finset ι × ℕ)
    (p : Cell D → ExtOrd)
    (hl : ∀ c : D.below J, RespectsSemanticsBelow sem (D.cell c.1) (fun d => p d.1)) :
    RespectsSemanticsBelow sem J (fun d => p d.1) where
  orderly d := (hl d).orderly ⟨d.1, GradedLe.refl _⟩
  locality c := (hl c).locality ⟨c.1, GradedLe.refl _⟩
  availability c t hs hg := by
    obtain ⟨w, hw, hle⟩ := (hl t).availability
      ⟨c.1, hs, hg.le⟩ ⟨t.1, GradedLe.refl _⟩ hs hg
    exact ⟨⟨w.1, w.2.trans t.2⟩, hw, hle⟩

structure Data (D : CellScheme A) (k : ℕ) (X : Type*) where
  base : Semantics D
  separated : ∀ c : Cell D, D.cell c ≠ (A, k) → ¬ GradedLe (A, k) (D.cell c)
  grid : Finset ExtOrd
  bot_mem : ⊥ ∈ grid
  ceiling : ExtOrd
  ceiling_mem : ceiling ∈ grid
  grid_bound : ∀ h ∈ grid, h ≤ ceiling
  grid_visible : ∀ h ∈ grid, SelfVis k h
  boundary : Controller D k → X → ExtOrd
  lower : Controller D k → Cell D → ExtOrd
  lower_bound : ∀ q d, D.grade d ≤ k → D.cell d ≠ (A, k) → lower q d ≤ ceiling
  lower_lawful : ∀ q c, D.grade c ≤ k → D.cell c ≠ (A, k) →
    RespectsSemanticsBelow base (D.cell c) (fun d => lower q d.1)
  grid_agreement : ∀ p q h, h ∈ grid → Agree (boundary p) (boundary q) h →
    ∀ d, D.grade d ≤ k → D.cell d ≠ (A, k) → min (lower p d) h = min (lower q d) h

namespace Data
variable (F : Data D k X)

include F in
theorem below_old {c : Cell D} (hc : D.cell c ≠ (A, k)) (d : D.below (D.cell c)) :
    D.cell d.1 ≠ (A, k) := fun hd => F.separated c hc (hd ▸ d.2)

def profile (q : Controller D k) (d : Cell D) : ExtOrd :=
  if hd : D.cell d = (A, k) then cut F.grid (F.boundary q) (F.boundary ⟨d, hd⟩)
  else F.lower q d

theorem profile_old (q : Controller D k) {d : Cell D} (hd : D.cell d ≠ (A, k)) :
    F.profile q d = F.lower q d := by simp only [profile, hd, ↓reduceDIte]

theorem profile_new (q p : Controller D k) :
    F.profile q p.1 = cut F.grid (F.boundary q) (F.boundary p) := by
  simp only [profile, p.2, ↓reduceDIte]

theorem profile_diagonal (q : Controller D k) : F.profile q q.1 = F.ceiling := by
  rw [F.profile_new]
  exact cut_refl F.ceiling_mem F.grid_bound _

theorem profile_bound (q : Controller D k) (d : Cell D) (hd : D.grade d ≤ k) :
    F.profile q d ≤ F.ceiling := by
  by_cases he : D.cell d = (A, k)
  · rw [show d = (⟨d, he⟩ : Controller D k).1 from rfl, F.profile_new]
    exact cut_le F.grid_bound _ _
  · rw [F.profile_old q he]
    exact F.lower_bound q d hd he

theorem profile_visible (q : Controller D k) (d : Cell D) (hd : D.grade d ≤ k) :
    SelfVis (D.grade d) (F.profile q d) := by
  by_cases he : D.cell d = (A, k)
  · rw [show D.grade d = k from congrArg Prod.snd he,
      show d = (⟨d, he⟩ : Controller D k).1 from rfl, F.profile_new]
    exact F.grid_visible _ (cut_mem F.bot_mem _ _)
  · rw [F.profile_old q he]
    exact ((F.lower_lawful q d hd he).orderly ⟨d, GradedLe.refl _⟩).symm

theorem profile_agreement (p q : Controller D k) (d : Cell D) (hd : D.grade d ≤ k) :
    min (F.profile p d) (cut F.grid (F.boundary p) (F.boundary q)) =
      min (F.profile q d) (cut F.grid (F.boundary p) (F.boundary q)) := by
  by_cases he : D.cell d = (A, k)
  · rw [show d = (⟨d, he⟩ : Controller D k).1 from rfl, F.profile_new, F.profile_new]
    exact cross_agreement F.bot_mem _ _ _
  · rw [F.profile_old p he, F.profile_old q he]
    exact F.grid_agreement p q _ (cut_mem F.bot_mem _ _) (agree_cut F.bot_mem _ _) d hd he

theorem profile_prefix {p q : Controller D k} {h : ExtOrd}
    (hh : h ∈ F.grid) (hpq : Agree (F.boundary p) (F.boundary q) h) :
    Agree (fun d : D.below (A, k) => F.profile p d.1)
      (fun d : D.below (A, k) => F.profile q d.1) h := by
  have ha : Agree (fun d : D.below (A, k) => F.profile p d.1)
      (fun d : D.below (A, k) => F.profile q d.1)
      (cut F.grid (F.boundary p) (F.boundary q)) :=
    fun d => F.profile_agreement p q d.1 d.2.2
  exact ha.mono (le_cut hh hpq)

def rows : Semantics D where
  E c d := if hc : D.cell c = (A, k) then F.profile ⟨c, hc⟩ d.1 else F.base.E c d
  orderly c d := by
    dsimp only
    split_ifs with hc
    · exact (F.profile_visible ⟨c, hc⟩ d.1
        (by simpa only [CellScheme.grade, hc] using d.2.2)).symm
    · exact F.base.orderly c d

theorem row_old {c : Cell D} (hc : D.cell c ≠ (A, k)) : F.rows.E c = F.base.E c := by
  funext d
  simp only [rows, hc, ↓reduceDIte]

theorem row_new (q : Controller D k) (d : D.below (D.cell q.1)) :
    F.rows.E q.1 d = F.profile q d.1 := by simp only [rows, q.2, ↓reduceDIte]

theorem old_respects_iff {c : Cell D} (hc : D.cell c ≠ (A, k))
    {r : D.below (D.cell c) → ExtOrd} :
    RespectsSemanticsBelow F.rows (D.cell c) r ↔
      RespectsSemanticsBelow F.base (D.cell c) r := by
  constructor <;> intro hr <;> refine ⟨hr.orderly, ?_, hr.availability⟩
  · intro d
    simpa only [F.row_old (F.below_old hc d)] using hr.locality d
  · intro d
    rw [F.row_old (F.below_old hc d)]
    exact hr.locality d

theorem new_locality (q p : Controller D k) :
    TransformsTo (fun d : D.below (D.cell p.1) => D.grade d.1)
      (F.rows.E p.1) (fun d => min (F.profile q d.1) (F.profile q p.1)) := by
  have hb (d : D.below (D.cell p.1)) : D.grade d.1 ≤ k := by
    simpa only [CellScheme.grade, p.2] using d.2.2
  have ht := (TransformsTo.refl
    (grade := fun d : D.below (D.cell p.1) => D.grade d.1) (F.rows.E p.1)).cap
    hb (F.grid_visible _ (cut_mem F.bot_mem (F.boundary q) (F.boundary p)))
  have he : (fun d : D.below (D.cell p.1) =>
      min (F.rows.E p.1 d) (cut F.grid (F.boundary q) (F.boundary p))) =
      (fun d => min (F.profile q d.1) (F.profile q p.1)) := by
    funext d
    rw [F.row_new, F.profile_new]
    exact (F.profile_agreement q p d.1 (hb d)).symm
  rwa [he] at ht

theorem profile_respects (q : Controller D k) :
    RespectsSemanticsBelow F.rows (A, k) (fun d => F.profile q d.1) where
  orderly d := (F.profile_visible q d.1 d.2.2).symm
  locality c := by
    by_cases hc : D.cell c.1 = (A, k)
    · exact F.new_locality q ⟨c.1, hc⟩
    · have ht := (F.lower_lawful q c.1 c.2.2 hc).locality ⟨c.1, GradedLe.refl _⟩
      simpa only [F.row_old hc, F.profile_old q hc,
        F.profile_old q (F.below_old hc _), CellScheme.below.incl] using ht
  availability c t hs hg := by
    by_cases ht : D.cell t.1 = (A, k)
    · refine ⟨⟨q.1, by rw [q.2]; exact GradedLe.refl _⟩, q.2.trans ht.symm, ?_⟩
      rw [F.profile_diagonal]
      exact F.profile_bound q c.1 c.2.2
    · have hc : GradedLe (D.cell c.1) (D.cell t.1) := ⟨hs, hg.le⟩
      obtain ⟨w, hw, hle⟩ := (F.lower_lawful q t.1 t.2.2 ht).availability
        ⟨c.1, hc⟩ ⟨t.1, GradedLe.refl _⟩ hs hg
      refine ⟨⟨w.1, w.2.trans t.2⟩, hw, ?_⟩
      simpa only [F.profile_old q (F.below_old ht ⟨c.1, hc⟩),
        F.profile_old q (F.below_old ht w)] using hle

theorem decoded_respects (q : Controller D k) {K : ℕ} (hkK : k ≤ K)
    {ν : ExtOrd → ExtOrd} (hν : Witness (gTop K) ν)
    (hproper : ∀ c : D.below (A, k), D.scope c.1 ≠ A →
      RespectsSemanticsBelow F.base (D.cell c.1) (fun d => ν (F.lower q d.1)))
    (hshort : ∀ c : D.below (A, k), D.scope c.1 = A → ∀ d : D.below (D.cell c.1),
      SharpWitnessComposition.Short (D.grade c.1) (F.rows.E c.1 d)) :
    RespectsSemanticsBelow F.rows (A, k) (fun d => ν (F.profile q d.1)) where
  orderly d := by
    have h := hν.clause5 (F.profile q d.1) (D.grade d.1)
      (by rw [gTop_of_le (show D.grade d.1 ≤ K from d.2.2.trans hkK)]; exact le_top)
      (D.grade d.1) le_rfl
    rwa [F.profile_visible q d.1 d.2.2] at h
  locality c := by
    by_cases hc : D.scope c.1 = A
    · exact SharpWitnessComposition.map_capped_locality
        (grade := fun d : D.below (D.cell c.1) => D.grade d.1)
        (c := (⟨c.1, GradedLe.refl _⟩ : D.below (D.cell c.1)))
        (p := fun d : D.below (D.cell c.1) => F.profile q d.1) (fun d => d.2.2)
        (c.2.2.trans hkK) (hshort c hc) (F.profile_visible q c.1 c.2.2)
        ((F.profile_respects q).locality c) hν
    · have hc' : D.cell c.1 ≠ (A, k) := fun he => hc (congrArg Prod.fst he)
      have ht := (hproper c hc).locality ⟨c.1, GradedLe.refl _⟩
      simpa only [F.row_old hc', F.profile_old q hc',
        F.profile_old q (F.below_old hc' _), CellScheme.below.incl] using ht
  availability c t hs hg := by
    obtain ⟨w, hw, hle⟩ := (F.profile_respects q).availability c t hs hg
    exact ⟨w, hw, hν.mono hle⟩

theorem consistent (hbase : ∀ c : Cell D, D.cell c ≠ (A, k) →
    RespectsSemanticsBelow F.base (D.cell c) (F.base.E c)) : F.rows.IsConsistent := by
  intro c
  by_cases hc : D.cell c = (A, k)
  · have hr := GradeCutLayerRows.cast_respects D F.rows hc.symm
      (F.profile_respects ⟨c, hc⟩)
    convert hr using 1
    exact funext (F.row_new ⟨c, hc⟩)
  · rw [F.row_old hc]
    exact (F.old_respects_iff hc).mpr (hbase c hc)

end Data
end
end VaughtConjecture.Knight.ScopedSourcePrefixLayer

end

end _Consolidated_016

-- Source: VaughtConjecture.Knight.CanonicalPairLocalSections
section _Consolidated_017

/-! # Selected seed sections from actual current-domain lawfulness

The old profile need not be lawful at future higher proper owners. Their values
remain literal, but only owners through `K` are used in the current source row.
Both seed controller layers retain their existing rows and catalogues.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalPairLocalSections
open Transform Value ExtOrd SourcePrefixRows PairedSlotEncoding PairedSlotComparison
open CanonicalPairBoundary
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 2 ≤ A.card) (hp : ∀ d : Cell D, D.scope d ≠ A)
abbrev one_le := (by decide : 1 ≤ 2).trans hA
abbrev carrier := scheme sem 1 2 (by decide) (one_le hA) (by decide) hA
abbrev semantics := rows sem 1 2 (by decide) (one_le hA) (by decide) hA hp (by decide)
abbrev original := old sem 1 2 (by decide) (one_le hA) (by decide) hA
abbrev small := lower sem 1 2 (by decide) (one_le hA) (by decide) hA
abbrev smallRows := lowerRows sem 1 2 (by decide) (one_le hA) (by decide) hA hp (by decide)

variable {K : ℕ} (hK : 2 ≤ K) {p : Cell D → ExtOrd}
variable (hpr : RespectsSemanticsBelow sem (A, K) (fun d => p d.1)) (ht : ∀ d, p d ≠ ⊤)

include hK hpr in
theorem cut_lawful : RespectsSemantics (GradeCutBoundary.rows D 2 sem)
    (fun d => p (GradeCutBoundary.toCell D 2 d)) := by
  have hr := GradeCutBoundary.pullback_respects D 2 sem le_rfl
    (hpr.mono (show GradedLe (A, 2) (A, K) from ⟨Finset.Subset.refl _, hK⟩))
  exact hr.toRespects (fun d =>
    ⟨D.isPlan.subset_of_mem (D.scope_mem_plan _), GradeCutBoundary.grade_bound D 2 d⟩)

def smallSection (G : Finset ExtOrd) (C : ExtOrd) : Cell (small sem hA) → ExtOrd :=
  CanonicalMixedGradeLayers.sectionOf (GradeCutBoundary.rows D 2 sem) 1 (by decide)
    (one_le hA) (GradeCutBoundary.proper D 2 hp) 2 (GradeCutBoundary.grade_bound D 2)
    (by decide) hA (by decide) (cut_lawful sem hK hpr)
    (fun d => ht (GradeCutBoundary.toCell D 2 d)) G C

def sectionOf (G : Finset ExtOrd) (C : ExtOrd) : Cell (carrier sem hA) → ExtOrd :=
  GradeCutPairRows.glue D _ _ 1 2 (by decide) (one_le hA) (by decide) hA p
    (smallSection sem hA hp hK hpr ht G C)

theorem section_old {G : Finset ExtOrd} {C : ExtOrd} (d : Cell D) :
    sectionOf sem hA hp hK hpr ht G C (original sem hA d) = p d :=
  GradeCutPairRows.glue_old D _ _ 1 2 (by decide) (one_le hA) (by decide) hA p _ d

variable {G : Finset ExtOrd} {C : ExtOrd}

theorem small_readback (hG : ∀ z ∈ G, SelfVis 2 z) (hC : SelfVis 2 C)
    (d : Cell (GradeCutBoundary.scheme D 2)) :
    smallSection sem hA hp hK hpr ht G C
      (GradeCutPairCarrier.old (GradeCutBoundary.scheme D 2) _ _ 1 2
        (by decide) (one_le hA) (by decide) hA d) = p (GradeCutBoundary.toCell D 2 d) :=
  CanonicalMixedGradeLayers.section_boundary (GradeCutBoundary.rows D 2 sem) 1 (by decide)
    (one_le hA) (GradeCutBoundary.proper D 2 hp) 2 (GradeCutBoundary.grade_bound D 2)
    (by decide) hA (by decide) (cut_lawful sem hK hpr) _ hG hC d

theorem section_embedded (hG : ∀ z ∈ G, SelfVis 2 z) (hC : SelfVis 2 C)
    (d : Cell (small sem hA)) :
    sectionOf sem hA hp hK hpr ht G C
      (embed sem 1 2 (by decide) (one_le hA) (by decide) hA d) =
      smallSection sem hA hp hK hpr ht G C d :=
  GradeCutPairRows.glue_embed D _ _ 1 2 (by decide) (one_le hA) (by decide) hA p _
    (small_readback sem hA hp hK hpr ht hG hC) d

theorem section_lawful (hG : ∀ z ∈ G, SelfVis 2 z) (hC : SelfVis 2 C) :
    RespectsSemanticsBelow (semantics sem hA hp) (A, K)
      (fun d => sectionOf sem hA hp hK hpr ht G C d.1) := by
  apply ScopedSourcePrefixLayer.respects_below_of_lower
  intro c
  obtain ⟨x, hx⟩ := (GradeCutPairCarrier.occEquiv D _ _ 1 2 (by decide)
    (one_le hA) (by decide) hA).surjective c.1
  have hc := c.2
  rw [← hx] at hc ⊢
  change RespectsSemanticsBelow (semantics sem hA hp)
    ((carrier sem hA).cell (GradeCutPairCarrier.cell D _ _ 1 2
      (by decide) (one_le hA) (by decide) hA x))
    (fun d => sectionOf sem hA hp hK hpr ht G C d.1)
  have hlow (J : Finset ι × ℕ) (hJ : J.2 ≤ 2) :
      RespectsSemanticsBelow (semantics sem hA hp) J
        (fun d => sectionOf sem hA hp hK hpr ht G C d.1) := by
    have hr := CanonicalMixedGradeLayers.section_lawful (GradeCutBoundary.rows D 2 sem)
      1 (by decide) (one_le hA) (GradeCutBoundary.proper D 2 hp) 2
      (GradeCutBoundary.grade_bound D 2) (by decide) hA (by decide)
      (cut_lawful sem hK hpr) (fun d => ht (GradeCutBoundary.toCell D 2 d)) hG hC
    have hs := (GradeCutPairRows.lower_respects_iff D _ _ 1 2 (by decide)
      (one_le hA) (by decide) hA hp (by decide) sem (smallRows sem hA hp)
      (overlap sem 1 2 (by decide) (one_le hA) (by decide) hA hp (by decide)) J hJ _).mp
      (hr.toBelow J)
    convert hs using 1
    funext d
    let e := GradeCutPairCarrier.belowEquiv D (firstProfiles sem 1 2) (secondProfiles sem 2)
      1 2 (by decide) (one_le hA) (by decide) hA J hJ
    exact (congrArg (sectionOf sem hA hp hK hpr ht G C)
      (congrArg Subtype.val (e.apply_symm_apply d))).symm.trans
      (section_embedded sem hA hp hK hpr ht hG hC _)
  rcases x with (a | q) | q
  · have ha : GradedLe (D.cell a) (A, K) := by
      change GradedLe ((carrier sem hA).cell (GradeCutPairCarrier.cell D _ _ 1 2
        (by decide) (one_le hA) (by decide) hA (.inl (.inl a)))) (A, K) at hc
      simpa only [GradeCutPairCarrier.cell_idx, GradeCutPairCarrier.idx] using hc
    let e := GradeCutPairRows.ownerEquiv D (firstProfiles sem 1 2) (secondProfiles sem 2)
      1 2 (by decide)
      (one_le hA) (by decide) hA hp a
    have hr := (GradeCutPairRows.proper_respects_iff D _ _ 1 2 (by decide)
      (one_le hA) (by decide) hA hp (by decide) sem (smallRows sem hA hp)
      (D.cell a) (GradeCutLayerRows.proper_scope D hp a) _).mp (hpr.mono ha)
    have hs := GradeCutLayerRows.cast_respects _ _
      (GradeCutPairCarrier.cell_idx D (firstProfiles sem 1 2) (secondProfiles sem 2)
        1 2 (by decide) (one_le hA)
        (by decide) hA (.inl (.inl a))).symm hr
    change RespectsSemanticsBelow (semantics sem hA hp) _ _ at hs
    convert hs using 1
    funext d
    let d' : (carrier sem hA).below (D.cell a) := ⟨d.1, by
      simpa only [GradeCutPairCarrier.cell_idx, GradeCutPairCarrier.idx] using d.2⟩
    exact (congrArg (sectionOf sem hA hp hK hpr ht G C)
      (congrArg Subtype.val (e.apply_symm_apply d'))).symm.trans
      (section_old sem hA hp hK hpr ht (e.symm d').1)
  · exact hlow _ (by rw [GradeCutPairCarrier.cell_idx]; exact (by decide : 1 ≤ 2))
  · exact hlow _ (by rw [GradeCutPairCarrier.cell_idx]; exact le_rfl)

theorem section_bound (hC : SelfVis 2 C) (hb : ∀ d, p d ≤ C)
    (d : Cell (carrier sem hA)) : sectionOf sem hA hp hK hpr ht G C d ≤ C := by
  unfold sectionOf GradeCutPairRows.glue
  rcases (GradeCutPairCarrier.occEquiv D _ _ 1 2 (by decide)
    (one_le hA) (by decide) hA).symm d with (a | q) | q
  · exact hb a
  all_goals
    exact CanonicalMixedGradeLayers.section_bound (GradeCutBoundary.rows D 2 sem)
      1 (by decide) (one_le hA) (GradeCutBoundary.proper D 2 hp) 2
      (GradeCutBoundary.grade_bound D 2) (by decide) hA (by decide)
      (cut_lawful sem hK hpr) _ hC (fun a => hb (GradeCutBoundary.toCell D 2 a)) _

theorem section_supported {L : ℕ} (hL : 2 ≤ L) (hCG : C ∈ G)
    (d : Cell (carrier sem hA)) :
    OrbitPrefixSupport.Supported L (G : Set ExtOrd) p
      (sectionOf sem hA hp hK hpr ht G C d) := by
  have hl (a : Cell (small sem hA)) : OrbitPrefixSupport.Supported L (G : Set ExtOrd) p
      (smallSection sem hA hp hK hpr ht G C a) := by
    rcases CanonicalMixedGradeLayers.section_supported (GradeCutBoundary.rows D 2 sem)
      1 (by decide) (one_le hA) (GradeCutBoundary.proper D 2 hp) 2
      (GradeCutBoundary.grade_bound D 2) (by decide) hA (by decide) hL hCG
      (cut_lawful sem hK hpr) (fun d => ht (GradeCutBoundary.toCell D 2 d)) a with
      hb | hm | ⟨e, i, hi, he⟩
    · exact Or.inl hb
    · exact Or.inr (Or.inl hm)
    · exact Or.inr (Or.inr ⟨GradeCutBoundary.toCell D 2 e, i, hi, he⟩)
  unfold sectionOf GradeCutPairRows.glue
  rcases (GradeCutPairCarrier.occEquiv D _ _ 1 2 (by decide)
    (one_le hA) (by decide) hA).symm d with (a | q) | q
  · change OrbitPrefixSupport.Supported L (G : Set ExtOrd) p (p a)
    rcases ExtOrd.cases (p a) with hb | ht | ⟨v, hv⟩
    · exact Or.inl hb
    · exact Or.inr (Or.inr ⟨a, L, le_rfl, by rw [ht, extVisibilityReplace_top]⟩)
    · by_cases hi : finitePart v < L
      · exact Or.inr (Or.inr ⟨a, finitePart v, hi.le, by
          rw [hv, extVisibilityReplace_of_finitePart_lt hi, limitPart_add_finitePart]⟩)
      · exact Or.inr (Or.inr ⟨a, L, le_rfl, by
          rw [hv, extVisibilityReplace_of_le_finitePart (not_lt.mp hi)]⟩)
  · exact hl _
  · exact hl _

theorem section_agreement {q : Cell D → ExtOrd}
    (hqr : RespectsSemanticsBelow sem (A, K) (fun d => q d.1)) (htq : ∀ d, q d ≠ ⊤)
    {h : ExtOrd} (hG : ∀ z ∈ G, SelfVis 2 z) (hC : SelfVis 2 C)
    (hh : h ∈ G) (hhC : h ≤ C) (hag : Agree p q h) :
    Agree (sectionOf sem hA hp hK hpr ht G C) (sectionOf sem hA hp hK hqr htq G C) h := by
  have hl := CanonicalMixedGradeLayers.section_agreement (GradeCutBoundary.rows D 2 sem)
    1 (by decide) (one_le hA) (GradeCutBoundary.proper D 2 hp) 2
    (GradeCutBoundary.grade_bound D 2) (by decide) hA (by decide)
    (cut_lawful sem hK hpr) (cut_lawful sem hK hqr)
    (fun d => ht (GradeCutBoundary.toCell D 2 d))
    (fun d => htq (GradeCutBoundary.toCell D 2 d)) hG hC hh hhC
    (fun d => hag (GradeCutBoundary.toCell D 2 d))
  intro d
  unfold sectionOf GradeCutPairRows.glue
  rcases (GradeCutPairCarrier.occEquiv D _ _ 1 2 (by decide)
    (one_le hA) (by decide) hA).symm d with (a | r) | r
  · exact hag a
  · exact hl _
  · exact hl _

end
end VaughtConjecture.Knight.CanonicalPairLocalSections

end

end _Consolidated_017

-- Source: VaughtConjecture.Knight.CanonicalRecursiveSeedRows
section _Consolidated_018

/-! # Actual rows for the recursive third catalogue

This is the semantic bridge from the banked seed pair to the recursive
inventory, including retained higher proper owners. New-controller locality,
availability and consistency are constructed from current-domain sections.
No whole-boundary completion or future-owner lawfulness is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveSeedRows
open Transform Value ExtOrd SourcePrefixRows PairedSlotEncoding PairedSlotComparison
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 3 ≤ A.card) (hp : ∀ d : Cell D, D.scope d ≠ A)
abbrev two_le := (by decide : 2 ≤ 3).trans hA
abbrev predecessor := CanonicalPairLocalSections.carrier sem (two_le hA)
abbrev predecessorRows := CanonicalPairLocalSections.semantics sem (two_le hA) hp
abbrev Profile := CanonicalRecursiveInventory.Profile sem 3
abbrev carrier := SourceLayerCarrier.scheme (predecessor sem hA) (Profile sem) 3 (by decide) hA
abbrev old (d : Cell (predecessor sem hA)) :=
  SourceLayerCarrier.toCell (predecessor sem hA) (Profile sem) 3 (by decide) hA (.inl d)
abbrev controller := SourceLayerCarrier.controller (predecessor sem hA) (Profile sem)
  3 (by decide) hA
include hp in
theorem separation (d : Cell (predecessor sem hA)) :
    ¬ GradedLe (A, 3) ((predecessor sem hA).cell d) :=
  CanonicalRecursiveInventory.separated sem hp 2 (two_le hA) d
abbrev ownerEquiv := SeparatedSourceLayerCarrier.ownerEquiv (predecessor sem hA)
  (Profile sem) 3 (by decide) hA (separation sem hA hp)
abbrev controllerEquiv := SeparatedSourceLayerCarrier.controllerEquiv (predecessor sem hA)
  (Profile sem) 3 (by decide) hA (separation sem hA hp)
abbrev member := (controllerEquiv sem hA hp).symm
theorem member_controller (q : Profile sem) :
    member sem hA hp (controller sem hA q) = q :=
  (controllerEquiv sem hA hp).symm_apply_apply q
abbrev grid := sourceGrid 3 (Fintype.card (Cell D))
abbrev ceiling := CanonicalFieldLayer.ceiling 3 (Cell D)

theorem carrier_eq_recursive : carrier sem hA = CanonicalRecursiveInventory.scheme sem 3 hA := rfl

theorem old_eq_recursive (d : Cell (predecessor sem hA)) :
    old sem hA d = CanonicalRecursiveInventory.step sem 2 hA d := rfl

theorem profile_lawful (q : Profile sem) :
    RespectsSemanticsBelow sem (A, 3) (fun d => q.val d.1) := by
  have hr := (GradeCutBoundary.respects_iff D 3 sem (A, 3) le_rfl _).mp
    (q.property.1.toBelow (A, 3))
  convert hr using 1
  funext d
  exact (congrArg q.val (congrArg Subtype.val
    ((GradeCutBoundary.belowEquiv D 3 (A, 3) le_rfl).apply_symm_apply d))).symm

theorem profile_proper (q : Profile sem) (d : Cell D) : q.val d ≠ ⊤ := q.property.2.2 d

abbrev selected (q : Profile sem) := CanonicalPairLocalSections.sectionOf sem (two_le hA) hp
  (by decide : 2 ≤ 3) (profile_lawful sem q) (profile_proper sem q)
  (grid (D := D)) (ceiling (D := D))

theorem selected_lawful (q : Profile sem) :
    RespectsSemanticsBelow (predecessorRows sem hA hp) (A, 3)
      (fun d => selected sem hA hp q d.1) :=
  CanonicalPairLocalSections.section_lawful sem (two_le hA) hp (by decide)
    (profile_lawful sem q) (profile_proper sem q)
    (fun _ hz => selfVis_mono (sourceGrid_visible hz) (by decide : 2 ≤ 3))
    (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) (by decide : 2 ≤ 3))

theorem selected_bound (q : Profile sem) (d : Cell (predecessor sem hA)) :
    selected sem hA hp q d ≤ ceiling (D := D) :=
  CanonicalPairLocalSections.section_bound sem (two_le hA) hp (by decide)
    (profile_lawful sem q) (profile_proper sem q)
    (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) (by decide : 2 ≤ 3))
    (CanonicalFieldLayer.profile_bound (GradeCutBoundary.rows D 3 sem) 3
      (Cell D) (GradeCutBoundary.toCell D 3) q) d

theorem selected_agreement (p q : Profile sem) {h : ExtOrd}
    (hh : h ∈ grid (D := D)) (hag : Agree p.val q.val h) :
    Agree (selected sem hA hp p) (selected sem hA hp q) h :=
  CanonicalPairLocalSections.section_agreement sem (two_le hA) hp (by decide)
    (profile_lawful sem p) (profile_proper sem p) (profile_lawful sem q) (profile_proper sem q)
    (fun _ hz => selfVis_mono (sourceGrid_visible hz) (by decide : 2 ≤ 3))
    (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) (by decide : 2 ≤ 3))
    hh (CanonicalFieldLayer.grid_bound 3 (Cell D) hh) hag

theorem selected_supported (q : Profile sem) (d : Cell (predecessor sem hA)) :
    OrbitPrefixSupport.Supported 3 (grid (D := D) : Set ExtOrd) q.val
      (selected sem hA hp q d) :=
  CanonicalPairLocalSections.section_supported sem (two_le hA) hp (by decide)
    (profile_lawful sem q) (profile_proper sem q) (by decide)
    (sourceGrid_endpoint le_rfl) d

def lower (q : Profile sem) (d : Cell (carrier sem hA)) : ExtOrd :=
  match SourceLayerCarrier.toOcc (predecessor sem hA) (Profile sem) 3 (by decide) hA d with
  | .inl x => selected sem hA hp q x
  | .inr _ => ⊥

theorem lower_old (q : Profile sem) (d : Cell (predecessor sem hA)) :
    lower sem hA hp q (old sem hA d) = selected sem hA hp q d := by
  change lower sem hA hp q
    (SourceLayerCarrier.toCell (predecessor sem hA) (Profile sem) 3 (by decide) hA (.inl d)) = _
  simp only [lower, SourceLayerCarrier.toOcc_toCell]

def data : ScopedSourcePrefixLayer.Data (carrier sem hA) 3 (Cell D) where
  base := SeparatedSourceLayerCarrier.base (predecessor sem hA) (Profile sem) 3
    (by decide) hA (separation sem hA hp) (predecessorRows sem hA hp)
  separated c hc := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem hA)
      (Profile sem) 3 (by decide) hA c hc
    rw [SourceLayerCarrier.cell_toCell]
    exact separation sem hA hp x
  grid := grid (D := D)
  bot_mem := sourceGrid_bot _ _
  ceiling := ceiling (D := D)
  ceiling_mem := sourceGrid_endpoint le_rfl
  grid_bound _ hh := CanonicalFieldLayer.grid_bound 3 (Cell D) hh
  grid_visible _ hh := sourceGrid_visible hh
  boundary c := (member sem hA hp c).val
  lower c := lower sem hA hp (member sem hA hp c)
  lower_bound c d _ hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem hA)
      (Profile sem) 3 (by decide) hA d hd
    rw [lower_old]
    exact selected_bound sem hA hp _ x
  lower_lawful c d hg hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem hA)
      (Profile sem) 3 (by decide) hA d hd
    apply (SeparatedSourceLayerCarrier.base_respects_iff (predecessor sem hA)
      (Profile sem) 3 (by decide) hA (separation sem hA hp) (predecessorRows sem hA hp) x _).mpr
    change RespectsSemanticsBelow (predecessorRows sem hA hp) _
      (fun d => lower sem hA hp _ (old sem hA d.1))
    have hx : GradedLe ((predecessor sem hA).cell x) (A, 3) :=
      ⟨(predecessor sem hA).isPlan.subset_of_mem ((predecessor sem hA).scope_mem_plan x), by
        simpa only [CellScheme.grade, SourceLayerCarrier.cell_toCell, SourceLayerCarrier.index]
          using hg⟩
    simpa only [lower_old, CellScheme.below.mono] using
      (selected_lawful sem hA hp _).mono hx
  grid_agreement p q h hh hag d _ hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem hA)
      (Profile sem) 3 (by decide) hA d hd
    simpa only [lower_old] using selected_agreement sem hA hp _ _ hh hag x

abbrev rows := (data sem hA hp).rows
abbrev source (q : Profile sem) := (data sem hA hp).profile (controller sem hA q)
abbrev boundary (d : Cell D) := old sem hA (CanonicalPairLocalSections.original sem (two_le hA) d)

theorem source_old (q : Profile sem) (d : Cell (predecessor sem hA)) :
    source sem hA hp q (old sem hA d) = selected sem hA hp q d := by
  rw [source, ScopedSourcePrefixLayer.Data.profile_old _ _
    (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ (separation sem hA hp) d)]
  change lower sem hA hp (member sem hA hp (controller sem hA q)) _ = _
  rw [member_controller, lower_old]

theorem source_boundary (q : Profile sem) (d : Cell D) :
    source sem hA hp q (boundary sem hA d) = q.val d := by
  rw [source_old]
  exact CanonicalPairLocalSections.section_old sem (two_le hA) hp (by decide)
    (profile_lawful sem q) (profile_proper sem q) d

theorem source_supported (q : Profile sem) (d : Cell (carrier sem hA)) :
    OrbitPrefixSupport.Supported 3 (grid (D := D) : Set ExtOrd) q.val
      (source sem hA hp q d) := by
  by_cases hd : (carrier sem hA).cell d = (A, 3)
  · exact Or.inr (Or.inl (by
      change (data sem hA hp).profile _ d ∈ _
      rw [show d = (⟨d, hd⟩ : SourcePrefixLayer.Controller _ 3).1 from rfl,
        ScopedSourcePrefixLayer.Data.profile_new]
      exact cut_mem (sourceGrid_bot _ _) _ _))
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem hA)
      (Profile sem) 3 (by decide) hA d hd
    rw [source_old]
    exact selected_supported sem hA hp q x

theorem source_short (q : Profile sem) (d : Cell (carrier sem hA)) :
    SharpWitnessComposition.Short 3 (source sem hA hp q d) :=
  PairedCoupledSections.supported_short
    (fun _ hh => CanonicalFieldLayer.grid_short 3 (Cell D) hh)
    (CanonicalFieldLayer.profile_short (GradeCutBoundary.rows D 3 sem) 3
      (Cell D) (GradeCutBoundary.toCell D 3) q) (source_supported sem hA hp q d)

theorem source_agreement_all (p q : Profile sem) {h : ExtOrd}
    (hh : h ∈ grid (D := D)) (hag : Agree p.val q.val h) :
    Agree (source sem hA hp p) (source sem hA hp q) h := by
  intro d
  by_cases hd : (carrier sem hA).cell d = (A, 3)
  · have hb : GradedLe ((carrier sem hA).cell d) (A, 3) := by
      rw [hd]; exact GradedLe.refl _
    exact (data sem hA hp).profile_prefix hh
      (by simpa only [data, member_controller] using hag) ⟨d, hb⟩
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem hA)
      (Profile sem) 3 (by decide) hA d hd
    simpa only [source_old] using selected_agreement sem hA hp p q hh hag x

theorem inherited_row (c : Cell (predecessor sem hA))
    (d : (predecessor sem hA).below ((predecessor sem hA).cell c)) :
    (rows sem hA hp).E (old sem hA c) (ownerEquiv sem hA hp c d) =
      (predecessorRows sem hA hp).E c d := by
  rw [ScopedSourcePrefixLayer.Data.row_old _
    (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ (separation sem hA hp) c)]
  exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ c d

theorem source_lawful (q : Profile sem) :
    RespectsSemanticsBelow (rows sem hA hp) (A, 3) (fun d => source sem hA hp q d.1) :=
  (data sem hA hp).profile_respects _

theorem source_agreement (p q : Profile sem) {h : ExtOrd}
    (hh : h ∈ grid (D := D)) (hag : Agree p.val q.val h) :
    Agree (fun d : (carrier sem hA).below (A, 3) => source sem hA hp p d.1)
      (fun d : (carrier sem hA).below (A, 3) => source sem hA hp q d.1) h := by
  apply (data sem hA hp).profile_prefix hh
  change Agree (member sem hA hp (controller sem hA p)).val
    (member sem hA hp (controller sem hA q)).val h
  simpa only [member_controller] using hag

theorem consistent (hs : sem.IsConsistent) : (rows sem hA hp).IsConsistent := by
  apply ScopedSourcePrefixLayer.Data.consistent
  intro c hc
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem hA)
    (Profile sem) 3 (by decide) hA c hc
  apply (SeparatedSourceLayerCarrier.base_respects_iff (predecessor sem hA)
    (Profile sem) 3 (by decide) hA (separation sem hA hp) (predecessorRows sem hA hp) x _).mpr
  have he : (data sem hA hp).base.E (old sem hA x) ∘ ownerEquiv sem hA hp x =
      (predecessorRows sem hA hp).E x := by
    funext d
    exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ x d
  rw [he]
  exact CanonicalPairBoundary.consistent sem 1 2 (by decide)
    (CanonicalPairLocalSections.one_le (two_le hA)) (by decide) (two_le hA) hp (by decide) hs x

end
end VaughtConjecture.Knight.CanonicalRecursiveSeedRows

end

end _Consolidated_018

-- Source: VaughtConjecture.Knight.CanonicalRecursiveSeedSections
section _Consolidated_019

/-! # Decoded selected sections on the actual recursive seed

Retained proper owners may exceed grade three. Input lawfulness is required
only through the current outer grade; all original fields remain literal.
The decoded operator includes every seed controller at fixed outer parameters.
This is selected-section supply, not arbitrary-ambient lifting.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveSeedSections
open Transform Value ExtOrd SourcePrefixRows PairedSlotEncoding PairedSlotComparison
open CanonicalRecursiveSeedRows SharpWitnessComposition
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 3 ≤ A.card) (hp : ∀ d : Cell D, D.scope d ≠ A)

abbrev equiv (J : Finset ι × ℕ) (hJ : ¬ GradedLe (A, 3) J) :=
  HighLayerBountiful.equiv (predecessor sem hA) (Profile sem) 3 (by decide) hA J hJ

theorem respects_iff (J : Finset ι × ℕ) (hJ : ¬ GradedLe (A, 3) J)
    (p : (predecessor sem hA).below J → ExtOrd) :
    RespectsSemanticsBelow (predecessorRows sem hA hp) J p ↔
      RespectsSemanticsBelow (rows sem hA hp) J (p ∘ (equiv sem hA J hJ).symm) := by
  apply respects_iff_of_equiv (equiv sem hA J hJ)
    (fun d => (congrArg Prod.snd (HighLayerBountiful.equiv_cell
      (predecessor sem hA) (Profile sem) 3 (by decide) hA J hJ d)).symm)
    (fun d e => ?_) (fun b d _ => (inherited_row sem hA hp b.1 d).symm) p
  simp only [CellScheme.scope, equiv, HighLayerBountiful.equiv_cell]

def properEquiv (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) :
    D.below J ≃ (carrier sem hA).below J :=
  (GradeCutPairCarrier.properEquiv D
    (CanonicalPairBoundary.firstProfiles sem 1 2) (CanonicalPairBoundary.secondProfiles sem 2)
    1 2 (by decide) (CanonicalPairLocalSections.one_le (two_le hA)) (by decide)
    (two_le hA) J hJ).trans (equiv sem hA J (fun h => hJ h.1))

theorem proper_respects_iff (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1)
    (p : D.below J → ExtOrd) :
    RespectsSemanticsBelow sem J p ↔ RespectsSemanticsBelow (rows sem hA hp) J
      (p ∘ (properEquiv sem hA J hJ).symm) :=
  (GradeCutPairRows.proper_respects_iff D _ _ 1 2 (by decide)
    (CanonicalPairLocalSections.one_le (two_le hA)) (by decide) (two_le hA) hp (by decide)
    sem (CanonicalPairLocalSections.smallRows sem (two_le hA) hp) J hJ p).trans
    (respects_iff sem hA hp J (fun h => hJ h.1) _)

theorem proper_lawful {J : Finset ι × ℕ} (hJ : ¬ A ⊆ J.1) {p : Cell D → ExtOrd}
    (hpr : RespectsSemanticsBelow sem J (fun d => p d.1))
    {r : Cell (carrier sem hA) → ExtOrd} (hread : ∀ d, r (boundary sem hA d) = p d) :
    RespectsSemanticsBelow (rows sem hA hp) J (fun d => r d.1) := by
  let e := properEquiv sem hA J hJ
  have he : (fun d : (carrier sem hA).below J => r d.1) =
      (fun d : D.below J => p d.1) ∘ e.symm := by
    funext d
    obtain ⟨a, rfl⟩ := e.surjective d
    simp only [Function.comp_apply, Equiv.symm_apply_apply]
    exact hread a.1
  rw [he]
  exact (proper_respects_iff sem hA hp J hJ _).mp hpr

theorem full_source_short (c : Cell (carrier sem hA)) (hc : (carrier sem hA).scope c = A)
    (d : (carrier sem hA).below ((carrier sem hA).cell c)) :
    Short ((carrier sem hA).grade c) ((rows sem hA hp).E c d) := by
  by_cases he : (carrier sem hA).cell c = (A, 3)
  · have q := (controllerEquiv sem hA hp).surjective ⟨c, he⟩
    obtain ⟨q, hq⟩ := q
    have hv : (controller sem hA q).1 = c := congrArg Subtype.val hq
    have hr := (data sem hA hp).row_new (controller sem hA q)
    subst c
    rw [hr]
    rw [show (carrier sem hA).grade (controller sem hA q).1 = 3 from
      congrArg Prod.snd (controller sem hA q).2]
    change Short 3 (source sem hA hp q d.1)
    exact source_short sem hA hp q d.1
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem hA)
      (Profile sem) 3 (by decide) hA c he
    obtain ⟨e, rfl⟩ := (ownerEquiv sem hA hp x).surjective d
    rw [inherited_row]
    have hi := SourceLayerCarrier.cell_toCell (predecessor sem hA) (Profile sem)
      3 (by decide) hA (.inl x)
    change Short ((carrier sem hA).grade (old sem hA x)) _
    rw [show (carrier sem hA).grade (old sem hA x) = (predecessor sem hA).grade x
      from congrArg Prod.snd hi]
    exact CanonicalProperOwnerSections.lower_full_short sem 3 (by decide) hA hp x
      ((congrArg Prod.fst hi).symm.trans hc) e

variable {K : ℕ} (hK : 3 ≤ K) {p : Cell D → ExtOrd}
variable (hpr : RespectsSemanticsBelow sem (A, K) (fun d => p d.1)) (ht : ∀ d, p d ≠ ⊤)

abbrev normalized : Profile sem := CanonicalRecursiveInventory.encode sem 0
  (hpr.mono (show GradedLe (A, 3) (A, K) from ⟨Finset.Subset.refl _, hK⟩)) ht

def sectionOf (G : Finset ExtOrd) (C : ExtOrd) (d : Cell (carrier sem hA)) : ExtOrd :=
  PairedSlotDecoder.decode 3 (values p) G C (source sem hA hp (normalized sem hK hpr ht) d)

variable {G : Finset ExtOrd} {C : ExtOrd}

theorem section_boundary (hG : ∀ z ∈ G, SelfVis 3 z) (hC : SelfVis 3 C) (d : Cell D) :
    sectionOf sem hA hp hK hpr ht G C (boundary sem hA d) = p d := by
  rw [sectionOf, source_boundary]
  exact PairedSlotDecoder.decode_normalize hG hC ht d

theorem section_lawful (hG : ∀ z ∈ G, SelfVis 3 z) (hC : SelfVis 3 C) :
    RespectsSemanticsBelow (rows sem hA hp) (A, K)
      (fun d => sectionOf sem hA hp hK hpr ht G C d.1) := by
  have hproper (c : Cell (carrier sem hA)) (hc : (carrier sem hA).scope c ≠ A)
      (hg : (carrier sem hA).grade c ≤ K) :
      RespectsSemanticsBelow (rows sem hA hp) ((carrier sem hA).cell c)
        (fun d => sectionOf sem hA hp hK hpr ht G C d.1) := by
    exact proper_lawful sem hA hp
      (fun ha => hc (Finset.Subset.antisymm
        ((carrier sem hA).isPlan.subset_of_mem ((carrier sem hA).scope_mem_plan c)) ha))
      (hpr.mono ⟨(carrier sem hA).isPlan.subset_of_mem ((carrier sem hA).scope_mem_plan c), hg⟩)
      (section_boundary sem hA hp hK hpr ht hG hC)
  have hl : RespectsSemanticsBelow (rows sem hA hp) (A, 3)
      (fun d => sectionOf sem hA hp hK hpr ht G C d.1) := by
    apply (data sem hA hp).decoded_respects (controller sem hA (normalized sem hK hpr ht))
      le_rfl (PairedSlotDecoder.decode_witness hG hC) _
      (fun c hc => full_source_short sem hA hp c.1 hc)
    intro c hc
    have he : (carrier sem hA).cell c.1 ≠ (A, 3) := fun he => hc (congrArg Prod.fst he)
    have hr := ((data sem hA hp).old_respects_iff he).mp (hproper c.1 hc (c.2.2.trans hK))
    change RespectsSemanticsBelow (data sem hA hp).base _
      (fun d => PairedSlotDecoder.decode 3 (values p) G C
        ((data sem hA hp).profile _ d.1)) at hr
    simpa only [ScopedSourcePrefixLayer.Data.profile_old _ _
      ((data sem hA hp).below_old he _)] using hr
  apply ScopedSourcePrefixLayer.respects_below_of_lower
  intro c
  by_cases hc : (carrier sem hA).scope c.1 = A
  · have hg := RecursiveSourceCarrier.full_grade D (CanonicalRecursiveInventory.Profile sem)
      hp 3 hA c.1 hc
    exact hl.mono ⟨(carrier sem hA).isPlan.subset_of_mem
      ((carrier sem hA).scope_mem_plan c.1), hg⟩
  · exact hproper c.1 hc c.2.2

theorem section_bound (hC : SelfVis 3 C) (hb : ∀ d, p d ≤ C)
    (d : Cell (carrier sem hA)) : sectionOf sem hA hp hK hpr ht G C d ≤ C := by
  apply PairedSlotDecoder.decode_le hC
  intro a ha
  obtain ⟨d, hd⟩ := mem_values.mp ha
  simpa only [hd] using hb d

theorem section_supported {L : ℕ} (hL : 3 ≤ L) (hCG : C ∈ G)
    (d : Cell (carrier sem hA)) :
    OrbitPrefixSupport.Supported L (G : Set ExtOrd) p
      (sectionOf sem hA hp hK hpr ht G C d) := PairedSlotDecoder.decode_supported hL hCG _

theorem section_agreement {q : Cell D → ExtOrd}
    (hqr : RespectsSemanticsBelow sem (A, K) (fun d => q d.1)) (htq : ∀ d, q d ≠ ⊤)
    {h : ExtOrd} (hG : ∀ z ∈ G, SelfVis 3 z) (hC : SelfVis 3 C)
    (hh : h ∈ G) (hhC : h ≤ C) (hag : Agree p q h) :
    Agree (sectionOf sem hA hp hK hpr ht G C) (sectionOf sem hA hp hK hqr htq G C) h := by
  obtain ⟨heG, _, heAgree, hpReach, hqReach, hcompare⟩ :=
    largestCommonCut_spec hG hC hC hh hhC hhC ht htq hag
  have hs := source_agreement_all sem hA hp
    (normalized sem hK hpr ht) (normalized sem hK hqr htq) heG heAgree
  exact hs.decode (PairedSlotDecoder.decode_witness hG hC).mono
    (PairedSlotDecoder.decode_witness hG hC).mono hpReach hqReach (fun d _ => hcompare _)

theorem upper_profile_lawful (j : ℕ) (q : CanonicalRecursiveInventory.UpperProfile sem j) :
    RespectsSemanticsBelow sem (A, j) (fun d => q.val d.1) := by
  have hr := (GradeCutBoundary.respects_iff D j sem (A, j) le_rfl _).mp
    (q.property.1.toBelow (A, j))
  convert hr using 1
  funext d
  exact (congrArg q.val (congrArg Subtype.val
    ((GradeCutBoundary.belowEquiv D j (A, j) le_rfl).apply_symm_apply d))).symm

/-- Catalogue identification where the older whole-boundary interface applies.
It preserves the complete vector, not just its current visible readings.
This is not an identification of independently ordered controller carriers. -/
def upperProfileEquiv (j : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ j) :
    CanonicalRecursiveInventory.UpperProfile sem j ≃
      CanonicalFieldLayer.Profile sem j (Cell D) id where
  toFun q := ⟨q.val, (upper_profile_lawful sem j q).toRespects
    (fun d => ⟨D.isPlan.subset_of_mem (D.scope_mem_plan d), hg d⟩), q.property.2⟩
  invFun q := ⟨q.val, GradeCutBoundary.restrict_respects D j sem q.property.1, q.property.2⟩
  left_inv _ := Subtype.ext rfl
  right_inv _ := Subtype.ext rfl

theorem upperProfileEquiv_val (j : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ j)
    (q : CanonicalRecursiveInventory.UpperProfile sem j) :
    (upperProfileEquiv sem j hg q).val = q.val := rfl

/-- Construct the successor's selected lower section on the actual recursive
seed. Properness comes from the catalogue, not an extra request hypothesis. -/
def nextSection (j : ℕ) (hj : 3 ≤ j) (q : CanonicalRecursiveInventory.UpperProfile sem j) :
    Cell (carrier sem hA) → ExtOrd :=
  sectionOf sem hA hp hj (upper_profile_lawful sem j q) q.property.2.2
    (sourceGrid j (Fintype.card (Cell D))) (CanonicalFieldLayer.ceiling j (Cell D))

theorem next_lawful (j : ℕ) (hj : 3 ≤ j) (q : CanonicalRecursiveInventory.UpperProfile sem j) :
    RespectsSemanticsBelow (rows sem hA hp) (A, j) (fun d => nextSection sem hA hp j hj q d.1) :=
  section_lawful sem hA hp hj (upper_profile_lawful sem j q) q.property.2.2
    (fun _ hz => selfVis_mono (sourceGrid_visible hz) hj)
    (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) hj)

theorem next_boundary (j : ℕ) (hj : 3 ≤ j) (q : CanonicalRecursiveInventory.UpperProfile sem j)
    (d : Cell D) : nextSection sem hA hp j hj q (boundary sem hA d) = q.val d :=
  section_boundary sem hA hp hj (upper_profile_lawful sem j q) q.property.2.2
    (fun _ hz => selfVis_mono (sourceGrid_visible hz) hj)
    (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) hj) d

theorem next_bound (j : ℕ) (hj : 3 ≤ j) (q : CanonicalRecursiveInventory.UpperProfile sem j)
    (d : Cell (carrier sem hA)) :
    nextSection sem hA hp j hj q d ≤ CanonicalFieldLayer.ceiling j (Cell D) :=
  section_bound sem hA hp hj (upper_profile_lawful sem j q) q.property.2.2
    (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) hj)
    (CanonicalFieldLayer.profile_bound (GradeCutBoundary.rows D j sem) j
      (Cell D) (GradeCutBoundary.toCell D j) q) d

theorem next_supported (j : ℕ) (hj : 3 ≤ j) (q : CanonicalRecursiveInventory.UpperProfile sem j)
    (d : Cell (carrier sem hA)) :
    OrbitPrefixSupport.Supported j (sourceGrid j (Fintype.card (Cell D)) : Set ExtOrd) q.val
      (nextSection sem hA hp j hj q d) :=
  section_supported sem hA hp hj (upper_profile_lawful sem j q) q.property.2.2 hj
    (sourceGrid_endpoint le_rfl) d

theorem next_agreement (j : ℕ) (hj : 3 ≤ j)
    (p q : CanonicalRecursiveInventory.UpperProfile sem j) {h : ExtOrd}
    (hh : h ∈ sourceGrid j (Fintype.card (Cell D))) (hag : Agree p.val q.val h) :
    Agree (nextSection sem hA hp j hj p) (nextSection sem hA hp j hj q) h :=
  section_agreement sem hA hp hj (upper_profile_lawful sem j p) p.property.2.2
    (upper_profile_lawful sem j q) q.property.2.2
    (fun _ hz => selfVis_mono (sourceGrid_visible hz) hj)
    (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) hj)
    hh (CanonicalFieldLayer.grid_bound j (Cell D) hh) hag

end
end VaughtConjecture.Knight.CanonicalRecursiveSeedSections

end

end _Consolidated_019

-- Source: VaughtConjecture.Knight.CanonicalRecursiveContract
section _Consolidated_020

/-! # The recursive selected-section contract

The original proper boundary is fixed. Stage `n` here means the actual
recursive carrier through grade `n + 3`. The contract is a semantic induction
invariant, not a hypothesis of future completion or bountifulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveContract
open Transform Value ExtOrd SourcePrefixRows PairedSlotEncoding PairedSlotComparison
open SharpWitnessComposition
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

abbrev carrier (sem : Semantics D) (n : ℕ) (hA : n + 3 ≤ A.card) :=
  CanonicalRecursiveInventory.scheme sem (n + 3) hA
abbrev boundary (sem : Semantics D) (n : ℕ) (hA : n + 3 ≤ A.card) :=
  CanonicalRecursiveInventory.boundary sem (n + 3) hA

structure State (sem : Semantics D) (n : ℕ) (hA : n + 3 ≤ A.card) where
  rows : Semantics (carrier sem n hA)
  consistent : sem.IsConsistent → rows.IsConsistent
  proper_lawful : ∀ {J : Finset ι × ℕ}, ¬ A ⊆ J.1 →
    ∀ {p : Cell D → ExtOrd}, RespectsSemanticsBelow sem J (fun d => p d.1) →
    ∀ {r : Cell (carrier sem n hA) → ExtOrd},
      (∀ d, r (boundary sem n hA d) = p d) →
      RespectsSemanticsBelow rows J (fun d => r d.1)
  full_short : ∀ c : Cell (carrier sem n hA), (carrier sem n hA).scope c = A →
    ∀ d : (carrier sem n hA).below ((carrier sem n hA).cell c),
      Short ((carrier sem n hA).grade c) (rows.E c d)
  sectionOf : ∀ {K : ℕ}, n + 3 ≤ K → ∀ {p : Cell D → ExtOrd},
    RespectsSemanticsBelow sem (A, K) (fun d => p d.1) → (∀ d, p d ≠ ⊤) →
    Finset ExtOrd → ExtOrd → Cell (carrier sem n hA) → ExtOrd
  section_boundary : ∀ {K} (hK : n + 3 ≤ K) {p : Cell D → ExtOrd} (hpr) (ht)
    {G : Finset ExtOrd} {C : ExtOrd},
    (∀ z ∈ G, SelfVis (n + 3) z) → SelfVis (n + 3) C → ∀ d,
      sectionOf hK (p := p) hpr ht G C (boundary sem n hA d) = p d
  section_lawful : ∀ {K} (hK : n + 3 ≤ K) {p : Cell D → ExtOrd} (hpr) (ht)
    {G : Finset ExtOrd} {C : ExtOrd},
    (∀ z ∈ G, SelfVis (n + 3) z) → SelfVis (n + 3) C →
      RespectsSemanticsBelow rows (A, K) (fun d => sectionOf hK (p := p) hpr ht G C d.1)
  section_bound : ∀ {K} (hK : n + 3 ≤ K) {p : Cell D → ExtOrd} (hpr) (ht)
    {G : Finset ExtOrd} {C : ExtOrd},
    SelfVis (n + 3) C → (∀ d, p d ≤ C) → ∀ d, sectionOf hK (p := p) hpr ht G C d ≤ C
  section_supported : ∀ {K} (hK : n + 3 ≤ K) {p : Cell D → ExtOrd} (hpr) (ht)
    {G : Finset ExtOrd} {C : ExtOrd} {L : ℕ},
    n + 3 ≤ L → C ∈ G → ∀ d,
      OrbitPrefixSupport.Supported L (G : Set ExtOrd) p (sectionOf hK (p := p) hpr ht G C d)
  section_agreement : ∀ {K} (hK : n + 3 ≤ K) {p q : Cell D → ExtOrd}
    (hpr) (htp) (hqr) (htq) {G : Finset ExtOrd} {C h : ExtOrd},
    (∀ z ∈ G, SelfVis (n + 3) z) → SelfVis (n + 3) C → h ∈ G → h ≤ C →
    Agree p q h → Agree (sectionOf hK (p := p) hpr htp G C)
      (sectionOf hK (p := q) hqr htq G C) h

/-- The initial state is the already constructed recursive third layer. -/
def seed (sem : Semantics D) (hA : 3 ≤ A.card) (hp : ∀ d : Cell D, D.scope d ≠ A) :
    State sem 0 hA where
  rows := CanonicalRecursiveSeedRows.rows sem hA hp
  consistent := CanonicalRecursiveSeedRows.consistent sem hA hp
  proper_lawful := CanonicalRecursiveSeedSections.proper_lawful sem hA hp
  full_short := CanonicalRecursiveSeedSections.full_source_short sem hA hp
  sectionOf := CanonicalRecursiveSeedSections.sectionOf sem hA hp
  section_boundary := CanonicalRecursiveSeedSections.section_boundary sem hA hp
  section_lawful := CanonicalRecursiveSeedSections.section_lawful sem hA hp
  section_bound := CanonicalRecursiveSeedSections.section_bound sem hA hp
  section_supported := CanonicalRecursiveSeedSections.section_supported sem hA hp
  section_agreement := fun {_} hK {_ _} hpr htp hqr htq =>
    CanonicalRecursiveSeedSections.section_agreement sem hA hp hK hpr htp hqr htq

end
end VaughtConjecture.Knight.CanonicalRecursiveContract

end

end _Consolidated_020

-- Source: VaughtConjecture.Knight.CanonicalRecursiveSuccessorRows
section _Consolidated_021

/-! # Rows of the recursive semantic successor

The predecessor is the actual recursively enlarged lower carrier. Its proved
selected-section operator constructs all new source rows. No future locality
or serving-controller hypothesis is introduced.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveSuccessorRows
open Transform Value ExtOrd SourcePrefixRows PairedSlotEncoding PairedSlotComparison
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (n : ℕ) (hA : n + 4 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
abbrev predecessor := CanonicalRecursiveContract.carrier sem n (Nat.le_of_succ_le hA)
variable (P : CanonicalRecursiveContract.State sem n (Nat.le_of_succ_le hA))
abbrev Profile := CanonicalRecursiveInventory.Profile sem (n + 4)
abbrev carrier := SourceLayerCarrier.scheme (predecessor sem n hA) (Profile sem n)
  (n + 4) (Nat.succ_pos (n + 3)) hA
abbrev old (d : Cell (predecessor sem n hA)) :=
  SourceLayerCarrier.toCell (predecessor sem n hA) (Profile sem n)
    (n + 4) (Nat.succ_pos (n + 3)) hA (.inl d)
abbrev controller := SourceLayerCarrier.controller (predecessor sem n hA) (Profile sem n)
  (n + 4) (Nat.succ_pos (n + 3)) hA
include hp in
theorem separation (d : Cell (predecessor sem n hA)) :
    ¬ GradedLe (A, (n + 4)) ((predecessor sem n hA).cell d) :=
  CanonicalRecursiveInventory.separated sem hp (n + 3) (Nat.le_of_succ_le hA) d
abbrev ownerEquiv := SeparatedSourceLayerCarrier.ownerEquiv (predecessor sem n hA)
  (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA (separation sem n hA hp)
abbrev controllerEquiv := SeparatedSourceLayerCarrier.controllerEquiv (predecessor sem n hA)
  (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA (separation sem n hA hp)
abbrev member := (controllerEquiv sem n hA hp).symm
theorem member_controller (q : Profile sem n) :
    member sem n hA hp (controller sem n hA q) = q :=
  (controllerEquiv sem n hA hp).symm_apply_apply q
abbrev grid := sourceGrid (n + 4) (Fintype.card (Cell D))
abbrev ceiling := CanonicalFieldLayer.ceiling (n + 4) (Cell D)

theorem carrier_eq_recursive :
    carrier sem n hA = CanonicalRecursiveInventory.scheme sem (n + 4) hA := rfl

theorem old_eq_recursive (d : Cell (predecessor sem n hA)) :
    old sem n hA d = CanonicalRecursiveInventory.step sem (n + 3) hA d := rfl

theorem profile_lawful (q : Profile sem n) :
    RespectsSemanticsBelow sem (A, (n + 4)) (fun d => q.val d.1) := by
  have hr := (GradeCutBoundary.respects_iff D (n + 4) sem (A, (n + 4)) le_rfl _).mp
    (q.property.1.toBelow (A, (n + 4)))
  convert hr using 1
  funext d
  exact (congrArg q.val (congrArg Subtype.val
    ((GradeCutBoundary.belowEquiv D (n + 4) (A, (n + 4)) le_rfl).apply_symm_apply d))).symm

theorem profile_proper (q : Profile sem n) (d : Cell D) : q.val d ≠ ⊤ := q.property.2.2 d

abbrev selected (q : Profile sem n) := P.sectionOf (by omega : n + 3 ≤ n + 4)
  (profile_lawful sem n q) (profile_proper sem n q)
  (grid (D := D) n) (ceiling (D := D) n)

theorem selected_lawful (q : Profile sem n) :
    RespectsSemanticsBelow P.rows (A, n + 4)
      (fun d => selected sem n hA P q d.1) :=
  P.section_lawful (by omega) (profile_lawful sem n q) (profile_proper sem n q)
    (fun _ hz => selfVis_mono (sourceGrid_visible hz) (by omega : n + 3 ≤ n + 4))
    (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) (by omega : n + 3 ≤ n + 4))

theorem selected_bound (q : Profile sem n) (d : Cell (predecessor sem n hA)) :
    selected sem n hA P q d ≤ ceiling (D := D) n :=
  P.section_bound (by omega) (profile_lawful sem n q) (profile_proper sem n q)
    (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) (by omega : n + 3 ≤ n + 4))
    (CanonicalFieldLayer.profile_bound (GradeCutBoundary.rows D (n + 4) sem) (n + 4)
      (Cell D) (GradeCutBoundary.toCell D (n + 4)) q) d

theorem selected_agreement (p q : Profile sem n) {h : ExtOrd}
    (hh : h ∈ grid (D := D) n) (hag : Agree p.val q.val h) :
    Agree (selected sem n hA P p) (selected sem n hA P q) h :=
  P.section_agreement (by omega) (profile_lawful sem n p) (profile_proper sem n p)
    (profile_lawful sem n q) (profile_proper sem n q)
    (fun _ hz => selfVis_mono (sourceGrid_visible hz) (by omega : n + 3 ≤ n + 4))
    (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) (by omega : n + 3 ≤ n + 4))
    hh (CanonicalFieldLayer.grid_bound (n + 4) (Cell D) hh) hag

theorem selected_supported (q : Profile sem n) (d : Cell (predecessor sem n hA)) :
    OrbitPrefixSupport.Supported (n + 4) (grid (D := D) n : Set ExtOrd) q.val
      (selected sem n hA P q d) :=
  P.section_supported (by omega) (profile_lawful sem n q) (profile_proper sem n q)
    (by omega) (sourceGrid_endpoint le_rfl) d

def lower (q : Profile sem n) (d : Cell (carrier sem n hA)) : ExtOrd :=
  match SourceLayerCarrier.toOcc (predecessor sem n hA) (Profile sem n)
      (n + 4) (Nat.succ_pos (n + 3)) hA d with
  | .inl x => selected sem n hA P q x
  | .inr _ => ⊥

theorem lower_old (q : Profile sem n) (d : Cell (predecessor sem n hA)) :
    lower sem n hA P q (old sem n hA d) = selected sem n hA P q d := by
  change lower sem n hA P q
    (SourceLayerCarrier.toCell (predecessor sem n hA) (Profile sem n)
      (n + 4) (Nat.succ_pos (n + 3)) hA (.inl d)) = _
  simp only [lower, SourceLayerCarrier.toOcc_toCell]

def data : ScopedSourcePrefixLayer.Data (carrier sem n hA) (n + 4) (Cell D) where
  base := SeparatedSourceLayerCarrier.base (predecessor sem n hA) (Profile sem n) (n + 4)
    (Nat.succ_pos (n + 3)) hA (separation sem n hA hp) P.rows
  separated c hc := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem n hA)
      (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA c hc
    rw [SourceLayerCarrier.cell_toCell]
    exact separation sem n hA hp x
  grid := grid (D := D) n
  bot_mem := sourceGrid_bot _ _
  ceiling := ceiling (D := D) n
  ceiling_mem := sourceGrid_endpoint le_rfl
  grid_bound _ hh := CanonicalFieldLayer.grid_bound (n + 4) (Cell D) hh
  grid_visible _ hh := sourceGrid_visible hh
  boundary c := (member sem n hA hp c).val
  lower c := lower sem n hA P (member sem n hA hp c)
  lower_bound c d _ hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem n hA)
      (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA d hd
    rw [lower_old]
    exact selected_bound sem n hA P _ x
  lower_lawful c d hg hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem n hA)
      (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA d hd
    apply (SeparatedSourceLayerCarrier.base_respects_iff (predecessor sem n hA)
      (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA (separation sem n hA hp) P.rows x _).mpr
    change RespectsSemanticsBelow P.rows _
      (fun d => lower sem n hA P _ (old sem n hA d.1))
    have hx : GradedLe ((predecessor sem n hA).cell x) (A, (n + 4)) :=
      ⟨(predecessor sem n hA).isPlan.subset_of_mem ((predecessor sem n hA).scope_mem_plan x), by
        simpa only [CellScheme.grade, SourceLayerCarrier.cell_toCell, SourceLayerCarrier.index]
          using hg⟩
    simpa only [lower_old, CellScheme.below.mono] using
      (selected_lawful sem n hA P _).mono hx
  grid_agreement p q h hh hag d _ hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem n hA)
      (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA d hd
    simpa only [lower_old] using selected_agreement sem n hA P _ _ hh hag x

abbrev rows := (data sem n hA hp P).rows
abbrev source (q : Profile sem n) := (data sem n hA hp P).profile (controller sem n hA q)
abbrev boundary (d : Cell D) :=
  old sem n hA (CanonicalRecursiveContract.boundary sem n (Nat.le_of_succ_le hA) d)

theorem source_old (q : Profile sem n) (d : Cell (predecessor sem n hA)) :
    source sem n hA hp P q (old sem n hA d) = selected sem n hA P q d := by
  rw [source, ScopedSourcePrefixLayer.Data.profile_old _ _
    (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ (separation sem n hA hp) d)]
  change lower sem n hA P (member sem n hA hp (controller sem n hA q)) _ = _
  rw [member_controller, lower_old]

theorem source_boundary (q : Profile sem n) (d : Cell D) :
    source sem n hA hp P q (boundary sem n hA d) = q.val d := by
  rw [source_old]
  exact P.section_boundary (by omega) (profile_lawful sem n q) (profile_proper sem n q)
    (fun _ hz => selfVis_mono (sourceGrid_visible hz) (by omega : n + 3 ≤ n + 4))
    (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl))
      (by omega : n + 3 ≤ n + 4)) d

theorem source_supported (q : Profile sem n) (d : Cell (carrier sem n hA)) :
    OrbitPrefixSupport.Supported (n + 4) (grid (D := D) n : Set ExtOrd) q.val
      (source sem n hA hp P q d) := by
  by_cases hd : (carrier sem n hA).cell d = (A, (n + 4))
  · exact Or.inr (Or.inl (by
      change (data sem n hA hp P).profile _ d ∈ _
      rw [show d = (⟨d, hd⟩ : SourcePrefixLayer.Controller _ (n + 4)).1 from rfl,
        ScopedSourcePrefixLayer.Data.profile_new]
      exact cut_mem (sourceGrid_bot _ _) _ _))
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem n hA)
      (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA d hd
    rw [source_old]
    exact selected_supported sem n hA P q x

theorem source_short (q : Profile sem n) (d : Cell (carrier sem n hA)) :
    SharpWitnessComposition.Short (n + 4) (source sem n hA hp P q d) :=
  PairedCoupledSections.supported_short
    (fun _ hh => CanonicalFieldLayer.grid_short (n + 4) (Cell D) hh)
    (CanonicalFieldLayer.profile_short (GradeCutBoundary.rows D (n + 4) sem) (n + 4)
      (Cell D) (GradeCutBoundary.toCell D (n + 4)) q) (source_supported sem n hA hp P q d)

theorem source_agreement_all (p q : Profile sem n) {h : ExtOrd}
    (hh : h ∈ grid (D := D) n) (hag : Agree p.val q.val h) :
    Agree (source sem n hA hp P p) (source sem n hA hp P q) h := by
  intro d
  by_cases hd : (carrier sem n hA).cell d = (A, (n + 4))
  · have hb : GradedLe ((carrier sem n hA).cell d) (A, (n + 4)) := by
      rw [hd]; exact GradedLe.refl _
    exact (data sem n hA hp P).profile_prefix hh
      (by simpa only [data, member_controller] using hag) ⟨d, hb⟩
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem n hA)
      (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA d hd
    simpa only [source_old] using selected_agreement sem n hA P p q hh hag x

theorem inherited_row (c : Cell (predecessor sem n hA))
    (d : (predecessor sem n hA).below ((predecessor sem n hA).cell c)) :
    (rows sem n hA hp P).E (old sem n hA c) (ownerEquiv sem n hA hp c d) =
      P.rows.E c d := by
  rw [ScopedSourcePrefixLayer.Data.row_old _
    (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ (separation sem n hA hp) c)]
  exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ c d

theorem source_lawful (q : Profile sem n) :
    RespectsSemanticsBelow (rows sem n hA hp P) (A, (n + 4))
      (fun d => source sem n hA hp P q d.1) :=
  (data sem n hA hp P).profile_respects _

theorem source_agreement (p q : Profile sem n) {h : ExtOrd}
    (hh : h ∈ grid (D := D) n) (hag : Agree p.val q.val h) :
    Agree (fun d : (carrier sem n hA).below (A, (n + 4)) => source sem n hA hp P p d.1)
      (fun d : (carrier sem n hA).below (A, (n + 4)) => source sem n hA hp P q d.1) h := by
  apply (data sem n hA hp P).profile_prefix hh
  change Agree (member sem n hA hp (controller sem n hA p)).val
    (member sem n hA hp (controller sem n hA q)).val h
  simpa only [member_controller] using hag

theorem consistent (hs : sem.IsConsistent) : (rows sem n hA hp P).IsConsistent := by
  apply ScopedSourcePrefixLayer.Data.consistent
  intro c hc
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem n hA)
    (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA c hc
  apply (SeparatedSourceLayerCarrier.base_respects_iff (predecessor sem n hA)
    (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA (separation sem n hA hp) P.rows x _).mpr
  have he : (data sem n hA hp P).base.E (old sem n hA x) ∘ ownerEquiv sem n hA hp x =
      P.rows.E x := by
    funext d
    exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ x d
  rw [he]
  exact P.consistent hs x

end
end VaughtConjecture.Knight.CanonicalRecursiveSuccessorRows

end

end _Consolidated_021

-- Source: VaughtConjecture.Knight.CanonicalRecursiveSuccessorSections
section _Consolidated_022

/-! # Preservation of the recursive selected-section contract

Construct the next decoder on the actual successor, and recover the same
lawfulness, literal readback, boundedness, support and whole-coordinate
agreement properties. This does not assert arbitrary-ambient lifting.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveSuccessorSections
open Transform Value ExtOrd SourcePrefixRows PairedSlotEncoding PairedSlotComparison
open CanonicalRecursiveSuccessorRows SharpWitnessComposition
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (n : ℕ) (hA : n + 4 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
variable (P : CanonicalRecursiveContract.State sem n (Nat.le_of_succ_le hA))

abbrev equiv (J : Finset ι × ℕ) (hJ : ¬ GradedLe (A, (n + 4)) J) :=
  HighLayerBountiful.equiv (predecessor sem n hA) (Profile sem n)
    (n + 4) (Nat.succ_pos (n + 3)) hA J hJ

theorem respects_iff (J : Finset ι × ℕ) (hJ : ¬ GradedLe (A, (n + 4)) J)
    (p : (predecessor sem n hA).below J → ExtOrd) :
    RespectsSemanticsBelow P.rows J p ↔
      RespectsSemanticsBelow (rows sem n hA hp P) J (p ∘ (equiv sem n hA J hJ).symm) := by
  apply respects_iff_of_equiv (equiv sem n hA J hJ)
    (fun d => (congrArg Prod.snd (HighLayerBountiful.equiv_cell
      (predecessor sem n hA) (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA J hJ d)).symm)
    (fun d e => ?_) (fun b d _ => (inherited_row sem n hA hp P b.1 d).symm) p
  simp only [CellScheme.scope, equiv, HighLayerBountiful.equiv_cell]

theorem proper_lawful {J : Finset ι × ℕ} (hJ : ¬ A ⊆ J.1) {p : Cell D → ExtOrd}
    (hpr : RespectsSemanticsBelow sem J (fun d => p d.1))
    {r : Cell (carrier sem n hA) → ExtOrd}
    (hread : ∀ d, r (boundary sem n hA d) = p d) :
    RespectsSemanticsBelow (rows sem n hA hp P) J (fun d => r d.1) := by
  have hl := P.proper_lawful hJ hpr (r := fun d => r (old sem n hA d)) hread
  let e := equiv sem n hA J (fun h => hJ h.1)
  have he : (fun d : (carrier sem n hA).below J => r d.1) =
      (fun d : (predecessor sem n hA).below J => r (old sem n hA d.1)) ∘ e.symm := by
    funext d
    obtain ⟨a, rfl⟩ := e.surjective d
    simp only [Function.comp_apply, Equiv.symm_apply_apply]
    rfl
  rw [he]
  exact (respects_iff sem n hA hp P J (fun h => hJ h.1) _).mp hl

theorem full_source_short (c : Cell (carrier sem n hA)) (hc : (carrier sem n hA).scope c = A)
    (d : (carrier sem n hA).below ((carrier sem n hA).cell c)) :
    Short ((carrier sem n hA).grade c) ((rows sem n hA hp P).E c d) := by
  by_cases he : (carrier sem n hA).cell c = (A, (n + 4))
  · have q := (controllerEquiv sem n hA hp).surjective ⟨c, he⟩
    obtain ⟨q, hq⟩ := q
    have hv : (controller sem n hA q).1 = c := congrArg Subtype.val hq
    have hr := (data sem n hA hp P).row_new (controller sem n hA q)
    subst c
    rw [hr]
    rw [show (carrier sem n hA).grade (controller sem n hA q).1 = (n + 4) from
      congrArg Prod.snd (controller sem n hA q).2]
    change Short (n + 4) (source sem n hA hp P q d.1)
    exact source_short sem n hA hp P q d.1
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem n hA)
      (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA c he
    obtain ⟨e, rfl⟩ := (ownerEquiv sem n hA hp x).surjective d
    rw [inherited_row]
    have hi := SourceLayerCarrier.cell_toCell (predecessor sem n hA) (Profile sem n)
      (n + 4) (Nat.succ_pos (n + 3)) hA (.inl x)
    change Short ((carrier sem n hA).grade (old sem n hA x)) _
    rw [show (carrier sem n hA).grade (old sem n hA x) = (predecessor sem n hA).grade x
      from congrArg Prod.snd hi]
    exact P.full_short x ((congrArg Prod.fst hi).symm.trans hc) e

variable {K : ℕ} (hK : (n + 4) ≤ K) {p : Cell D → ExtOrd}
variable (hpr : RespectsSemanticsBelow sem (A, K) (fun d => p d.1)) (ht : ∀ d, p d ≠ ⊤)

abbrev normalized : Profile sem n := CanonicalRecursiveInventory.encode sem (n + 1)
  (hpr.mono (show GradedLe (A, (n + 4)) (A, K) from ⟨Finset.Subset.refl _, hK⟩)) ht

def sectionOf (G : Finset ExtOrd) (C : ExtOrd) (d : Cell (carrier sem n hA)) : ExtOrd :=
  PairedSlotDecoder.decode (n + 4) (values p) G C
    (source sem n hA hp P (normalized sem n hK hpr ht) d)

variable {G : Finset ExtOrd} {C : ExtOrd}

theorem section_boundary (hG : ∀ z ∈ G, SelfVis (n + 4) z) (hC : SelfVis (n + 4) C) (d : Cell D) :
    sectionOf sem n hA hp P hK hpr ht G C (boundary sem n hA d) = p d := by
  rw [sectionOf, source_boundary]
  exact PairedSlotDecoder.decode_normalize hG hC ht d

theorem section_lawful (hG : ∀ z ∈ G, SelfVis (n + 4) z) (hC : SelfVis (n + 4) C) :
    RespectsSemanticsBelow (rows sem n hA hp P) (A, K)
      (fun d => sectionOf sem n hA hp P hK hpr ht G C d.1) := by
  have hproper (c : Cell (carrier sem n hA)) (hc : (carrier sem n hA).scope c ≠ A)
      (hg : (carrier sem n hA).grade c ≤ K) :
      RespectsSemanticsBelow (rows sem n hA hp P) ((carrier sem n hA).cell c)
        (fun d => sectionOf sem n hA hp P hK hpr ht G C d.1) := by
    exact proper_lawful sem n hA hp P
      (fun ha => hc (Finset.Subset.antisymm
        ((carrier sem n hA).isPlan.subset_of_mem ((carrier sem n hA).scope_mem_plan c)) ha))
      (hpr.mono ⟨(carrier sem n hA).isPlan.subset_of_mem ((carrier sem n hA).scope_mem_plan c), hg⟩)
      (section_boundary sem n hA hp P hK hpr ht hG hC)
  have hl : RespectsSemanticsBelow (rows sem n hA hp P) (A, (n + 4))
      (fun d => sectionOf sem n hA hp P hK hpr ht G C d.1) := by
    apply (data sem n hA hp P).decoded_respects (controller sem n hA (normalized sem n hK hpr ht))
      le_rfl (PairedSlotDecoder.decode_witness hG hC) _
      (fun c hc => full_source_short sem n hA hp P c.1 hc)
    intro c hc
    have he : (carrier sem n hA).cell c.1 ≠ (A, (n + 4)) := fun he => hc (congrArg Prod.fst he)
    have hr := ((data sem n hA hp P).old_respects_iff he).mp (hproper c.1 hc (c.2.2.trans hK))
    change RespectsSemanticsBelow (data sem n hA hp P).base _
      (fun d => PairedSlotDecoder.decode (n + 4) (values p) G C
        ((data sem n hA hp P).profile _ d.1)) at hr
    simpa only [ScopedSourcePrefixLayer.Data.profile_old _ _
      ((data sem n hA hp P).below_old he _)] using hr
  apply ScopedSourcePrefixLayer.respects_below_of_lower
  intro c
  by_cases hc : (carrier sem n hA).scope c.1 = A
  · have hg := RecursiveSourceCarrier.full_grade D (CanonicalRecursiveInventory.Profile sem)
      hp (n + 4) hA c.1 hc
    exact hl.mono ⟨(carrier sem n hA).isPlan.subset_of_mem
      ((carrier sem n hA).scope_mem_plan c.1), hg⟩
  · exact hproper c.1 hc c.2.2

theorem section_bound (hC : SelfVis (n + 4) C) (hb : ∀ d, p d ≤ C)
    (d : Cell (carrier sem n hA)) : sectionOf sem n hA hp P hK hpr ht G C d ≤ C := by
  apply PairedSlotDecoder.decode_le hC
  intro a ha
  obtain ⟨d, hd⟩ := mem_values.mp ha
  simpa only [hd] using hb d

theorem section_supported {L : ℕ} (hL : (n + 4) ≤ L) (hCG : C ∈ G)
    (d : Cell (carrier sem n hA)) :
    OrbitPrefixSupport.Supported L (G : Set ExtOrd) p
      (sectionOf sem n hA hp P hK hpr ht G C d) := PairedSlotDecoder.decode_supported hL hCG _

theorem section_agreement {q : Cell D → ExtOrd}
    (hqr : RespectsSemanticsBelow sem (A, K) (fun d => q d.1)) (htq : ∀ d, q d ≠ ⊤)
    {h : ExtOrd} (hG : ∀ z ∈ G, SelfVis (n + 4) z) (hC : SelfVis (n + 4) C)
    (hh : h ∈ G) (hhC : h ≤ C) (hag : Agree p q h) :
    Agree (sectionOf sem n hA hp P hK hpr ht G C) (sectionOf sem n hA hp P hK hqr htq G C) h := by
  obtain ⟨heG, _, heAgree, hpReach, hqReach, hcompare⟩ :=
    largestCommonCut_spec hG hC hC hh hhC hhC ht htq hag
  have hs := source_agreement_all sem n hA hp P
    (normalized sem n hK hpr ht) (normalized sem n hK hqr htq) heG heAgree
  exact hs.decode (PairedSlotDecoder.decode_witness hG hC).mono
    (PairedSlotDecoder.decode_witness hG hC).mono hpReach hqReach (fun d _ => hcompare _)

/-- The semantic successor returns precisely the selected-section contract it
consumes. In particular no future selected section is a residual assumption. -/
def successor : CanonicalRecursiveContract.State sem (n + 1) hA where
  rows := rows sem n hA hp P
  consistent := consistent sem n hA hp P
  proper_lawful := proper_lawful sem n hA hp P
  full_short := full_source_short sem n hA hp P
  sectionOf := sectionOf sem n hA hp P
  section_boundary := section_boundary sem n hA hp P
  section_lawful := section_lawful sem n hA hp P
  section_bound := section_bound sem n hA hp P
  section_supported := section_supported sem n hA hp P
  section_agreement := fun {_} hK {_ _} hpr htp hqr htq =>
    section_agreement sem n hA hp P hK hpr htp hqr htq

end
end VaughtConjecture.Knight.CanonicalRecursiveSuccessorSections

end

end _Consolidated_022

-- Source: VaughtConjecture.Knight.CanonicalRecursiveSemantics
section _Consolidated_023

/-! # Constructed recursive semantics and selected sections

Iteration is over grades on a fixed original proper boundary. All semantic
contract fields are constructed by induction. This is not iteration of legal
attachments: unrestricted recursive bountifulness remains a separate theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveSemantics
open Transform Value ExtOrd SourcePrefixRows PairedSlotEncoding
open CanonicalRecursiveContract
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hp : ∀ d : Cell D, D.scope d ≠ A)

/-- Construct every contract field, starting at the actual recursive seed. -/
def state : (n : ℕ) → (hA : n + 3 ≤ A.card) → State sem n hA
  | 0, hA => seed sem hA hp
  | n + 1, hA => CanonicalRecursiveSuccessorSections.successor sem n hA hp
      (state n (Nat.le_of_succ_le hA))

abbrev rows (n : ℕ) (hA : n + 3 ≤ A.card) := (state sem hp n hA).rows

theorem consistent (hs : sem.IsConsistent) (n : ℕ) (hA : n + 3 ≤ A.card) :
    (rows sem hp n hA).IsConsistent := (state sem hp n hA).consistent hs

theorem seed_rows (hA : 3 ≤ A.card) :
    rows sem hp 0 hA = CanonicalRecursiveSeedRows.rows sem hA hp := rfl

/-- Literal row preservation on each actual inherited lower domain. -/
theorem inherited_row (n : ℕ) (hA : n + 4 ≤ A.card)
    (c : Cell (carrier sem n (Nat.le_of_succ_le hA)))
    (d : (carrier sem n (Nat.le_of_succ_le hA)).below
      ((carrier sem n (Nat.le_of_succ_le hA)).cell c)) :
    (rows sem hp (n + 1) hA).E (CanonicalRecursiveSuccessorRows.old sem n hA c)
      (CanonicalRecursiveSuccessorRows.ownerEquiv sem n hA hp c d) =
      (rows sem hp n (Nat.le_of_succ_le hA)).E c d :=
  CanonicalRecursiveSuccessorRows.inherited_row sem n hA hp
    (state sem hp n (Nat.le_of_succ_le hA)) c d

/-- No future rows, sections, lawfulness or completion are inputs. Proper
profiles are the selected source-construction class, not all lift inputs. -/
theorem exists_selected (n : ℕ) (hA : n + 3 ≤ A.card)
    {K : ℕ} (hK : n + 3 ≤ K) {p : Cell D → ExtOrd}
    (hpr : RespectsSemanticsBelow sem (A, K) (fun d => p d.1))
    (ht : ∀ d, p d ≠ ⊤) {G : Finset ExtOrd} {C : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis (n + 3) z) (hC : SelfVis (n + 3) C)
    (hb : ∀ d, p d ≤ C) (hCG : C ∈ G) :
    ∃ r : Cell (carrier sem n hA) → ExtOrd,
      RespectsSemanticsBelow (rows sem hp n hA) (A, K) (fun d => r d.1) ∧
      (∀ d, r (boundary sem n hA d) = p d) ∧
      (∀ d, r d ≤ C) ∧
      ∀ L, n + 3 ≤ L → ∀ d, OrbitPrefixSupport.Supported L (G : Set ExtOrd) p (r d) := by
  let S := state sem hp n hA
  exact ⟨S.sectionOf hK hpr ht G C, S.section_lawful hK hpr ht hG hC,
    S.section_boundary hK hpr ht hG hC, S.section_bound hK hpr ht hC hb,
    fun _ hL => S.section_supported hK hpr ht hL hCG⟩

/-- Fixed outer parameters give agreement on the whole enlarged carrier,
including every earlier controller and every retained higher proper cell. -/
theorem selected_agreement (n : ℕ) (hA : n + 3 ≤ A.card)
    {K : ℕ} (hK : n + 3 ≤ K) {p q : Cell D → ExtOrd}
    (hpr : RespectsSemanticsBelow sem (A, K) (fun d => p d.1)) (htp : ∀ d, p d ≠ ⊤)
    (hqr : RespectsSemanticsBelow sem (A, K) (fun d => q d.1)) (htq : ∀ d, q d ≠ ⊤)
    {G : Finset ExtOrd} {C h : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis (n + 3) z) (hC : SelfVis (n + 3) C)
    (hh : h ∈ G) (hhC : h ≤ C) (hag : Agree p q h) :
    Agree ((state sem hp n hA).sectionOf hK hpr htp G C)
      ((state sem hp n hA).sectionOf hK hqr htq G C) h :=
  (state sem hp n hA).section_agreement hK hpr htp hqr htq hG hC hh hhC hag

/-- Grade four is an application of the same successor, not a separately
assembled table. This statement does not assert its unrestricted lifting. -/
theorem grade_four (hA : 4 ≤ A.card) :
    state sem hp 1 hA = CanonicalRecursiveSuccessorSections.successor sem 0 hA hp
      (seed sem (Nat.le_of_succ_le hA) hp) := rfl

end
end VaughtConjecture.Knight.CanonicalRecursiveSemantics

end

end _Consolidated_023

-- Source: VaughtConjecture.Knight.CanonicalCodingSupport
section _Consolidated_024

/-! # Coding from finite canonical fields and supported orbits

Shortness alone does not bound the ordinal block. These lemmas use the
actual coded field inventory and grid, and retain coding under replacement.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalCodingSupport
open Transform Value ExtOrd PairedSlotComparison SourcePrefixRows
noncomputable section

theorem at_grade {i j : ℕ} {x : ExtOrd} (he : i = j) (hx : IsCodedLabel i x) :
    IsCodedLabel j x := he ▸ hx

theorem replacement {k i : ℕ} {x : ExtOrd} (hx : IsCodedLabel k x) (hi : i ≤ k) :
    IsCodedLabel k (extVisibilityReplace x k i) := by
  rcases hx with rfl | ⟨b, j, hj, rfl⟩
  · exact Or.inl rfl
  · by_cases h : j < k
    · rw [extVisibilityReplace_ofOrd, visibilityReplace,
        ite_eq_left (by rwa [finitePart_mul_add]), ordinalReplace, limitPart_mul_add]
      exact Or.inr ⟨b, i, hi.trans (Nat.le_succ k), rfl⟩
    · rw [extVisibilityReplace_of_le_finitePart (by
        rw [finitePart_mul_add]; exact le_of_not_gt h)]
      exact Or.inr ⟨b, j, hj, rfl⟩

theorem supported {X : Type*} {k : ℕ} {G : Set ExtOrd} {p : X → ExtOrd}
    (hG : ∀ x ∈ G, IsCodedLabel k x) (hp : ∀ d, IsCodedLabel k (p d))
    {x : ExtOrd} (hx : OrbitPrefixSupport.Supported k G p x) : IsCodedLabel k x := by
  rcases hx with rfl | hx | ⟨d, i, hi, rfl⟩
  · exact Or.inl rfl
  · exact hG _ hx
  · exact replacement (hp d) hi

theorem grid (k B : ℕ) {x : ExtOrd} (hx : x ∈ sourceGrid k B) : IsCodedLabel k x := by
  rcases Finset.mem_insert.mp hx with rfl | hx
  · exact Or.inl rfl
  · obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp hx
    exact Or.inr ⟨b, k, Nat.le_succ k, rfl⟩

theorem field {ι X : Type*} [DecidableEq ι] [Fintype X]
    {A : Finset ι} {D : CellScheme A} (sem : Semantics D) (k : ℕ) (occ : Cell D → X)
    (q : CanonicalFieldLayer.Profile sem k X occ) (d : X) : IsCodedLabel k (q.val d) := by
  rcases mem_codedAlphabet_iff.mp (CanonicalPairedProfiles.inventory_coded X k q.property.2 d)
    with hb | ⟨b, i, _, hi, he⟩
  · exact Or.inl hb
  · exact Or.inr ⟨b, i, hi, he⟩

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}

theorem gradeCut {D : CellScheme A} (sem : Semantics D) (k : ℕ) (hc : sem.IsCoded) :
    (GradeCutBoundary.rows D k sem).IsCoded := fun _ _ => hc _ _

/-- Coding transport over an appended layer uses the actual inherited row
equivalences; no consistency or catalogue equivalence is substituted. -/
theorem layer (D : CellScheme A) (Q : Type*) [Fintype Q]
    (k : ℕ) (hk : 0 < k) (hA : k ≤ A.card)
    (hs : ∀ d : Cell D, ¬ GradedLe (A, k) (D.cell d))
    (sem : Semantics D) (out : Semantics (SourceLayerCarrier.scheme D Q k hk hA))
    (hc : sem.IsCoded)
    (hold : ∀ c d, out.E (SourceLayerCarrier.toCell D Q k hk hA (.inl c))
      (SeparatedSourceLayerCarrier.ownerEquiv D Q k hk hA hs c d) = sem.E c d)
    (hnew : ∀ q d, IsCodedLabel k
      (out.E (SourceLayerCarrier.toCell D Q k hk hA (.inr q)) d)) : out.IsCoded := by
  intro c d
  obtain ⟨x, rfl⟩ := (SourceLayerCarrier.enumeration D Q k hk hA).surjective c
  change IsCodedLabel ((SourceLayerCarrier.scheme D Q k hk hA).grade
    (SourceLayerCarrier.toCell D Q k hk hA x))
    (out.E (SourceLayerCarrier.toCell D Q k hk hA x) d)
  rw [CellScheme.grade, SourceLayerCarrier.cell_toCell]
  cases x with
  | inl c =>
    obtain ⟨e, rfl⟩ := (SeparatedSourceLayerCarrier.ownerEquiv D Q k hk hA hs c).surjective d
    rw [hold]
    exact hc c e
  | inr q => exact hnew q d

end
end VaughtConjecture.Knight.CanonicalCodingSupport

end

end _Consolidated_024

-- Source: VaughtConjecture.Knight.CanonicalRecursiveBoundaryTransport
section _Consolidated_025

/-! # Exact proper-boundary transport through the recursive semantics

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveBoundaryTransport
open Transform Value ExtOrd CanonicalRecursiveContract
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D)

theorem plan_eq (m : ℕ) (hm : m ≤ A.card) :
    (CanonicalRecursiveInventory.scheme sem m hm).plan = D.plan := by
  induction m with
  | zero => rfl
  | succ m ih => exact ih (Nat.le_of_succ_le hm)

def properEquiv : (n : ℕ) → (hA : n + 3 ≤ A.card) →
    (J : Finset ι × ℕ) → ¬ A ⊆ J.1 → D.below J ≃ (carrier sem n hA).below J
  | 0, hA, J, hJ => CanonicalRecursiveSeedSections.properEquiv sem hA J hJ
  | n + 1, hA, J, hJ =>
    (properEquiv n (Nat.le_of_succ_le hA) J hJ).trans
      (CanonicalRecursiveSuccessorSections.equiv sem n hA J (fun h => hJ h.1))

theorem properEquiv_val (n : ℕ) (hA : n + 3 ≤ A.card)
    (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) (d : D.below J) :
    (properEquiv sem n hA J hJ d).1 = boundary sem n hA d.1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    exact congrArg (CanonicalRecursiveSuccessorRows.old sem n hA)
      (ih (Nat.le_of_succ_le hA))

theorem proper_respects_iff (hp : ∀ d : Cell D, D.scope d ≠ A)
    (n : ℕ) (hA : n + 3 ≤ A.card) (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1)
    (p : D.below J → ExtOrd) :
    RespectsSemanticsBelow sem J p ↔
      RespectsSemanticsBelow (CanonicalRecursiveSemantics.rows sem hp n hA) J
        (p ∘ (properEquiv sem n hA J hJ).symm) := by
  induction n with
  | zero => exact CanonicalRecursiveSeedSections.proper_respects_iff sem hA hp J hJ p
  | succ n ih =>
    exact (ih (Nat.le_of_succ_le hA)).trans
      (CanonicalRecursiveSuccessorSections.respects_iff sem n hA hp
        (CanonicalRecursiveSemantics.state sem hp n (Nat.le_of_succ_le hA)) J
        (fun h => hJ h.1) _)

theorem pullback_respects (hp : ∀ d : Cell D, D.scope d ≠ A)
    (n : ℕ) (hA : n + 3 ≤ A.card) (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1)
    {p : (carrier sem n hA).below J → ExtOrd}
    (hpr : RespectsSemanticsBelow (CanonicalRecursiveSemantics.rows sem hp n hA) J p) :
    RespectsSemanticsBelow sem J (p ∘ properEquiv sem n hA J hJ) := by
  apply (proper_respects_iff sem hp n hA J hJ _).mpr
  simpa only [Function.comp_def, Equiv.apply_symm_apply] using hpr

/-- Proper targets retain all original rows and all original lifting clauses. -/
theorem proper_lift (hp : ∀ d : Cell D, D.scope d ≠ A)
    (n : ℕ) (hA : n + 3 ≤ A.card) {I J : Finset ι × ℕ}
    (h : GradedLe I J) (hJ : ¬ A ⊆ J.1)
    (hl : CoatomBoundaryExtension.CappedLift sem h) :
    CoatomBoundaryExtension.CappedLift (CanonicalRecursiveSemantics.rows sem hp n hA) h := by
  intro p q γ hpr hqr hγ hag
  have hI : ¬ A ⊆ I.1 := fun hi => hJ (hi.trans h.1)
  let eI := properEquiv sem n hA I hI
  let eJ := properEquiv sem n hA J hJ
  have hm (d : D.below I) :
      eJ (CellScheme.below.mono h d) = CellScheme.below.mono h (eI d) := by
    apply Subtype.ext
    exact (properEquiv_val sem n hA J hJ _).trans
      (properEquiv_val sem n hA I hI d).symm
  obtain ⟨r, hr, hc, hread⟩ := hl (p ∘ eI) (q ∘ eJ) γ
    (pullback_respects sem hp n hA I hI hpr)
    (pullback_respects sem hp n hA J hJ hqr) hγ
    (fun d => by simpa only [Function.comp_apply, hm] using hag (eI d))
  refine ⟨r ∘ eJ.symm, (proper_respects_iff sem hp n hA J hJ r).mp hr, ?_, ?_⟩
  · intro d
    simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hc (eJ.symm d)
  · intro d
    have hd : eJ.symm (CellScheme.below.mono h d) =
        CellScheme.below.mono h (eI.symm d) := by
      apply eJ.injective
      rw [Equiv.apply_symm_apply, hm, Equiv.apply_symm_apply]
    rw [Function.comp_apply, hd, hread]
    exact congrArg p (eI.apply_symm_apply d)

end
end VaughtConjecture.Knight.CanonicalRecursiveBoundaryTransport

end

end _Consolidated_025

-- Source: VaughtConjecture.Knight.CanonicalRecursiveCoverage
section _Consolidated_026

/-! # Actual index coverage of the recursive canonical inventory

Every positive constructed full grade has a controller, constructed from the
bottom profile. Proper indices retain their original witnesses. No catalogue
nonemptiness or output completeness is an additional assumption.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveCoverage
open AmalgamationPlan Transform Value ExtOrd
noncomputable section

def bottomProfile {ι X : Type*} [DecidableEq ι] [Fintype X]
    {A : Finset ι} {D : CellScheme A} (sem : Semantics D) (j : ℕ) (occ : Cell D → X) :
    CanonicalFieldLayer.Profile sem j X occ := by
  refine ⟨fun _ => ⊥, ⟨?_, ?_, ?_⟩, rfl, fun _ => bot_ne_top⟩
  · intro d
    exact (extVisibilityReplace_bot _ _).symm
  · intro c
    simpa only [Function.comp_apply, min_self] using TransformsTo.to_bot (sem.E c)
  · intro _ b _ _
    exact ⟨b, rfl, le_rfl⟩

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D)

def bottom (j : ℕ) : CanonicalRecursiveInventory.Profile sem j := by
  rcases j with _ | _ | _ | j
  · exact PUnit.unit
  · exact bottomProfile _ _ _
  · exact bottomProfile _ _ _
  · exact bottomProfile _ _ _

theorem full_index (n : ℕ) (hn : n ≤ A.card) (j : ℕ) (hj : 0 < j) (hjn : j ≤ n) :
    ∃ d : Cell (CanonicalRecursiveInventory.scheme sem n hn),
      (CanonicalRecursiveInventory.scheme sem n hn).cell d = (A, j) := by
  obtain ⟨i, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hj)
  obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le hjn
  exact ⟨RecursiveSourceCarrier.retained D (CanonicalRecursiveInventory.Profile sem)
    i t hn (bottom sem (i + 1)),
    RecursiveSourceCarrier.retained_cell D (CanonicalRecursiveInventory.Profile sem)
      i t hn (bottom sem (i + 1))⟩

theorem grade_bound (n : ℕ) (hn : n ≤ A.card)
    (hg : ∀ d : Cell D, D.grade d ≤ n)
    (d : Cell (CanonicalRecursiveInventory.scheme sem n hn)) :
    (CanonicalRecursiveInventory.scheme sem n hn).grade d ≤ n := by
  rcases RecursiveSourceCarrier.classify D (CanonicalRecursiveInventory.Profile sem) n hn d
    with ⟨c, rfl⟩ | ⟨j, _, hj, he⟩
  · exact (congrArg Prod.snd
      (CanonicalRecursiveInventory.boundary_cell sem n hn c)).le.trans (hg c)
  · exact (congrArg Prod.snd he).le.trans hj

/-- Completeness through the constructed height, not at the still absent apex. -/
theorem complete_through (n : ℕ) (hn : n ≤ A.card)
    (hc : ∀ J ∈ Plan.gradedPlan D.plan, J.1 ≠ A → ∃ d : Cell D, D.cell d = J)
    (J : Finset ι × ℕ)
    (hJ : J ∈ Plan.gradedPlan (CanonicalRecursiveInventory.scheme sem n hn).plan)
    (hj : J.2 ≤ n) :
    ∃ d, (CanonicalRecursiveInventory.scheme sem n hn).cell d = J := by
  have hm : J ∈ Plan.gradedPlan D.plan := by
    simpa only [CanonicalRecursiveBoundaryTransport.plan_eq] using hJ
  by_cases hs : J.1 = A
  · obtain ⟨d, hd⟩ := full_index sem n hn J.2 (Plan.mem_gradedPlan.mp hm).2.1 hj
    exact ⟨d, hd.trans (Prod.ext hs.symm rfl)⟩
  · obtain ⟨d, hd⟩ := hc J hm hs
    exact ⟨CanonicalRecursiveInventory.boundary sem n hn d,
      (CanonicalRecursiveInventory.boundary_cell sem n hn d).trans hd⟩

end
end VaughtConjecture.Knight.CanonicalRecursiveCoverage

end

end _Consolidated_026

-- Source: VaughtConjecture.Knight.CanonicalRecursiveLifting
section _Consolidated_027

/-! # Recursive lifting: inherited targets and vertical pasting

Inherited lifting is transported by actual row and occurrence equations, not
catalogue equivalence. Vertical pasting retains the original upper-visible
cap and requires no bountifulness of the new output.
The active new-grade proper-face lift is not asserted here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveLifting
open Transform Value ExtOrd CoatomBoundaryExtension
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (n : ℕ) (hA : n + 4 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
variable (P : CanonicalRecursiveContract.State sem n (Nat.le_of_succ_le hA))
open CanonicalRecursiveSuccessorRows CanonicalRecursiveSuccessorSections

/-- Every target omitting the new controller index transports its full
single-face lifting clause from the actual predecessor semantics. -/
theorem inherited_lift {I J : Finset ι × ℕ} (h : GradedLe I J)
    (hJ : ¬ GradedLe (A, n + 4) J) (hb : CappedLift P.rows h) :
    CappedLift (rows sem n hA hp P) h := by
  intro p q γ hpr hqr hγ hag
  have hI : ¬ GradedLe (A, n + 4) I := fun hi => hJ (hi.trans h)
  let eI := equiv sem n hA I hI
  let eJ := equiv sem n hA J hJ
  have pull (B : Finset ι × ℕ) (hB : ¬ GradedLe (A, n + 4) B)
      (u : (carrier sem n hA).below B → ExtOrd)
      (hu : RespectsSemanticsBelow (rows sem n hA hp P) B u) :
      RespectsSemanticsBelow P.rows B (u ∘ equiv sem n hA B hB) := by
    apply (respects_iff sem n hA hp P B hB _).mpr
    simpa only [Function.comp_def, Equiv.apply_symm_apply] using hu
  have hm (d : (predecessor sem n hA).below I) :
      eJ (CellScheme.below.mono h d) = CellScheme.below.mono h (eI d) := rfl
  obtain ⟨r, hr, hcap, hread⟩ := hb (p ∘ eI) (q ∘ eJ) γ
    (pull I hI p hpr) (pull J hJ q hqr) hγ (fun d => hag (eI d))
  refine ⟨r ∘ eJ.symm, (respects_iff sem n hA hp P J hJ r).mp hr,
    fun d => ?_, fun d => ?_⟩
  · simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hcap (eJ.symm d)
  · have hd : eJ.symm (CellScheme.below.mono h d) =
        CellScheme.below.mono h (eI.symm d) := by
      apply eJ.injective
      rw [Equiv.apply_symm_apply, hm, Equiv.apply_symm_apply]
    rw [Function.comp_apply, hd, hread]
    exact congrArg p (eI.apply_symm_apply d)

theorem lower_lift {I J : Finset ι × ℕ} (h : GradedLe I J) (hJ : J.2 ≤ n + 3)
    (hb : CappedLift P.rows h) : CappedLift (rows sem n hA hp P) h :=
  inherited_lift sem n hA hp P h (fun he => by have := he.2; omega) hb

/-- Vertical lifting uses the fixed rows at the original upper-visible cap;
it does not demand positive upward continuation of every lower state. -/
theorem same_scope_lift {B : Finset ι} {i j : ℕ} (h : GradedLe (B, i) (B, j)) :
    CappedLift (rows sem n hA hp P) h := bountiful_same_scope _ h

end
end VaughtConjecture.Knight.CanonicalRecursiveLifting

end

end _Consolidated_027

-- Source: VaughtConjecture.Knight.CanonicalRecursiveLiteralRows
section _Consolidated_028

/-! # Literal boundary rows on the recursive inventory

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveLiteralRows
open Transform Value ExtOrd CanonicalRecursiveContract
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hp : ∀ d : Cell D, D.scope d ≠ A)

theorem row (n : ℕ) (hA : n + 3 ≤ A.card) (c : Cell D) (d : D.below (D.cell c)) :
    (CanonicalRecursiveSemantics.rows sem hp n hA).E (boundary sem n hA c)
      ⟨boundary sem n hA d.1, by
        rw [CanonicalRecursiveInventory.boundary_cell, CanonicalRecursiveInventory.boundary_cell]
        exact d.2⟩ = sem.E c d := by
  induction n with
  | zero =>
    let h2 := CanonicalRecursiveSeedRows.two_le hA
    let h1 := CanonicalPairLocalSections.one_le h2
    let cp := CanonicalPairLocalSections.original sem h2 c
    let dp : (CanonicalRecursiveSeedRows.predecessor sem hA).below
        ((CanonicalRecursiveSeedRows.predecessor sem hA).cell cp) :=
      ⟨CanonicalPairLocalSections.original sem h2 d.1, by
        simpa only [cp, CanonicalPairLocalSections.original, CanonicalPairBoundary.old,
          GradeCutPairCarrier.old, GradeCutPairCarrier.cell_idx, GradeCutPairCarrier.idx]
          using d.2⟩
    exact (CanonicalRecursiveSeedRows.inherited_row sem hA hp cp dp).trans
      (GradeCutPairRows.old_row D _ _ 1 2 (by decide) h1 (by decide) h2 hp (by decide)
        sem (CanonicalPairLocalSections.smallRows sem h2 hp) c d)
  | succ n ih =>
    let hn := Nat.le_of_succ_le hA
    let c' := boundary sem n hn c
    let d' : (carrier sem n hn).below ((carrier sem n hn).cell c') :=
      ⟨boundary sem n hn d.1, by
        rw [CanonicalRecursiveInventory.boundary_cell, CanonicalRecursiveInventory.boundary_cell]
        exact d.2⟩
    exact (CanonicalRecursiveSuccessorRows.inherited_row sem n hA hp
      (CanonicalRecursiveSemantics.state sem hp n hn) c' d').trans (ih hn)

end
end VaughtConjecture.Knight.CanonicalRecursiveLiteralRows

end

end _Consolidated_028

-- Source: VaughtConjecture.Knight.CanonicalRecursiveFace
section _Consolidated_029

/-! # Exact faces survive ordinary full-scope recursion

This is occurrence-level transport for composing the ordinary constructor
across scopes. Entire old lower domains and rows are retained; no shortness
or bound on the grades of inherited owners is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveFace
open Transform Value ExtOrd CanonicalRecursiveContract
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B : Finset ι}
variable {D : CellScheme A} {E : CellScheme B}
variable {sem : Semantics D} {old : Semantics E}
variable (F : ExactSemanticFace old sem) (hB : ¬ A ⊆ B)
variable (hp : ∀ d : Cell D, D.scope d ≠ A) (n : ℕ) (hA : n + 3 ≤ A.card)

def face : ExactSemanticFace old (CanonicalRecursiveSemantics.rows sem hp n hA) where
  map := F.map.trans (boundary sem n hA).toEmbedding
  index c := (CanonicalRecursiveInventory.boundary_cell sem (n + 3) hA (F.map c)).trans
    (F.index c)
  exhaustive z hz := by
    rcases RecursiveSourceCarrier.classify D (CanonicalRecursiveInventory.Profile sem)
      (n + 3) hA z with ⟨d, rfl⟩ | ⟨j, _, _, he⟩
    · have hd : D.scope d ⊆ B := by
        change (D.cell d).1 ⊆ B
        change ((carrier sem n hA).cell (boundary sem n hA d)).1 ⊆ B at hz
        simpa only [CanonicalRecursiveInventory.boundary_cell] using hz
      obtain ⟨c, rfl⟩ := F.exhaustive d hd
      exact ⟨c, rfl⟩
    · change ((carrier sem n hA).cell z).1 ⊆ B at hz
      rw [he] at hz
      exact (hB hz).elim
  row c d := (CanonicalRecursiveLiteralRows.row sem hp n hA (F.map c)
    (F.belowMap c d)).trans (F.row c d)

theorem map_order (hF : StrictMono F.map) : StrictMono (face F hB hp n hA).map :=
  (boundary sem n hA).strictMono.comp hF

end
end VaughtConjecture.Knight.CanonicalRecursiveFace

end

end _Consolidated_029

-- Source: VaughtConjecture.Knight.CanonicalRecursivePrefix
section _Consolidated_030

/-! # Supported source-prefix completion on the recursive successor

The proper old-boundary repair is normalized and decoded by a constructed
supported inverse. Every recursive controller and every retained old occurrence
keeps its source-grid cap. Lawfulness concerns the actual current lower domain;
retained proper owners above it are not incorrectly assumed to have low grade.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursivePrefix
open Transform Value ExtOrd SourcePrefixRows CanonicalRecursiveSuccessorRows
open CanonicalPairedInverse PairedSlotEncoding
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (n : ℕ) (hA : n + 4 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
variable (P : CanonicalRecursiveContract.State sem n (Nat.le_of_succ_le hA))

/-- The repair is an old-boundary input; its whole recursive extension,
supported inverse and all auxiliary source-cap equations are constructed. -/
theorem exists_section
    (a : Profile sem n)
    {p : Cell D → ExtOrd}
    (hpr : RespectsSemanticsBelow sem (A, (n + 4)) (fun d => p d.1)) (ht : ∀ d, p d ≠ ⊤)
    {B : ℕ} (hB : B ≤ 2 * Fintype.card (Cell D) + 1)
    (hag : ∀ d, min (a.val d) (CanonicalPairedInverse.grid (n + 4) B) =
      min (p d) (CanonicalPairedInverse.grid (n + 4) B)) :
    ∃ r : Cell (carrier sem n hA) → ExtOrd,
      RespectsSemanticsBelow (rows sem n hA hp P) (A, (n + 4)) (fun d => r d.1) ∧
      (∀ d, r (boundary sem n hA d) = p d) ∧
      (∀ d, min (r d) (CanonicalPairedInverse.grid (n + 4) B) =
        min (source sem n hA hp P a d) (CanonicalPairedInverse.grid (n + 4) B)) := by
  let F := data sem n hA hp P
  let b := CanonicalRecursiveInventory.encode sem (n + 1) hpr ht
  have hb : ∀ d, min (b.val d) (CanonicalPairedInverse.grid (n + 4) B) =
      min (a.val d) (CanonicalPairedInverse.grid (n + 4) B) :=
    CanonicalPairedProfiles.normalize_cap (Cell D) (n + 4) a.property.2 hag
  have hgrid : CanonicalPairedInverse.grid (n + 4) B ∈
      CanonicalRecursiveSuccessorRows.grid (D := D) n :=
    PairedSlotComparison.sourceGrid_endpoint hB
  have hsource := source_agreement_all sem n hA hp P
    b a hgrid hb
  obtain ⟨κ, hw, hread, hfix, hreach, _⟩ :=
    CanonicalPairedInverse.exists_supported_inverse a.property.2 ht hag
  have hfixGrid : ∀ z ∈ CanonicalRecursiveSuccessorRows.grid (D := D) n,
      z < CanonicalPairedInverse.grid (n + 4) B → κ z = z := by
    classical
    intro z hz hzB
    rcases Finset.mem_insert.mp hz with rfl | hz
    · exact hw.bot
    · obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp hz
      apply hfix b
      by_contra hn
      have hBn : B ≤ b := Nat.le_of_not_gt hn
      have he : CanonicalPairedInverse.grid (n + 4) B ≤
          CanonicalPairedInverse.grid (n + 4) b :=
        ofOrd_le_ofOrd.mpr (add_le_add (by gcongr) le_rfl)
      exact (not_le_of_gt hzB) he
  have hfixBoundary : ∀ d, a.val d < CanonicalPairedInverse.grid (n + 4) B →
      κ (a.val d) = a.val d := by
    intro d hd
    have hba : a.val d = b.val d := eq_of_cap_eq_lt (hb d).symm hd
    have hpa : a.val d = p d := eq_of_cap_eq_lt (hag d) hd
    calc
      κ (a.val d) = κ (b.val d) := congrArg κ hba
      _ = p d := hread d
      _ = a.val d := hpa.symm
  have hguard : CanonicalPairedInverse.grid (n + 4) B ≤ gTop (n + 4) (n + 4) := by
    rw [gTop_of_le le_rfl]
    exact le_top
  have hcaps := OrbitPrefixSupport.decode_agree hw (grid_visible (n + 4) B) hguard hreach
    hfixGrid hfixBoundary (source_supported sem n hA hp P a)
    hsource
  have hpos : CanonicalPairedInverse.grid (n + 4) B ≠ ⊥ := ofOrd_ne_bot _
  have hwhole := SharpWitnessComposition.map_respects_of_positive_cap_agreement
    (F.profile_respects (controller sem n hA b))
    (F.profile_respects (controller sem n hA a))
    (fun d => d.2.2) (SharpWitnessComposition.boundedMap_of_witness hw)
    hpos (fun d => hcaps d.1)
  refine ⟨fun d => κ (source sem n hA hp P b d),
    hwhole, ?_, hcaps⟩
  intro d
  dsimp only
  rw [source_boundary]
  exact hread d

end
end VaughtConjecture.Knight.CanonicalRecursivePrefix

end

end _Consolidated_030

-- Source: VaughtConjecture.Knight.CanonicalRecursiveRestoration
section _Consolidated_031

/-! # Predecessor-powered restoration on the actual recursive successor

The predecessor supplies the lower lift through exact occurrence and row
transport. The lower ambient is constructed, not supplied. Arbitrary distinct
lower labels, including top and upper-invisible values, remain literal.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveRestoration
open Transform Value ExtOrd CoatomBoundaryExtension AmalgamationPlan
open CanonicalRecursiveSuccessorRows
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (n : ℕ) (hA : n + 4 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
variable (P : CanonicalRecursiveContract.State sem n (Nat.le_of_succ_le hA))
abbrev LowerBountiful :=
  (GradeCutBoundary.rows (predecessor sem n hA) (n + 3) P.rows).IsBountiful
variable (hb : LowerBountiful sem n hA P) {C : Finset ι}
variable (hC : C ∈ D.plan) (hCc : n + 3 ≤ C.card)

include hb hC hCc in
theorem lower_clause : CappedLift (rows sem n hA hp P)
    (show GradedLe (C, n + 3) (A, n + 3) from ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) := by
  apply CanonicalRecursiveLifting.lower_lift sem n hA hp P _ le_rfl
  apply (GradeCutLifting.lift_iff P.rows (n + 3) _ le_rfl).mp
  apply lift_of_bountiful hb
  · change (C, n + 3) ∈ Plan.gradedPlan (predecessor sem n hA).plan
    rw [CanonicalRecursiveBoundaryTransport.plan_eq]
    exact Plan.mem_gradedPlan.mpr ⟨hC, by omega, hCc⟩
  · change (A, n + 3) ∈ Plan.gradedPlan (predecessor sem n hA).plan
    rw [CanonicalRecursiveBoundaryTransport.plan_eq]
    exact Plan.mem_gradedPlan.mpr ⟨D.isPlan.domain_mem, by omega, Nat.le_of_succ_le hA⟩

include hb hC hCc in
/-- Restore a constructed owner-capped lift. The capped lift is an internal
input to this composition lemma, not an assumed public active-branch result. -/
theorem restore
    {p : (carrier sem n hA).below (C, n + 4) → ExtOrd}
    (hpr : RespectsSemanticsBelow (rows sem n hA hp P) (C, n + 4) p)
    {u q : (carrier sem n hA).below (A, n + 4) → ExtOrd}
    (hu : RespectsSemanticsBelow (rows sem n hA hp P) (A, n + 4) u)
    {M γ : ExtOrd} (hM : SelfVis (n + 4) M) (hγM : γ ≤ M)
    (hread : ∀ e, u (CellScheme.below.mono
      (show GradedLe (C, n + 4) (A, n + 4) from ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e) =
        min (p e) M)
    (hhigh : ∀ e : (carrier sem n hA).below (C, n + 4),
      (carrier sem n hA).grade e.1 = n + 4 → p e ≤ M)
    (hcap : ∀ d, min (u d) γ = min (q d) γ) :
    ∃ r : (carrier sem n hA).below (A, n + 4) → ExtOrd,
      RespectsSemanticsBelow (rows sem n hA hp P) (A, n + 4) r ∧
      (∀ e, r (CellScheme.below.mono
        (show GradedLe (C, n + 4) (A, n + 4) from ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e) =
          p e) ∧
      (∀ d, min (r d) γ = min (q d) γ) ∧
      ∀ d, n + 3 < (carrier sem n hA).grade d.1 → r d ≤ M := by
  obtain ⟨r, hr, hrlit, hrM, hrbound⟩ := SingleFaceTailRestoration.exists_restore
    (rows sem n hA hp P) (D.isPlan.subset_of_mem hC)
    (lower_clause sem n hA hp P hb hC hCc) hpr hu hM hread hhigh
  exact ⟨r, hr, hrlit, fun d =>
    (GradeTailRestoration.cap_below (hrM d) hγM).trans (hcap d), hrbound⟩

include hb hC hCc in
/-- Complete inactive branch, uniformly in the successor grade. No serving
controller, completion, or lawful lower ambient is an input. -/
theorem inactive
    {p : (carrier sem n hA).below (C, n + 4) → ExtOrd}
    (hpr : RespectsSemanticsBelow (rows sem n hA hp P) (C, n + 4) p)
    {q : (carrier sem n hA).below (A, n + 4) → ExtOrd}
    (hqr : RespectsSemanticsBelow (rows sem n hA hp P) (A, n + 4) q)
    {γ : ExtOrd} (hγ : SelfVis (n + 4) γ)
    (hag : ∀ e, min (q (CellScheme.below.mono
      (show GradedLe (C, n + 4) (A, n + 4) from ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e)) γ =
        min (p e) γ)
    (hhigh : ∀ e : (carrier sem n hA).below (C, n + 4),
      (carrier sem n hA).grade e.1 = n + 4 → p e ≤ γ) :
    ∃ r : (carrier sem n hA).below (A, n + 4) → ExtOrd,
      RespectsSemanticsBelow (rows sem n hA hp P) (A, n + 4) r ∧
      (∀ d, min (r d) γ = min (q d) γ) ∧
      ∀ e, r (CellScheme.below.mono
        (show GradedLe (C, n + 4) (A, n + 4) from ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e) =
          p e :=
  SingleFaceTailRestoration.exists_inactive (rows sem n hA hp P) (D.isPlan.subset_of_mem hC)
    (lower_clause sem n hA hp P hb hC hCc) hpr hqr hγ hag hhigh

end
end VaughtConjecture.Knight.CanonicalRecursiveRestoration

end

end _Consolidated_031

-- Source: VaughtConjecture.Knight.CanonicalRecursiveTopSections
section _Consolidated_032

/-! # Literal-top boundary sections on the constructed recursive carrier

Finite outer coding gives a proper source profile; decoding recovers every
current old-boundary coordinate literally. No lower lifting or output
bountifulness is assumed. Future old fields outside the target are not part
of this prescription.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveTopSections
open Transform Value ExtOrd CanonicalRecursiveContract
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hp : ∀ d : Cell D, D.scope d ≠ A)
variable (n : ℕ) (hA : n + 3 ≤ A.card)

def boundaryTarget (d : D.below (A, n + 3)) : (carrier sem n hA).below (A, n + 3) :=
  ⟨boundary sem n hA d.1, by
    rw [CanonicalRecursiveInventory.boundary_cell]
    exact d.2⟩

/-- Arbitrary lawful current boundary values, including literal top, extend
through every recursive controller. This is section supply, not cap lifting. -/
theorem exists_section {p : D.below (A, n + 3) → ExtOrd}
    (hpr : RespectsSemanticsBelow sem (A, n + 3) p) :
    ∃ r : (carrier sem n hA).below (A, n + 3) → ExtOrd,
      RespectsSemanticsBelow (CanonicalRecursiveSemantics.rows sem hp n hA) (A, n + 3) r ∧
      ∀ d, r (boundaryTarget sem n hA d) = p d := by
  classical
  obtain ⟨S, u, hu, _, hcode, hdecode⟩ := hpr.exists_coded_representative
    (fun d => d.2.2) (le_refl (Nat.card (D.below (A, n + 3))))
  let v : Cell D → ExtOrd := fun d => if hd : D.grade d ≤ n + 3 then
    u ⟨d, D.isPlan.subset_of_mem (D.scope_mem_plan d), hd⟩ else ⊥
  have hv (d : D.below (A, n + 3)) : v d.1 = u d := dite_eq_left d.2.2
  have hvr : RespectsSemanticsBelow sem (A, n + 3) (fun d => v d.1) := by
    simpa only [hv] using hu
  have hvt (d : Cell D) : v d ≠ ⊤ := by
    dsimp only [v]
    split_ifs with hd
    · rcases mem_codedAlphabet_iff.mp
        (hcode ⟨d, D.isPlan.subset_of_mem (D.scope_mem_plan d), hd⟩) with
        hb | ⟨b, i, _, _, he⟩
      · exact hb.trans_ne bot_ne_top
      · exact he.trans_ne (ofOrd_ne_top _)
    · exact bot_ne_top
  let T := CanonicalRecursiveSemantics.state sem hp n hA
  let w := T.sectionOf le_rfl hvr hvt ∅ ⊤
  have hw : RespectsSemanticsBelow T.rows (A, n + 3) (fun d => w d.1) :=
    T.section_lawful le_rfl hvr hvt (by simp) (extVisibilityReplace_top _ _)
  refine ⟨fun d => canonicalDecoder S (n + 3) (w d.1),
    hw.decoded S (fun d => d.2.2), ?_⟩
  intro d
  have hr := T.section_boundary le_rfl hvr hvt (G := ∅) (by simp)
    (extVisibilityReplace_top (n + 3) (n + 3)) d.1
  change canonicalDecoder S (n + 3) (w (boundary sem n hA d.1)) = p d
  exact (congrArg (canonicalDecoder S (n + 3)) (hr.trans (hv d))).trans (hdecode d)

end
end VaughtConjecture.Knight.CanonicalRecursiveTopSections

end

end _Consolidated_032

-- Source: VaughtConjecture.Knight.CanonicalSeedCoding
section _Consolidated_033

/-! # Coding of the actual retained canonical seed pair

Every long old row is transported literally. New values are coded because
their boundary fields and supported grid/orbit values are coded.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalSeedCoding
open Transform Value ExtOrd SourcePrefixRows SourcePrefixLayer CanonicalCodingSupport
open PairedSlotComparison
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

theorem fieldLayer (sem : Semantics D) (j : ℕ) (X : Type*) [Fintype X]
    (occ : Cell D → X) (hj : 0 < j) (hA : j ≤ A.card)
    (hp : ∀ d : Cell D, D.scope d ≠ A) (hg : ∀ d : Cell D, D.grade d ≤ j)
    (hc : sem.IsCoded) : (CanonicalFieldLayer.rows sem j X occ hj hA hp hg).IsCoded := by
  apply layer D _ j hj hA (SeparatedSourceLayerCarrier.separated_of_proper D j hp)
    sem _ hc (CanonicalFieldLayer.inherited_row sem j X occ hj hA hp hg)
  intro q d
  let F := CanonicalFieldLayer.data sem j X occ hj hA hp hg
  change IsCodedLabel j (F.rows.E (CanonicalFieldLayer.controller sem j X occ hj hA q).1 d)
  rw [F.row_new (CanonicalFieldLayer.controller sem j X occ hj hA q) d]
  by_cases hd : (CanonicalFieldLayer.scheme sem j X occ hj hA).cell d.1 = (A, j)
  · rw [show d.1 = (⟨d.1, hd⟩ : Controller _ j).1 from rfl, F.profile_new]
    exact grid j _ (cut_mem (sourceGrid_bot _ _) _ _)
  · obtain ⟨x, hx⟩ := SourceLayerCarrier.old_occurrence D
      (CanonicalFieldLayer.Profile sem j X occ) j hj hA d.1 hd
    change IsCodedLabel j (CanonicalFieldLayer.source sem j X occ hj hA hp hg q d.1)
    rw [hx, CanonicalFieldLayer.source_old]
    exact field sem j occ q (occ x)

theorem cutLayer (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hA : j ≤ A.card)
    (hp : ∀ d : Cell D, D.scope d ≠ A) (hc : sem.IsCoded) :
    (CanonicalGradeCutSections.rows sem j hj hA hp).IsCoded := by
  let Q := CanonicalGradeCutSections.Profiles sem j
  have low := fieldLayer (GradeCutBoundary.rows D j sem) j (Cell D)
    (GradeCutBoundary.toCell D j) hj hA (GradeCutBoundary.proper D j hp)
    (GradeCutBoundary.grade_bound D j) (gradeCut sem j hc)
  apply layer D Q j hj hA (SeparatedSourceLayerCarrier.separated_of_proper D j hp)
    sem _ hc (CanonicalGradeCutSections.old_row sem j hj hA hp)
  intro q d
  rw [CanonicalGradeCutSections.rows, GradeCutLayerRows.rows_toCell]
  change IsCodedLabel j ((CanonicalGradeCutSections.lowerRows sem j hj hA hp).E
    (SourceLayerCarrier.toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inr q)) _)
  have he : (CanonicalGradeCutSections.lower sem j hj hA).grade
      (SourceLayerCarrier.toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inr q)) = j :=
    congrArg Prod.snd (SourceLayerCarrier.cell_toCell _ _ _ _ _ (.inr q))
  apply at_grade he
  exact low (SourceLayerCarrier.toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inr q)) _

theorem mixed (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hjA : j ≤ A.card)
    (hp : ∀ d : Cell D, D.scope d ≠ A) (k : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ k)
    (hk : 0 < k) (hkA : k ≤ A.card) (hjk : j < k) (hc : sem.IsCoded) :
    (CanonicalMixedGradeLayers.rows sem j hj hjA hp k hg hk hkA hjk).IsCoded := by
  apply layer (CanonicalMixedGradeLayers.lowerScheme sem j hj hjA) _ k hk hkA
    (CanonicalMixedGradeLayers.lower_separated sem j hj hjA hp k hjk)
    (CanonicalMixedGradeLayers.lowerSem sem j hj hjA hp) _
    (cutLayer sem j hj hjA hp hc)
    (CanonicalMixedGradeLayers.inherited_row sem j hj hjA hp k hg hk hkA hjk)
  intro q d
  let F := CanonicalMixedGradeLayers.data sem j hj hjA hp k hg hk hkA hjk
  change IsCodedLabel k
    (F.rows.E (CanonicalMixedGradeLayers.controller sem j hj hjA k hk hkA q).1 d)
  rw [F.row_new (CanonicalMixedGradeLayers.controller sem j hj hjA k hk hkA q) d]
  apply supported (fun _ hh => grid k _ hh) (field sem k id q)
  exact CanonicalMixedGradeLayers.source_supported sem j hj hjA hp k hg hk hkA hjk q d.1

theorem pairSplice (D : CellScheme A) (Q R : Type*) [Fintype Q] [Fintype R]
    (j k : ℕ) (hj : 0 < j) (hjA : j ≤ A.card) (hk : 0 < k) (hkA : k ≤ A.card)
    (hp : ∀ d : Cell D, D.scope d ≠ A) (hjk : j ≤ k)
    (sem : Semantics D) (low : Semantics (GradeCutPairCarrier.small D Q R j k hj hjA hk hkA))
    (hc : sem.IsCoded) (hl : low.IsCoded) :
    (GradeCutPairRows.rows D Q R j k hj hjA hk hkA hp hjk sem low).IsCoded := by
  intro c d
  obtain ⟨x, rfl⟩ := (GradeCutPairCarrier.occEquiv D Q R j k hj hjA hk hkA).surjective c
  change IsCodedLabel ((GradeCutPairCarrier.enlarged D Q R j k hj hjA hk hkA).grade
    (GradeCutPairCarrier.cell D Q R j k hj hjA hk hkA x))
    ((GradeCutPairRows.rows D Q R j k hj hjA hk hkA hp hjk sem low).E
      (GradeCutPairCarrier.cell D Q R j k hj hjA hk hkA x) d)
  apply at_grade (congrArg Prod.snd
    (GradeCutPairCarrier.cell_idx D Q R j k hj hjA hk hkA x)).symm
  rw [GradeCutPairRows.rows_cell D Q R j k hj hjA hk hkA hp hjk sem low x d]
  rcases x with (c | q) | r
  · exact hc c _
  · exact at_grade (congrArg Prod.snd (GradeCutPairCarrier.cell_idx
      (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA (.inl (.inr q)))) (hl _ _)
  · exact at_grade (congrArg Prod.snd (GradeCutPairCarrier.cell_idx
      (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA (.inr r))) (hl _ _)

theorem pair (sem : Semantics D) (hA : 2 ≤ A.card)
    (hp : ∀ d : Cell D, D.scope d ≠ A) (hc : sem.IsCoded) :
    (CanonicalPairLocalSections.semantics sem hA hp).IsCoded := by
  apply pairSplice D _ _ 1 2 (by decide) _ (by decide) hA hp (by decide) sem _ hc
  exact mixed (GradeCutBoundary.rows D 2 sem) 1 (by decide) _
    (GradeCutBoundary.proper D 2 hp) 2 (GradeCutBoundary.grade_bound D 2)
    (by decide) hA (by decide) (gradeCut sem 2 hc)

end
end VaughtConjecture.Knight.CanonicalSeedCoding

end

end _Consolidated_033

-- Source: VaughtConjecture.Knight.CanonicalOneCoatom
section _Consolidated_034

/-! # The small grade-one coatom seed, at every original cap

The catalogue and rows are the existing canonical field layer. Old legal-face
lifts supply the boundary; no lift or completion of the output is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalOneCoatom
open Transform Value ExtOrd CoatomBoundaryExtension AmalgamationPlan
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 1 ≤ A.card)
  (hp : ∀ d : Cell D, D.scope d ≠ A) (hg : ∀ d : Cell D, D.grade d ≤ 1)
abbrev scheme := CanonicalFieldLayer.scheme sem 1 (Cell D) id (by decide) hA
abbrev rows := CanonicalFieldLayer.rows sem 1 (Cell D) id (by decide) hA hp hg
abbrev old := CanonicalFieldLayer.old sem 1 (Cell D) id (by decide) hA
abbrev equiv (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) :=
  GradeCutLayerCarrier.properEquiv D (CanonicalFieldLayer.Profile sem 1 (Cell D) id)
    1 (by decide) hA J hJ

theorem respects_iff (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) (p : D.below J → ExtOrd) :
    RespectsSemanticsBelow sem J p ↔
      RespectsSemanticsBelow (rows sem hA hp hg) J (p ∘ (equiv sem hA J hJ).symm) := by
  apply respects_iff_of_equiv (equiv sem hA J hJ)
    (fun d => (congrArg Prod.snd (SourceLayerCarrier.cell_toCell D _ 1 (by decide) hA
      (.inl d.1))).symm) (fun d e => ?_) (fun c d _ => ?_) p
  · change (D.cell d.1).1 ⊆ (D.cell e.1).1 ↔
      ((scheme sem hA).cell (old sem hA d.1)).1 ⊆ ((scheme sem hA).cell (old sem hA e.1)).1
    simp only [old, CanonicalFieldLayer.old, SourceLayerCarrier.cell_toCell,
      SourceLayerCarrier.index]
  · exact (CanonicalFieldLayer.inherited_row sem 1 (Cell D) id (by decide) hA hp hg c.1 d).symm

theorem pullback {J : Finset ι × ℕ} (hJ : ¬ A ⊆ J.1)
    {q : (scheme sem hA).below J → ExtOrd} (hq : RespectsSemanticsBelow (rows sem hA hp hg) J q) :
    RespectsSemanticsBelow sem J (q ∘ equiv sem hA J hJ) := by
  apply (respects_iff sem hA hp hg J hJ _).mpr
  simpa only [Function.comp_def, Equiv.apply_symm_apply] using hq

theorem proper_lift {I J : Finset ι × ℕ} (h : GradedLe I J) (hJ : ¬ A ⊆ J.1)
    (hl : CappedLift sem h) : CappedLift (rows sem hA hp hg) h := by
  intro p q γ hpr hqr hγ hag
  have hI : ¬ A ⊆ I.1 := fun hi => hJ (hi.trans h.1)
  let eI := equiv sem hA I hI
  let eJ := equiv sem hA J hJ
  have hm (d : D.below I) : eJ (CellScheme.below.mono h d) =
      CellScheme.below.mono h (eI d) := rfl
  obtain ⟨r, hr, hc, he⟩ := hl (p ∘ eI) (q ∘ eJ) γ
    (pullback sem hA hp hg hI hpr) (pullback sem hA hp hg hJ hqr) hγ (fun d => hag (eI d))
  refine ⟨r ∘ eJ.symm, (respects_iff sem hA hp hg J hJ r).mp hr, ?_, ?_⟩
  · intro d
    simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hc (eJ.symm d)
  · intro d
    have hd : eJ.symm (CellScheme.below.mono h d) = CellScheme.below.mono h (eI.symm d) := by
      apply eJ.injective
      rw [Equiv.apply_symm_apply, hm, Equiv.apply_symm_apply]
    rw [Function.comp_apply, hd, he]
    exact congrArg p (eI.apply_symm_apply d)

/-- Literal tops are decoded from proper representatives, not inserted into the catalogue. -/
theorem exists_whole {p : Cell D → ExtOrd} (hpr : RespectsSemantics sem p) :
    ∃ r : Cell (scheme sem hA) → ExtOrd, RespectsSemantics (rows sem hA hp hg) r ∧
      ∀ d, r (old sem hA d) = p d := by
  let all (d : Cell D) : D.below (A, 1) :=
    ⟨d, D.isPlan.subset_of_mem (D.scope_mem_plan d), hg d⟩
  obtain ⟨S, u, hu, _, hcode, hdecode⟩ :=
    (hpr.toBelow (A, 1)).exists_coded_representative (fun d => hg d.1)
      (le_refl (Nat.card (D.below (A, 1))))
  let v : Cell D → ExtOrd := fun d => u (all d)
  have hv : RespectsSemantics sem (v ∘ id) := hu.toRespects (fun d => (all d).2)
  have ht (d : Cell D) : v d ≠ ⊤ := by
    rcases mem_codedAlphabet_iff.mp (hcode (all d)) with hb | ⟨b, i, _, _, he⟩
    · exact hb.trans_ne bot_ne_top
    · exact he.trans_ne (ofOrd_ne_top _)
  let s := CanonicalFieldLayer.sectionOf sem 1 (Cell D) id (by decide) hA hp hg hv ht ∅ ⊤
  have hs := CanonicalFieldLayer.section_lawful sem 1 (Cell D) id (by decide) hA hp hg hv ht
    (G := ∅) (by simp) (extVisibilityReplace_top 1 1)
  let all' (d : Cell (scheme sem hA)) : (scheme sem hA).below (A, 1) :=
    ⟨d, (scheme sem hA).isPlan.subset_of_mem ((scheme sem hA).scope_mem_plan d),
      (CanonicalFieldLayer.data sem 1 (Cell D) id (by decide) hA hp hg).max_grade d⟩
  have hd := (hs.toBelow (A, 1)).decoded S (fun d => d.2.2)
  refine ⟨fun d => canonicalDecoder S 1 (s d), hd.toRespects (fun d => (all' d).2), ?_⟩
  intro d
  exact (congrArg (canonicalDecoder S 1)
    (CanonicalFieldLayer.section_old sem 1 (Cell D) id (by decide) hA hp hg hv ht
      (G := ∅) (by simp) (extVisibilityReplace_top 1 1) d)).trans (hdecode (all d))

variable (hold : CanonicalCoatomBountiful.OldLifts sem) {L R : Finset ι}
variable (hL : L ∈ D.plan) (hR : R ∈ D.plan) (hLA : L ≠ A) (hRA : R ≠ A)
  (hLc : 1 ≤ L.card) (hRc : 1 ≤ R.card) (hO : L ∩ R ∈ D.plan)
  (hcover : ∀ C ∈ D.plan, C ≠ A → C ⊆ L ∨ C ⊆ R)
  (hcomplete : ∀ C ∈ D.plan, C ≠ A → 1 ≤ C.card → ∃ d, D.cell d = (C, 1))

include hold hL hR hLA hRA hLc hRc hO hcover hcomplete in
theorem full_left {C : Finset ι} (hC : C ∈ D.plan) (hCA : C ≠ A) (hCc : 1 ≤ C.card)
    (hCL : C ⊆ L) : CappedLift (rows sem hA hp hg)
      (show GradedLe (C, 1) (A, 1) from ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) := by
  let h : GradedLe (C, 1) (A, 1) := ⟨D.isPlan.subset_of_mem hC, le_rfl⟩
  have hn : ¬ A ⊆ C := fun hh => hCA (Finset.Subset.antisymm h.1 hh)
  have cover (d : Cell D) : GradedLe (D.cell d) (L, 1) ∨ GradedLe (D.cell d) (R, 1) :=
    (hcover _ (D.scope_mem_plan d) (hp d)).imp (fun hh => ⟨hh, hg d⟩) (fun hh => ⟨hh, hg d⟩)
  have hl : CappedLift sem (show GradedLe (C, 1) (L, 1) from ⟨hCL, le_rfl⟩) :=
    hold (C, 1) (L, 1) (Plan.mem_gradedPlan.mpr ⟨hC, (by decide : 0 < 1), hCc⟩)
      (Plan.mem_gradedPlan.mpr ⟨hL, (by decide : 0 < 1), hLc⟩) hLA ⟨hCL, le_rfl⟩
  have hr : CappedLift sem (target_le_right (U := (L, 1)) (V := (R, 1))) := by
    by_cases hne : (L ∩ R).Nonempty
    · exact hold _ _ (target_mem_gradedPlan hO (by decide : 0 < 1) (by decide : 0 < 1) hne)
        (Plan.mem_gradedPlan.mpr ⟨hR, (by decide : 0 < 1), hRc⟩) hRA target_le_right
    · let := target_empty (D := D) (U := (L, 1)) (V := (R, 1))
        (Finset.not_nonempty_iff_eq_empty.mp hne)
      exact lift_empty target_le_right
  intro p q γ hpr hqr hγ hag
  let e := equiv sem hA (C, 1) hn
  have hpr' := pullback sem hA hp hg hn hpr
  have inter (d : Cell D) (hl : GradedLe (D.cell d) (L, 1))
      (hr : GradedLe (D.cell d) (R, 1)) := (below_target_iff d).mpr ⟨hl, hr⟩
  by_cases hb : γ = ⊥
  · obtain ⟨b, hread⟩ := section_left (show GradedLe (C, 1) (L, 1) from ⟨hCL, le_rfl⟩)
      target_le_left target_le_right inter hl hr (p ∘ e) hpr'
    obtain ⟨r, hrr, he⟩ := exists_whole sem hA hp hg (b.whole_respects cover)
    refine ⟨fun d => r d.1, hrr.toBelow (A, 1), fun _ => by simp only [hb, min_bot_right], ?_⟩
    intro d
    obtain ⟨a, rfl⟩ := e.surjective d
    exact (he a.1).trans (hread a)
  · obtain ⟨c, hc⟩ := hcomplete C hC hCA hCc
    have hf : ∃ c : D.below (C, 1), D.cell c.1 = (C, 1) :=
      ⟨⟨c, by rw [hc]; exact GradedLe.refl _⟩, hc⟩
    obtain ⟨r, hrr, he, hcap⟩ := CanonicalGradeOneLift.exists_positive_lift
      sem (Cell D) id hA hp hg Function.injective_id hf hpr' hqr hγ hb
      (fun d => (hag (e d)).symm) cover ⟨hCL, le_rfl⟩ target_le_left target_le_right
      inter hl hr le_rfl le_rfl
    refine ⟨r, hrr, hcap, ?_⟩
    intro d
    obtain ⟨a, rfl⟩ := e.surjective d
    exact he a

include hold hL hR hLA hRA hLc hRc hO hcover hcomplete in
theorem bountiful : (rows sem hA hp hg).IsBountiful := by
  apply EffectiveGradeLifting.bountiful_of_bounded_same_grade
    (CanonicalFieldLayer.data sem 1 (Cell D) id (by decide) hA hp hg).max_grade (by decide : 0 < 1)
  intro C B j hC hB hj hCB
  have hj1 : j = 1 := by have := (Plan.mem_gradedPlan.mp hC).2.1; omega
  subst j
  by_cases hBA : B = A
  · subst B
    by_cases hCA : C = A
    · subst C; exact lift_refl
    have hc := Plan.mem_gradedPlan.mp hC
    rcases hcover C hc.1 hCA with hl | hr
    · exact full_left sem hA hp hg hold hL hR hLA hRA hLc hRc hO hcover hcomplete hc.1 hCA hc.2.2 hl
    · exact full_left sem hA hp hg hold hR hL hRA hLA hRc hLc
        (Finset.inter_comm L R ▸ hO) (fun C hC hCA => (hcover C hC hCA).symm)
        hcomplete hc.1 hCA hc.2.2 hr
  · exact proper_lift sem hA hp hg (I := (C, 1)) (J := (B, 1)) ⟨hCB, le_rfl⟩
      (fun hh => hBA (Finset.Subset.antisymm
        (D.isPlan.subset_of_mem (Plan.mem_gradedPlan.mp hB).1) hh))
      (hold _ _ hC hB hBA ⟨hCB, le_rfl⟩)

end
end VaughtConjecture.Knight.CanonicalOneCoatom

end

end _Consolidated_034

-- Source: VaughtConjecture.Knight.CanonicalSeedLifting
section _Consolidated_035

/-! # Recursive lifting: inherited targets and vertical pasting

Inherited lifting is transported by actual row and occurrence equations, not
catalogue equivalence. Vertical pasting retains the original upper-visible
cap and requires no bountifulness of the new output.
The active new-grade proper-face lift is not asserted here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalSeedLifting
open Transform Value ExtOrd CoatomBoundaryExtension
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 3 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
open CanonicalRecursiveSeedRows CanonicalRecursiveSeedSections

/-- Every target omitting the new controller index transports its full
single-face lifting clause from the actual predecessor semantics. -/
theorem inherited_lift {I J : Finset ι × ℕ} (h : GradedLe I J)
    (hJ : ¬ GradedLe (A, 3) J) (hb : CappedLift (predecessorRows sem hA hp) h) :
    CappedLift (rows sem hA hp) h := by
  intro p q γ hpr hqr hγ hag
  have hI : ¬ GradedLe (A, 3) I := fun hi => hJ (hi.trans h)
  let eI := equiv sem hA I hI
  let eJ := equiv sem hA J hJ
  have pull (B : Finset ι × ℕ) (hB : ¬ GradedLe (A, 3) B)
      (u : (carrier sem hA).below B → ExtOrd)
      (hu : RespectsSemanticsBelow (rows sem hA hp) B u) :
      RespectsSemanticsBelow (predecessorRows sem hA hp) B (u ∘ equiv sem hA B hB) := by
    apply (respects_iff sem hA hp B hB _).mpr
    simpa only [Function.comp_def, Equiv.apply_symm_apply] using hu
  have hm (d : (predecessor sem hA).below I) :
      eJ (CellScheme.below.mono h d) = CellScheme.below.mono h (eI d) := rfl
  obtain ⟨r, hr, hcap, hread⟩ := hb (p ∘ eI) (q ∘ eJ) γ
    (pull I hI p hpr) (pull J hJ q hqr) hγ (fun d => hag (eI d))
  refine ⟨r ∘ eJ.symm, (respects_iff sem hA hp J hJ r).mp hr,
    fun d => ?_, fun d => ?_⟩
  · simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hcap (eJ.symm d)
  · have hd : eJ.symm (CellScheme.below.mono h d) =
        CellScheme.below.mono h (eI.symm d) := by
      apply eJ.injective
      rw [Equiv.apply_symm_apply, hm, Equiv.apply_symm_apply]
    rw [Function.comp_apply, hd, hread]
    exact congrArg p (eI.apply_symm_apply d)

theorem lower_lift {I J : Finset ι × ℕ} (h : GradedLe I J) (hJ : J.2 ≤ 2)
    (hb : CappedLift (predecessorRows sem hA hp) h) : CappedLift (rows sem hA hp) h :=
  inherited_lift sem hA hp h (fun he => by have := he.2; omega) hb

/-- Vertical lifting uses the fixed rows at the original upper-visible cap;
it does not demand positive upward continuation of every lower state. -/
theorem same_scope_lift {B : Finset ι} {i j : ℕ} (h : GradedLe (B, i) (B, j)) :
    CappedLift (rows sem hA hp) h := bountiful_same_scope _ h

/-- Actual lower-pair bountifulness comes from the banked two-grade theorem
through its proved row transport, not from a catalogue identification. -/
theorem predecessor_bountiful (hold : CanonicalCoatomBountiful.OldLifts sem)
    {L R : Finset ι} (hL : L ∈ D.plan) (hR : R ∈ D.plan)
    (hLA : L ≠ A) (hRA : R ≠ A) (hLc : 2 ≤ L.card) (hRc : 2 ≤ R.card)
    (hO : L ∩ R ∈ D.plan)
    (hcover : ∀ C ∈ D.plan, C ≠ A → C ⊆ L ∨ C ⊆ R)
    (hcomplete : ∀ C ∈ D.plan, C ≠ A → ∀ i, 0 < i → i ≤ C.card → i ≤ 2 →
      ∃ d : Cell D, D.cell d = (C, i)) :
    (GradeCutBoundary.rows (predecessor sem hA) 2 (predecessorRows sem hA hp)).IsBountiful := by
  apply EffectiveGradeLifting.bountiful_of_bounded_same_grade
    (GradeCutBoundary.grade_bound (predecessor sem hA) 2) (by decide)
  intro C B i hC hB hi hCB
  apply (GradeCutLifting.lift_iff (predecessorRows sem hA hp) 2 _ hi).mpr
  exact CanonicalPairLowerLifting.lower_lift sem hp (two_le hA)
    hold hL hR hLA hRA hLc hRc hO hcover hcomplete hC hB ⟨hCB, le_rfl⟩ hi

end
end VaughtConjecture.Knight.CanonicalSeedLifting

end

end _Consolidated_035

-- Source: VaughtConjecture.Knight.CanonicalSeedPrefix
section _Consolidated_036

/-! # Supported source-prefix completion on the recursive seed

The proper old-boundary repair is normalized and decoded by a constructed
supported inverse. Every seed controller and every retained old occurrence
keeps its source-grid cap. Lawfulness concerns the actual current lower domain;
retained proper owners above it are not incorrectly assumed to have low grade.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalSeedPrefix
open Transform Value ExtOrd SourcePrefixRows CanonicalRecursiveSeedRows
open CanonicalPairedInverse PairedSlotEncoding
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 3 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)

/-- The repair is an old-boundary input; its whole recursive extension,
supported inverse and all auxiliary source-cap equations are constructed. -/
theorem exists_section
    (a : Profile sem)
    {p : Cell D → ExtOrd}
    (hpr : RespectsSemanticsBelow sem (A, 3) (fun d => p d.1)) (ht : ∀ d, p d ≠ ⊤)
    {B : ℕ} (hB : B ≤ 2 * Fintype.card (Cell D) + 1)
    (hag : ∀ d, min (a.val d) (CanonicalPairedInverse.grid 3 B) =
      min (p d) (CanonicalPairedInverse.grid 3 B)) :
    ∃ r : Cell (carrier sem hA) → ExtOrd,
      RespectsSemanticsBelow (rows sem hA hp) (A, 3) (fun d => r d.1) ∧
      (∀ d, r (boundary sem hA d) = p d) ∧
      (∀ d, min (r d) (CanonicalPairedInverse.grid 3 B) =
        min (source sem hA hp a d) (CanonicalPairedInverse.grid 3 B)) := by
  let F := data sem hA hp
  let b := CanonicalRecursiveInventory.encode sem 0 hpr ht
  have hb : ∀ d, min (b.val d) (CanonicalPairedInverse.grid 3 B) =
      min (a.val d) (CanonicalPairedInverse.grid 3 B) :=
    CanonicalPairedProfiles.normalize_cap (Cell D) 3 a.property.2 hag
  have hgrid : CanonicalPairedInverse.grid 3 B ∈
      CanonicalRecursiveSeedRows.grid (D := D) :=
    PairedSlotComparison.sourceGrid_endpoint hB
  have hsource := source_agreement_all sem hA hp
    b a hgrid hb
  obtain ⟨κ, hw, hread, hfix, hreach, _⟩ :=
    CanonicalPairedInverse.exists_supported_inverse a.property.2 ht hag
  have hfixGrid : ∀ z ∈ CanonicalRecursiveSeedRows.grid (D := D),
      z < CanonicalPairedInverse.grid 3 B → κ z = z := by
    classical
    intro z hz hzB
    rcases Finset.mem_insert.mp hz with rfl | hz
    · exact hw.bot
    · obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp hz
      apply hfix b
      by_contra hn
      have hBn : B ≤ b := Nat.le_of_not_gt hn
      have he : CanonicalPairedInverse.grid 3 B ≤
          CanonicalPairedInverse.grid 3 b :=
        ofOrd_le_ofOrd.mpr (add_le_add (by gcongr) le_rfl)
      exact (not_le_of_gt hzB) he
  have hfixBoundary : ∀ d, a.val d < CanonicalPairedInverse.grid 3 B →
      κ (a.val d) = a.val d := by
    intro d hd
    have hba : a.val d = b.val d := eq_of_cap_eq_lt (hb d).symm hd
    have hpa : a.val d = p d := eq_of_cap_eq_lt (hag d) hd
    calc
      κ (a.val d) = κ (b.val d) := congrArg κ hba
      _ = p d := hread d
      _ = a.val d := hpa.symm
  have hguard : CanonicalPairedInverse.grid 3 B ≤ gTop 3 3 := by
    rw [gTop_of_le le_rfl]
    exact le_top
  have hcaps := OrbitPrefixSupport.decode_agree hw (grid_visible 3 B) hguard hreach
    hfixGrid hfixBoundary (source_supported sem hA hp a)
    hsource
  have hpos : CanonicalPairedInverse.grid 3 B ≠ ⊥ := ofOrd_ne_bot _
  have hwhole := SharpWitnessComposition.map_respects_of_positive_cap_agreement
    (F.profile_respects (controller sem hA b))
    (F.profile_respects (controller sem hA a))
    (fun d => d.2.2) (SharpWitnessComposition.boundedMap_of_witness hw)
    hpos (fun d => hcaps d.1)
  refine ⟨fun d => κ (source sem hA hp b d),
    hwhole, ?_, hcaps⟩
  intro d
  dsimp only
  rw [source_boundary]
  exact hread d

end
end VaughtConjecture.Knight.CanonicalSeedPrefix

end

end _Consolidated_036

-- Source: VaughtConjecture.Knight.CanonicalSeedRestoration
section _Consolidated_037

/-! # Predecessor-powered restoration on the actual recursive seed

The predecessor supplies the lower lift through exact occurrence and row
transport. The lower ambient is constructed, not supplied. Arbitrary distinct
lower labels, including top and upper-invisible values, remain literal.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalSeedRestoration
open Transform Value ExtOrd CoatomBoundaryExtension AmalgamationPlan
open CanonicalRecursiveSeedRows
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 3 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
abbrev LowerBountiful :=
  (GradeCutBoundary.rows (predecessor sem hA) 2 (predecessorRows sem hA hp)).IsBountiful
variable (hb : LowerBountiful sem hA hp) {C : Finset ι}
variable (hC : C ∈ D.plan) (hCc : 2 ≤ C.card)

include hb hC hCc in
theorem lower_clause : CappedLift (rows sem hA hp)
    (show GradedLe (C, 2) (A, 2) from ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) := by
  apply CanonicalSeedLifting.lower_lift sem hA hp _ le_rfl
  apply (GradeCutLifting.lift_iff (predecessorRows sem hA hp) 2 _ le_rfl).mp
  apply lift_of_bountiful hb
  · change (C, 2) ∈ Plan.gradedPlan D.plan
    exact Plan.mem_gradedPlan.mpr ⟨hC, (by decide : 0 < 2), hCc⟩
  · change (A, 2) ∈ Plan.gradedPlan D.plan
    exact Plan.mem_gradedPlan.mpr
      ⟨D.isPlan.domain_mem, (by decide : 0 < 2), Nat.le_of_succ_le hA⟩

include hb hC hCc in
/-- Restore a constructed owner-capped lift. The capped lift is an internal
input to this composition lemma, not an assumed public active-branch result. -/
theorem restore
    {p : (carrier sem hA).below (C, 3) → ExtOrd}
    (hpr : RespectsSemanticsBelow (rows sem hA hp) (C, 3) p)
    {u q : (carrier sem hA).below (A, 3) → ExtOrd}
    (hu : RespectsSemanticsBelow (rows sem hA hp) (A, 3) u)
    {M γ : ExtOrd} (hM : SelfVis 3 M) (hγM : γ ≤ M)
    (hread : ∀ e, u (CellScheme.below.mono
      (show GradedLe (C, 3) (A, 3) from ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e) =
        min (p e) M)
    (hhigh : ∀ e : (carrier sem hA).below (C, 3),
      (carrier sem hA).grade e.1 = 3 → p e ≤ M)
    (hcap : ∀ d, min (u d) γ = min (q d) γ) :
    ∃ r : (carrier sem hA).below (A, 3) → ExtOrd,
      RespectsSemanticsBelow (rows sem hA hp) (A, 3) r ∧
      (∀ e, r (CellScheme.below.mono
        (show GradedLe (C, 3) (A, 3) from ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e) =
          p e) ∧
      (∀ d, min (r d) γ = min (q d) γ) ∧
      ∀ d, 2 < (carrier sem hA).grade d.1 → r d ≤ M := by
  obtain ⟨r, hr, hrlit, hrM, hrbound⟩ := SingleFaceTailRestoration.exists_restore
    (rows sem hA hp) (D.isPlan.subset_of_mem hC)
    (lower_clause sem hA hp hb hC hCc) hpr hu hM hread hhigh
  exact ⟨r, hr, hrlit, fun d =>
    (GradeTailRestoration.cap_below (hrM d) hγM).trans (hcap d), hrbound⟩

include hb hC hCc in
/-- Complete inactive branch, uniformly in the successor grade. No serving
controller, completion, or lawful lower ambient is an input. -/
theorem inactive
    {p : (carrier sem hA).below (C, 3) → ExtOrd}
    (hpr : RespectsSemanticsBelow (rows sem hA hp) (C, 3) p)
    {q : (carrier sem hA).below (A, 3) → ExtOrd}
    (hqr : RespectsSemanticsBelow (rows sem hA hp) (A, 3) q)
    {γ : ExtOrd} (hγ : SelfVis 3 γ)
    (hag : ∀ e, min (q (CellScheme.below.mono
      (show GradedLe (C, 3) (A, 3) from ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e)) γ =
        min (p e) γ)
    (hhigh : ∀ e : (carrier sem hA).below (C, 3),
      (carrier sem hA).grade e.1 = 3 → p e ≤ γ) :
    ∃ r : (carrier sem hA).below (A, 3) → ExtOrd,
      RespectsSemanticsBelow (rows sem hA hp) (A, 3) r ∧
      (∀ d, min (r d) γ = min (q d) γ) ∧
      ∀ e, r (CellScheme.below.mono
        (show GradedLe (C, 3) (A, 3) from ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e) =
          p e :=
  SingleFaceTailRestoration.exists_inactive (rows sem hA hp) (D.isPlan.subset_of_mem hC)
    (lower_clause sem hA hp hb hC hCc) hpr hqr hγ hag hhigh

end
end VaughtConjecture.Knight.CanonicalSeedRestoration

end

end _Consolidated_037

-- Source: VaughtConjecture.Knight.MaximalFullLayer
section _Consolidated_038

/-! # A coded, active maximal full-scope apex

The mute-base transport follows the integration lane's `MuteFullLayer` proof.
The actual output is not mute: the high-grade source constructor gives its
apex literal top while retaining the entire old lawful display and all old rows.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.MaximalFullLayer
open Transform Value ExtOrd AmalgamationPlan SourceLayerCarrier
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} (D : CellScheme A)
  (sem : Semantics D) (K l : ℕ) (hK : ∀ d : Cell D, D.grade d ≤ K)
  (hKl : K < l) (hlA : l ≤ A.card)

abbrev positive : 0 < l := (Nat.zero_le K).trans_lt hKl
abbrev separated := HighLayerBountiful.separated D l K hK hKl
abbrev scheme := SourceLayerCarrier.scheme D Unit l (positive K l hKl) hlA
abbrev old (d : Cell D) := toCell D Unit l (positive K l hKl) hlA (.inl d)
abbrev apex : Cell (scheme D K l hKl hlA) :=
  toCell D Unit l (positive K l hKl) hlA (.inr ())
abbrev ownerEquiv := SeparatedSourceLayerCarrier.ownerEquiv D Unit l
  (positive K l hKl) hlA (separated D K l hK hKl)
abbrev base := SeparatedSourceLayerCarrier.base D Unit l
  (positive K l hKl) hlA (separated D K l hK hKl) sem

theorem old_index (d : Cell D) : (scheme D K l hKl hlA).cell (old D K l hKl hlA d) =
    D.cell d := cell_toCell _ _ _ _ _ _
theorem apex_index : (scheme D K l hKl hlA).cell (apex D K l hKl hlA) = (A, l) :=
  cell_toCell _ _ _ _ _ _

theorem inherited_row (c : Cell D) (d : D.below (D.cell c)) :
    (base D sem K l hK hKl hlA).E (old D K l hKl hlA c)
      (ownerEquiv D K l hK hKl hlA c d) = sem.E c d :=
  SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ c d

theorem consistent (hs : sem.IsConsistent) : (base D sem K l hK hKl hlA).IsConsistent := by
  intro c
  obtain ⟨x, rfl⟩ := (enumeration D Unit l (positive K l hKl) hlA).surjective c
  change RespectsSemanticsBelow (base D sem K l hK hKl hlA)
    ((scheme D K l hKl hlA).cell (toCell D Unit l (positive K l hKl) hlA x))
    ((base D sem K l hK hKl hlA).E (toCell D Unit l (positive K l hKl) hlA x))
  cases x with
  | inl c =>
    apply (SeparatedSourceLayerCarrier.base_respects_iff D Unit l
      (positive K l hKl) hlA (separated D K l hK hKl) sem c _).mpr
    have he : (base D sem K l hK hKl hlA).E (old D K l hKl hlA c) ∘
        ownerEquiv D K l hK hKl hlA c = sem.E c :=
      funext (inherited_row D sem K l hK hKl hlA c)
    rw [he]
    exact hs c
  | inr u =>
    have he : (base D sem K l hK hKl hlA).E
        (toCell D Unit l (positive K l hKl) hlA (.inr u)) = fun _ => ⊥ := by
      funext d
      simp only [base, SeparatedSourceLayerCarrier.base, toOcc_toCell,
        SeparatedSourceLayerCarrier.oldTable]
    rw [he]
    refine ⟨fun _ => (extVisibilityReplace_bot _ _).symm, ?_,
      fun _ b _ _ => ⟨b, rfl, le_rfl⟩⟩
    intro b
    simpa only [min_self] using TransformsTo.to_bot ((base D sem K l hK hKl hlA).E b.1)

theorem bountiful (hpos : 0 < K) (hb : sem.IsBountiful) :
    (base D sem K l hK hKl hlA).IsBountiful :=
  HighLayerBountiful.bountiful D Unit l (positive K l hKl) hlA K hK hKl sem
    (base D sem K l hK hKl hlA) (inherited_row D sem K l hK hKl hlA) hpos hb

theorem coded (hc : sem.IsCoded) : (base D sem K l hK hKl hlA).IsCoded := by
  apply CanonicalCodingSupport.layer D Unit l (positive K l hKl) hlA
    (separated D K l hK hKl) sem _ hc (inherited_row D sem K l hK hKl hlA)
  intro u d
  apply Or.inl
  simp only [base, SeparatedSourceLayerCarrier.base, toOcc_toCell,
    SeparatedSourceLayerCarrier.oldTable]

theorem complete (hc : ∀ J ∈ Plan.gradedPlan D.plan, J ≠ (A, l) → ∃ d, D.cell d = J) :
    (scheme D K l hKl hlA).IsComplete := by
  intro J hJ
  by_cases he : J = (A, l)
  · exact ⟨apex D K l hKl hlA, (apex_index D K l hKl hlA).trans he.symm⟩
  · obtain ⟨d, hd⟩ := hc J hJ he
    exact ⟨old D K l hKl hlA d, (old_index D K l hKl hlA d).trans hd⟩

/-- All old labels, not just either face separately, remain literal. -/
theorem exists_active (hk : 1 ≤ K) (hc : sem.IsConsistent) (hb : sem.IsBountiful)
    (hcode : sem.IsCoded) {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) :
    ∃ (out : Semantics (scheme D K l hKl hlA)) (q : Cell (scheme D K l hKl hlA) → ExtOrd),
      out.IsConsistent ∧ out.IsBountiful ∧ out.IsCoded ∧ RespectsSemantics out q ∧
      (∀ c d, out.E (old D K l hKl hlA c) (ownerEquiv D K l hK hKl hlA c d) = sem.E c d) ∧
      (∀ d, q (old D K l hKl hlA d) = p d) ∧ q (apex D K l hKl hlA) = ⊤ := by
  have hsep : ¬ GradedLe (A, l) (A, K) := fun h => (not_le_of_gt hKl) h.2
  let e := HighLayerBountiful.equiv D Unit l (positive K l hKl) hlA (A, K) hsep
  let low : (scheme D K l hKl hlA).below (A, K) → ExtOrd := fun d => p (e.symm d).1
  have hlaw : RespectsSemanticsBelow (base D sem K l hK hKl hlA) (A, K) low :=
    (HighLayerBountiful.respects_iff D Unit l (positive K l hKl) hlA K hK hKl sem
      (base D sem K l hK hKl hlA) (inherited_row D sem K l hK hKl hlA)
      (A, K) hsep (fun d => p d.1)).mp (hp.toBelow (A, K))
  have hg : (scheme D K l hKl hlA).grade (apex D K l hKl hlA) = l :=
    congrArg Prod.snd (apex_index D K l hKl hlA)
  have hs : (scheme D K l hKl hlA).scope (apex D K l hKl hlA) = A :=
    congrArg Prod.fst (apex_index D K l hKl hlA)
  obtain ⟨out, q, hoc, hob, hcod, hq, he, hread, htop⟩ :=
    HighGradeExtension.exists_extension (base D sem K l hK hKl hlA)
      (apex D K l hKl hlA) (by rw [hg]; exact hKl) hs low hlaw ⊤
      (by simp only [SelfVis, extVisibilityReplace_top]) hk
      (consistent D sem K l hK hKl hlA hc)
      (bountiful D sem K l hK hKl hlA (Nat.zero_lt_of_lt hk) hb)
      (coded D sem K l hK hKl hlA hcode)
  refine ⟨out, q, hoc, hob, hcod, hq, ?_, ?_, htop⟩
  · intro c d
    rw [he _ (by change ((scheme D K l hKl hlA).cell _).2 ≤ K
                 rw [old_index]; exact hK c)]
    exact inherited_row D sem K l hK hKl hlA c d
  · intro d
    let dlow : D.below (A, K) := ⟨d, D.isPlan.subset_of_mem (D.scope_mem_plan d), hK d⟩
    have hh := hread (e dlow)
    dsimp only [low] at hh
    rw [e.symm_apply_apply] at hh
    exact hh

end
end VaughtConjecture.Knight.MaximalFullLayer

end

end _Consolidated_038
