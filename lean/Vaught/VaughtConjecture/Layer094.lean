/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer023
public import VaughtConjecture.Layer061
public import VaughtConjecture.Layer085
public import VaughtConjecture.Layer088

/-!
# `VaughtConjecture.Layer094`

DAG-level consolidated bundle of 8 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.TwoPointSlotPatterns
section _Consolidated_001

/-! # The two exact order cones of the slot domain

This exposes the complete lawful-label criterion used to refine a three-point
boundary below and above a source cut. All four grade-one occurrences remain
in the criterion; neither competing controller is suppressed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.TwoPointSlotPatterns

open Transform Value ExtOrd SlotControllerFamily

def Pattern {α : Type*} [LE α] (p : Fin 5 → α) : Prop :=
  (p 1 = p 3 ∧ p 1 ≤ p 0 ∧ p 0 ≤ p 2) ∨
  (p 0 = p 2 ∧ p 0 ≤ p 1 ∧ p 1 ≤ p 3)

def sourceIndex (c : Fin 2) : Fin 5 → ℕ :=
  if c = 0 then ![2, 1, 6, 1, 0] else ![2, 3, 2, 6, 0]

private theorem index_table (c : Fin 2) (d : TwoPointSlots.Inventory) :
    index c (DonorSlotAssembly.position TwoPointSlots.source d) =
      sourceIndex c (TwoPointSlots.embed d) := by
  fin_cases c <;> fin_cases d <;>
    simp [DonorSlotAssembly.position, TwoPointSlots.source, TwoPointSlots.embed,
      FreshSourceSlots.rank, SeparatedGradeOne.band, sourceIndex, index,
      SlotControllerFamily.old, SlotControllerFamily.fresh, SlotControllerFamily.controller,
      cross, height]

theorem source_respects (c : Fin 2) :
    RespectsSemantics TwoPointSlots.rows (fun d => value (sourceIndex c d)) := by
  have hh := TwoPointSlots.extend_respects (DonorSlotAssembly.rows_joint TwoPointSlots.source c)
  have he : TwoPointSlots.extend (DonorSlotAssembly.row TwoPointSlots.source c) =
      fun d => value (sourceIndex c d) := by
    funext d
    by_cases hd : d = 4
    · subst d
      fin_cases c <;> rfl
    · change (if d = 4 then ⊥ else value
        (index c (DonorSlotAssembly.position TwoPointSlots.source (TwoPointSlots.project d)))) = _
      rw [ite_eq_right hd, index_table, TwoPointSlots.embed_project d hd]
  rwa [he] at hh

theorem pattern_of_respects {p : Fin 5 → ExtOrd}
    (hp : RespectsSemantics TwoPointSlots.rows p) : Pattern p := by
  have hj := TwoPointSlots.joint_of_respects (by decide : 1 ≤ 2)
    (hp.toBelow (Finset.univ, 2))
  obtain ⟨c, f, hf, _, _, he⟩ := hj.exists_shape
  have he' (d : Fin 5) (hd : d ≠ 4) : p d = f (sourceIndex c d) := by
    have hh := he (TwoPointSlots.project d)
    change p (TwoPointSlots.embed (TwoPointSlots.project d)) = _ at hh
    simpa only [TwoPointSlots.embed_project d hd] using
      hh.trans (congrArg f (index_table c (TwoPointSlots.project d)))
  have h0 := he' 0 (by decide)
  have h1 := he' 1 (by decide)
  have h2 := he' 2 (by decide)
  have h3 := he' 3 (by decide)
  fin_cases c
  · left
    exact ⟨h1.trans h3.symm, h1.trans_le ((hf (by decide : 1 ≤ 2)).trans_eq h0.symm),
      h0.trans_le ((hf (by decide : 2 ≤ 6)).trans_eq h2.symm)⟩
  · right
    exact ⟨h0.trans h2.symm, h0.trans_le ((hf (by decide : 2 ≤ 3)).trans_eq h1.symm),
      h1.trans_le ((hf (by decide : 3 ≤ 6)).trans_eq h3.symm)⟩

theorem respects_of_pattern {p : Fin 5 → ExtOrd} (hv : ∀ d, SelfVis 1 (p d))
    (hb : p 4 = ⊥) (hp : Pattern p) : RespectsSemantics TwoPointSlots.rows p := by
  rcases hp with ⟨htie, hlo, hhi⟩ | ⟨htie, hlo, hhi⟩
  · apply ThreePointSlotProfiles.respects_of_order (source_respects 0) hv
    · intro d hd
      fin_cases d <;> simp_all [sourceIndex, value, SeparatedGradeOne.band]
    · intro d e hde
      have h02 := hlo.trans hhi
      have hh := (value_le_iff _ _).mp hde
      fin_cases d <;> fin_cases e <;>
        simp_all [sourceIndex]
  · apply ThreePointSlotProfiles.respects_of_order (source_respects 1) hv
    · intro d hd
      fin_cases d <;> simp_all [sourceIndex, value, SeparatedGradeOne.band]
    · intro d e hde
      have h03 := hlo.trans hhi
      have hh := (value_le_iff _ _).mp hde
      fin_cases d <;> fin_cases e <;>
        simp_all [sourceIndex]

theorem respects_iff (p : Fin 5 → ExtOrd) :
    RespectsSemantics TwoPointSlots.rows p ↔
      (∀ d, SelfVis 1 (p d)) ∧ p 4 = ⊥ ∧ Pattern p := by
  refine ⟨fun hp => ⟨?_, ?_, pattern_of_respects hp⟩, fun h => respects_of_pattern h.1 h.2.1 h.2.2⟩
  · intro d
    exact selfVis_mono (hp.orderly d).symm (by
      have hh : ∀ d : Fin 5, 1 ≤ TwoPointSlots.scheme.grade d := by decide
      exact hh d)
  · exact TwoPointSlots.mute_label (hp.toBelow (Finset.univ, 2)) (by
      unfold GradedLe
      decide)

end VaughtConjecture.Knight.TwoPointSlotPatterns

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.SlotPatternRefinement
section _Consolidated_002

/-! # Refining the proper boundary across a source cut

Below the cut retain the ambient source order, including distinctions erased
by its decoder. Above it use the prescribed order. The two slot cones are
closed under this operation when lower prescribed values precede upper ones.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.SlotPatternRefinement

open Transform Value ExtOrd SlotControllerFamily ThreePointSlotBoundary TwoPointSlotPatterns

def mix {X : Type*} (q b : X → ℕ) (a : ℕ) (d : X) : ℕ :=
  if q d < a then q d else a + b d

set_option maxHeartbeats 800000 in
-- Four slot cones and the four threshold decisions give a finite linear-order split.
theorem pattern_mix (q b : Fin 5 → ℕ) (a : ℕ) (hq : Pattern q) (hb : Pattern b)
    (hs : ∀ d e, q d < a → a ≤ q e → b d < b e) : Pattern (mix q b a) := by
  have h01 := hs 0 1
  have h02 := hs 0 2
  have h03 := hs 0 3
  have h10 := hs 1 0
  have h12 := hs 1 2
  have h13 := hs 1 3
  have h20 := hs 2 0
  have h21 := hs 2 1
  have h23 := hs 2 3
  have h30 := hs 3 0
  have h31 := hs 3 1
  have h32 := hs 3 2
  rcases hq with ⟨hq1, hq2, hq3⟩ | ⟨hq1, hq2, hq3⟩ <;>
    rcases hb with ⟨hb1, hb2, hb3⟩ | ⟨hb1, hb2, hb3⟩ <;>
    unfold Pattern mix <;> split_ifs <;> omega

theorem pattern_value (q : Fin 5 → ℕ) : Pattern (fun d => value (q d)) ↔ Pattern q := by
  have eqv (i j : ℕ) : value i = value j ↔ i = j := by
    rw [le_antisymm_iff, value_le_iff, value_le_iff, le_antisymm_iff]
  simp only [Pattern, eqv, value_le_iff]

theorem face_mix {q b : Fin 5 → ℕ} {a : ℕ} (ha : 0 < a)
    (hq : RespectsSemantics TwoPointSlots.rows (fun d => value (q d)))
    (hb : RespectsSemantics TwoPointSlots.rows (fun d => value (b d)))
    (hs : ∀ d e, q d < a → a ≤ q e → b d < b e) :
    RespectsSemantics TwoPointSlots.rows (fun d => value (mix q b a d)) := by
  apply respects_of_pattern (fun d => value_visible _)
  · have hz := (respects_iff _).mp hq |>.2.1
    have he : q 4 = 0 := Nat.eq_zero_of_le_zero ((value_le_iff _ 0).mp (le_of_eq hz))
    simp only [mix, he, ha, ↓reduceIte]
    rfl
  · apply (pattern_value _).mpr
    exact pattern_mix q b a ((pattern_value _).mp (pattern_of_respects hq))
      ((pattern_value _).mp (pattern_of_respects hb)) hs

theorem boundary_mix {q b : Fin 9 → ℕ} {a : ℕ} (ha : 0 < a)
    (hq : Lawful (fun d => value (q d))) (hb : Lawful (fun d => value (b d)))
    (hs : ∀ d e, q d < a → a ≤ q e → b d < b e) :
    Lawful (fun d => value (mix q b a d)) := by
  constructor
  · exact face_mix ha hq.1 hb.1 (fun d e => hs (left d) (left e))
  · exact face_mix ha hq.2 hb.2 (fun d e => hs (right d) (right e))

end VaughtConjecture.Knight.SlotPatternRefinement

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.FiniteProfileRefinement
section _Consolidated_003

/-! # Preservation of whole-profile lawfulness under source refinement

For any finite profile family, its whole joint labellings are closed under
visible bottom-preserving changes of order and under separated two-region
refinement. The latter selects a controller maximal for the upper prescription;
separation makes it active for the lower prescription too. All controller
occurrences participate. No transformation is composed and no new profile
membership hypothesis is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.FiniteProfileRefinement

open Transform Value ExtOrd SlotControllerFamily FiniteProfileControllers
open SlotPatternRefinement (mix)

variable {X Q : Type*} [Finite X] [Finite Q] [Nonempty Q]
variable {H : ℕ} {profile : Q → X → ℕ}

omit [Nonempty Q] in
theorem joint_of_order (hbound : ∀ q d, profile q d ≤ H) (q : Q)
    (r : X ⊕ Q → ExtOrd) (hv : ∀ d, SelfVis 1 (r d))
    (hz : ∀ d, index H profile q d = 0 → r d = ⊥)
    (hm : ∀ d e, index H profile q d ≤ index H profile q e → r d ≤ r e) :
    Joint H profile r := by
  have ht : TransformsTo (fun _ : X ⊕ Q => 1) (row H profile q) r :=
    transforms_of_table _ _ hv hz hm
  obtain ⟨f, hf, h0, hfv, he⟩ := table_of_transform ht
  have h := label_joint hbound q f hf h0 hfv
  rwa [show (fun d => f (index H profile q d)) = r from funext he] at h

/-- Order transport is rebuilt from one actual serving row, not from a
composition of the ambient's faithful witness with an arbitrary map. -/
theorem order_image (hbound : ∀ q d, profile q d ≤ H)
    {p r : X ⊕ Q → ExtOrd} (hp : Joint H profile p)
    (hv : ∀ d, SelfVis 1 (r d)) (hz : ∀ d, p d = ⊥ → r d = ⊥)
    (hm : ∀ d e, p d ≤ p e → r d ≤ r e) : Joint H profile r := by
  obtain ⟨q, f, hf, h0, _, he⟩ := hp.exists_shape
  apply joint_of_order hbound q r hv
  · intro d hd
    apply hz d
    rw [he, hd, h0]
  · intro d e hde
    apply hm d e
    rw [he, he]
    exact hf hde

omit [Finite X] [Finite Q] [Nonempty Q] in
theorem capped_order {p : X ⊕ Q → ℕ}
    (hp : Joint H profile (fun d => value (p d))) (q : Q) (d e : X ⊕ Q)
    (hde : index H profile q d ≤ index H profile q e) :
    min (p d) (p (.inr q)) ≤ min (p e) (p (.inr q)) := by
  obtain ⟨g, σ, _, _, _, hm, _, he⟩ := hp.2.1 q
  dsimp only at he
  have h : min (value (p d)) (value (p (.inr q))) ≤
      min (value (p e)) (value (p (.inr q))) := by
    rw [he d, he e]
    exact min_le_min_right _ (hm (value_mono hde))
  rw [← value_mono.map_min, ← value_mono.map_min] at h
  exact (value_le_iff _ _).mp h

omit [Finite X] [Finite Q] [Nonempty Q] in
theorem capped_zero {p : X ⊕ Q → ℕ}
    (hp : Joint H profile (fun d => value (p d))) (q : Q) (d : X ⊕ Q)
    (hd : index H profile q d = 0) : min (p d) (p (.inr q)) = 0 := by
  obtain ⟨g, σ, _, _, h0, _, _, he⟩ := hp.2.1 q
  have h := he d
  change min (value (p d)) (value (p (.inr q))) =
    min (σ (value (index H profile q d))) (g 1) at h
  rw [hd, show value 0 = ⊥ from rfl, h0, min_bot_left,
    ← value_mono.map_min] at h
  exact Nat.eq_zero_of_le_zero ((value_le_iff _ 0).mp h.le)

/-- Whole joint profiles are closed under the same two-region refinement
used to construct ambient-active controllers. This is uniform in the finite
inventory and profile family, including all previously added controllers. -/
theorem joint_mix (hbound : ∀ q d, profile q d ≤ H)
    {q b : X ⊕ Q → ℕ} {a : ℕ} (ha : 0 < a)
    (hq : Joint H profile (fun d => value (q d)))
    (hb : Joint H profile (fun d => value (b d)))
    (hs : ∀ d e, q d < a → a ≤ q e → b d < b e) :
    Joint H profile (fun d => value (mix q b a d)) := by
  by_cases hreach : ∃ d, a ≤ q d
  swap
  · have he : mix q b a = q := by
      funext d
      exact ite_eq_left (lt_of_not_ge (fun h => hreach ⟨d, h⟩))
    rwa [he]
  obtain ⟨c, hc⟩ := Finite.exists_max (fun c : Q => b (.inr c))
  have hmax (d : X ⊕ Q) : b d ≤ b (.inr c) := by
    obtain ⟨e, he⟩ := hb.2.2 d
    exact ((value_le_iff _ _).mp he).trans (hc e)
  have hactive : a ≤ q (.inr c) := by
    by_contra hn
    obtain ⟨d, hd⟩ := hreach
    exact (not_lt_of_ge (hmax d)) (hs (.inr c) d (lt_of_not_ge hn) hd)
  apply joint_of_order hbound c _ (fun _ => value_visible _)
  · intro d hd
    have hz := capped_zero hq c d hd
    have hqd : q d = 0 := by omega
    simp only [mix, hqd, ha, ↓reduceIte]
    rfl
  · intro d e hde
    apply value_mono
    have hqde := capped_order hq c d e hde
    have hbde : b d ≤ b e := by
      have h := capped_order hb c d e hde
      rwa [min_eq_left (hmax d), min_eq_left (hmax e)] at h
    unfold mix
    split_ifs <;> omega

end VaughtConjecture.Knight.FiniteProfileRefinement

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.NormalizedProfileFamily
section _Consolidated_004

/-! # Finite normalized profile families with a preserved algebraic contract

`OrderLaw` records the properties of a class of lawful grade-one labellings
used by source refinement. `family` constructs a whole joint controller
family and proves those properties again for its output. These are row-layer
properties, not a support plan, mixed-grade bountifulness, or request forcing.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.NormalizedProfileFamily

open Transform Value ExtOrd SlotControllerFamily
open SlotPatternRefinement (mix)

theorem value_ne_bot {n : ℕ} (hn : 0 < n) : value n ≠ ⊥ := by
  intro h
  have hh := (value_le_iff n 0).mp h.le
  omega

/-- The algebraic input contract for finite source-profile saturation. Its
fields are proved for the constructed output below, not supplied anew. -/
structure OrderLaw (X : Type*) where
  holds : (X → ExtOrd) → Prop
  bottom : holds (fun _ => ⊥)
  visible : ∀ {p}, holds p → ∀ d, SelfVis 1 (p d)
  order : ∀ {p r}, holds p → (∀ d, SelfVis 1 (r d)) →
    (∀ d, p d = ⊥ → r d = ⊥) → (∀ d e, p d ≤ p e → r d ≤ r e) → holds r
  refine : ∀ {q b : X → ℕ} {a : ℕ}, 0 < a →
    holds (fun d => value (q d)) → holds (fun d => value (b d)) →
    (∀ d e, q d < a → a ≤ q e → b d < b e) → holds (fun d => value (mix q b a d))

variable {X : Type*} [Fintype X]

open Classical in
noncomputable def code (p : X → ExtOrd) (d : X) : ℕ :=
  if p d = ⊥ then 0 else FreshSourceSlots.rank p d + 1

theorem code_le (p : X → ExtOrd) (d : X) : code p d ≤ Fintype.card X := by
  classical
  have h := FreshSourceSlots.rank_lt_card p d
  unfold code
  split_ifs <;> omega

theorem code_zero (p : X → ExtOrd) (d : X) : code p d = 0 ↔ p d = ⊥ := by
  classical
  simp only [code, ite_eq_left_iff, Nat.add_eq_zero_iff, one_ne_zero, and_false, imp_false,
      Decidable.not_not]

theorem code_order (p : X → ExtOrd) (d e : X) : code p d ≤ code p e ↔ p d ≤ p e := by
  classical
  by_cases hd : p d = ⊥
  · simp only [code, hd, ↓reduceIte, zero_le, bot_le]
  by_cases he : p e = ⊥
  · simp only [code, hd, ↓reduceIte, he, nonpos_iff_eq_zero, Nat.add_eq_zero_iff, one_ne_zero,
      and_false, le_bot_iff]
  simp only [code, hd, he, ↓reduceIte, Nat.add_le_add_iff_right]
  exact FreshSourceSlots.rank_le_iff p d e

theorem value_code_bot (p : X → ExtOrd) (d : X) : value (code p d) = ⊥ ↔ p d = ⊥ := by
  rw [← le_bot_iff, show (⊥ : ExtOrd) = value 0 from rfl, value_le_iff,
    Nat.le_zero, code_zero]
  rfl

theorem rank_encoded (p : X → ExtOrd) (d : X) :
    FreshSourceSlots.rank (fun e => value (code p e)) d = FreshSourceSlots.rank p d := by
  classical
  unfold FreshSourceSlots.rank
  congr 1
  ext e
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, lt_iff_not_ge,
    value_le_iff, code_order]

theorem code_idempotent (p : X → ExtOrd) (d : X) :
    code (fun e => value (code p e)) d = code p d := by
  classical
  change (if value (code p d) = ⊥ then 0 else
    FreshSourceSlots.rank (fun e => value (code p e)) d + 1) = code p d
  simp only [value_code_bot, rank_encoded]
  rfl

variable (L : OrderLaw X)

theorem encoded_lawful {p : X → ExtOrd} (hp : L.holds p) :
    L.holds (fun d => value (code p d)) := by
  apply L.order hp (fun _ => value_visible _)
  · intro d hd
    rw [(code_zero p d).mpr hd]
    rfl
  · intro d e hde
    exact value_mono ((code_order p d e).mpr hde)

def Profile := {p : X → Fin (Fintype.card X + 1) //
  L.holds (fun d => value (p d).val) ∧ ∀ d, code (fun e => value (p e).val) d = (p d).val}

instance : Finite (Profile L) := by unfold Profile; infer_instance
noncomputable instance : Fintype (Profile L) := Fintype.ofFinite (Profile L)

theorem profile_card_le :
    Fintype.card (Profile L) ≤ (Fintype.card X + 1) ^ Fintype.card X := by
  classical
  have h := Fintype.card_le_of_injective (fun p : Profile L => p.val) Subtype.val_injective
  simpa only [Fintype.card_fun, Fintype.card_fin] using h

def profile (q : Profile L) (d : X) : ℕ := (q.val d).val

theorem profile_bound (q : Profile L) (d : X) : profile L q d ≤ Fintype.card X :=
  Nat.le_of_lt_succ (q.val d).isLt

noncomputable def encode {p : X → ExtOrd} (hp : L.holds p) : Profile L :=
  ⟨fun d => ⟨code p d, Nat.lt_succ_of_le (code_le p d)⟩,
    encoded_lawful L hp, code_idempotent p⟩

instance : Nonempty (Profile L) := ⟨encode L L.bottom⟩

theorem encoding_transforms {p : X → ExtOrd} (hp : L.holds p) :
    TransformsTo (fun _ : X => 1) (fun d => value (profile L (encode L hp) d)) p := by
  apply transforms_of_table
  · exact L.visible hp
  · intro d hd
    exact (code_zero p d).mp hd
  · intro d e hde
    exact (code_order p d e).mp hde

/-- The output satisfies the same order/refinement contract, now on the
enlarged inventory containing every old and new controller occurrence. -/
noncomputable def family : OrderLaw (X ⊕ Profile L) where
  holds := FiniteProfileControllers.Joint (Fintype.card X) (profile L)
  bottom := FiniteProfileControllers.label_joint (profile_bound L) (encode L L.bottom)
    (fun _ => ⊥) (fun _ _ _ => le_rfl) rfl (fun _ => selfVis_bot 1)
  visible hp := hp.1
  order := FiniteProfileRefinement.order_image (profile_bound L)
  refine := FiniteProfileRefinement.joint_mix (profile_bound L)

theorem restriction {p : X ⊕ Profile L → ExtOrd} (hp : (family L).holds p) :
    L.holds (fun d => p (.inl d)) := by
  obtain ⟨q, f, hf, h0, _, he⟩ := hp.exists_shape
  apply L.order q.property.1 (fun d => hp.1 (.inl d))
  · intro d hd
    have hz : profile L q d = 0 :=
      Nat.eq_zero_of_le_zero ((value_le_iff _ 0).mp hd.le)
    rw [he]
    change f (profile L q d) = ⊥
    rw [hz, h0]
  · intro d e hde
    rw [he, he]
    exact hf ((value_le_iff _ _).mp hde)

theorem exists_section {p : X → ExtOrd} (hp : L.holds p) :
    ∃ r, (family L).holds r ∧ ∀ d, r (.inl d) = p d :=
  FiniteProfileControllers.section_of_transform (profile_bound L) (encode L hp)
    (encoding_transforms L hp)

theorem section_iff (p : X → ExtOrd) :
    (∃ r, (family L).holds r ∧ ∀ d, r (.inl d) = p d) ↔ L.holds p := by
  refine ⟨?_, exists_section L⟩
  rintro ⟨r, hr, he⟩
  have h := restriction L hr
  rwa [show (fun d => r (.inl d)) = p from funext he] at h

theorem lower_code (q : Profile L) (s : X → ℕ) (a : ℕ)
    (hl : ∀ d, profile L q d < a → s d = profile L q d)
    (hu : ∀ d, a ≤ profile L q d → a ≤ s d)
    (d : X) (hd : profile L q d < a) :
    code (fun e => value (s e)) d = profile L q d := by
  classical
  have hr : FreshSourceSlots.rank (fun e => value (s e)) d =
      FreshSourceSlots.rank (fun e => value (profile L q e)) d := by
    unfold FreshSourceSlots.rank
    congr 1
    ext e
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, lt_iff_not_ge, value_le_iff]
    rw [hl d hd]
    by_cases he : profile L q e < a
    · rw [hl e he]
    · have hse := hu e (Nat.le_of_not_gt he)
      omega
  have hz : value (s d) = value (profile L q d) := congrArg value (hl d hd)
  calc
    code (fun e => value (s e)) d = code (fun e => value (profile L q e)) d := by
      simp only [code, hr, hz]
    _ = profile L q d := q.property.2 d

theorem upper_code (q : Profile L) (s : X → ℕ) {a : ℕ} (ha : 0 < a)
    (hl : ∀ d, profile L q d < a → s d = profile L q d)
    (hu : ∀ d, a ≤ profile L q d → a ≤ s d)
    (d : X) (hd : a ≤ profile L q d) : a ≤ code (fun e => value (s e)) d := by
  classical
  let U := Finset.univ.filter (fun e => a ≤ profile L q e)
  have hU : U.Nonempty := ⟨d, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd⟩⟩
  obtain ⟨e, heU, hemin⟩ := Finset.exists_min_image U (profile L q) hU
  have he : a ≤ profile L q e := (Finset.mem_filter.mp heU).2
  have hset : (Finset.univ.filter (fun j => profile L q j < profile L q e)) =
      Finset.univ.filter (fun j => profile L q j < a) := by
    ext j
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    constructor
    · intro hj
      by_contra hn
      have hjU : j ∈ U := Finset.mem_filter.mpr ⟨Finset.mem_univ _, Nat.le_of_not_gt hn⟩
      have hm := hemin j hjU
      omega
    · intro hj
      omega
  have hrq : FreshSourceSlots.rank (fun j => value (profile L q j)) e =
      (Finset.univ.filter (fun j => profile L q j < a)).card := by
    unfold FreshSourceSlots.rank
    rw [← hset]
    congr 1
    ext j
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    rw [lt_iff_not_ge, value_le_iff, not_le]
  have hn := q.property.2 e
  change code (fun j => value (profile L q j)) e = profile L q e at hn
  simp only [code, value_ne_bot (ha.trans_le he),
    ↓reduceIte, hrq] at hn
  have hcount : (Finset.univ.filter (fun j => profile L q j < a)).card ≤
      FreshSourceSlots.rank (fun j => value (s j)) d := by
    apply Finset.card_le_card
    intro j hj
    have hjl := (Finset.mem_filter.mp hj).2
    apply Finset.mem_filter.mpr
    refine ⟨Finset.mem_univ _, ?_⟩
    rw [lt_iff_not_ge, value_le_iff, hl j hjl]
    have hsd := hu d hd
    omega
  have hsd := hu d hd
  simp only [code, value_ne_bot (ha.trans_le hsd), ↓reduceIte]
  omega

theorem prefix_agree (q : Profile L) (s : X → ℕ) {a : ℕ} (ha : 0 < a)
    (hl : ∀ d, profile L q d < a → s d = profile L q d)
    (hu : ∀ d, a ≤ profile L q d → a ≤ s d) :
    FiniteProfileControllers.Agree (profile L q) (code (fun d => value (s d))) a := by
  intro d
  by_cases hd : profile L q d < a
  · rw [lower_code L q s a hl hu d hd]
  · have hqd := Nat.le_of_not_gt hd
    rw [min_eq_right hqd, min_eq_right (upper_code L q s ha hl hu d hqd)]

end VaughtConjecture.Knight.NormalizedProfileFamily

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.GradeOneSelectedSections
section _Consolidated_005

/-! # Explicit selected grade-one sections

The decoder is a finite right-filled table, not a chosen transformation.
It returns the first represented value above a source index, or the supplied
ceiling. Consequently its whole range has literal boundary/ceiling support.
All ordinals, bottom and literal top are permitted as boundary values.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.GradeOneSelectedSections

open Transform Value ExtOrd SlotControllerFamily
open NormalizedProfileFamily (code_le code_zero code_order)

local notation "rankCode" => NormalizedProfileFamily.code

variable {X : Type*} [Fintype X]

open Classical in
noncomputable def decode (p : X → ExtOrd) (C : ExtOrd) (i : ℕ) : ExtOrd :=
  if i = 0 then ⊥ else min C ((Finset.univ.filter (fun d => i ≤ rankCode p d)).inf p)

@[simp] theorem decode_zero (p : X → ExtOrd) (C : ExtOrd) : decode p C 0 = ⊥ := by
  simp only [decode, ↓reduceIte]

theorem decode_bound (p : X → ExtOrd) (C : ExtOrd) (i : ℕ) : decode p C i ≤ C := by
  classical
  unfold decode
  split_ifs
  · exact bot_le
  · exact min_le_left _ _

theorem decode_le (p : X → ExtOrd) (C : ExtOrd) {i : ℕ} {d : X}
    (hd : i ≤ rankCode p d) : decode p C i ≤ p d := by
  classical
  unfold decode
  split_ifs
  · exact bot_le
  · exact (min_le_right _ _).trans (Finset.inf_le (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd⟩))

theorem le_decode {p : X → ExtOrd} {C h : ExtOrd} {i : ℕ}
    (hi : i ≠ 0) (hC : h ≤ C) (hp : ∀ d, i ≤ rankCode p d → h ≤ p d) :
    h ≤ decode p C i := by
  classical
  simp only [decode, hi, ↓reduceIte]
  exact le_min hC (Finset.le_inf fun d hd => hp d (Finset.mem_filter.mp hd).2)

theorem decode_mono (p : X → ExtOrd) (C : ExtOrd) : Monotone (decode p C) := by
  classical
  intro i j hij
  by_cases hi : i = 0
  · subst i
    exact bot_le
  have hj : j ≠ 0 := by omega
  apply le_decode hj (decode_bound p C i)
  intro d hd
  exact decode_le p C (hij.trans hd)

theorem decode_read {p : X → ExtOrd} {C : ExtOrd} (hC : ∀ d, p d ≤ C) (d : X) :
    decode p C (rankCode p d) = p d := by
  by_cases hd : rankCode p d = 0
  · rw [hd, decode_zero, (code_zero p d).mp hd]
  apply le_antisymm (decode_le p C le_rfl)
  exact le_decode hd (hC d) (fun e he => (code_order p d e).mp he)

theorem decode_support (p : X → ExtOrd) (C : ExtOrd) (i : ℕ) :
    decode p C i = ⊥ ∨ decode p C i = C ∨ ∃ d, decode p C i = p d := by
  classical
  by_cases hi : i = 0
  · subst i
    exact Or.inl (decode_zero p C)
  right
  let S := Finset.univ.filter (fun d => i ≤ rankCode p d)
  by_cases hs : S.Nonempty
  · obtain ⟨d, _, hd⟩ := Finset.inf_mem_of_nonempty (f := p) hs
    change p d = S.inf p at hd
    simp only [decode, hi, ↓reduceIte]
    change min C (S.inf p) = C ∨ ∃ d, min C (S.inf p) = p d
    rw [← hd]
    rcases le_total C (p d) with h | h
    · exact Or.inl (min_eq_left h)
    · exact Or.inr ⟨d, min_eq_right h⟩
  · have hs' : S = ∅ := Finset.not_nonempty_iff_eq_empty.mp hs
    left
    simp only [decode, hi, ↓reduceIte]
    change min C (S.inf p) = C
    rw [hs', Finset.inf_empty, min_top_right]

theorem decode_visible {p : X → ExtOrd} {C : ExtOrd}
    (hp : ∀ d, SelfVis 1 (p d)) (hC : SelfVis 1 C) (i : ℕ) :
    SelfVis 1 (decode p C i) := by
  rcases decode_support p C i with h | h | ⟨d, h⟩
  · rw [h]; exact selfVis_bot _
  · rw [h]; exact hC
  · rw [h]; exact hp d

theorem decode_ceiling (p : X → ExtOrd) (C : ExtOrd) :
    decode p C (Fintype.card X + 1) = C := by
  apply le_antisymm (decode_bound _ _ _)
  apply le_decode (by omega) le_rfl
  intro d hd
  have := code_le p d
  omega

omit [Fintype X] in
theorem eq_of_agree_lt {p q : X → ExtOrd} {h : ExtOrd}
    (hpq : SourcePrefixRows.Agree p q h) {d : X} (hd : p d < h) : p d = q d := by
  have he := hpq d
  by_cases hq : q d < h
  · simpa only [min_eq_left hd.le, min_eq_left hq.le] using he
  · rw [min_eq_left hd.le, min_eq_right (le_of_not_gt hq)] at he
    exact False.elim ((ne_of_lt hd) he)

theorem code_eq_of_agree_lt {p q : X → ExtOrd} {h : ExtOrd}
    (hpq : SourcePrefixRows.Agree p q h) {d : X} (hd : p d < h) :
    rankCode p d = rankCode q d := by
  classical
  have he := eq_of_agree_lt hpq hd
  have hr : FreshSourceSlots.rank p d = FreshSourceSlots.rank q d := by
    unfold FreshSourceSlots.rank
    congr 1
    ext e
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    calc
      p e < p d ↔ min (p e) h < p d := by simp only [min_lt_iff, not_lt_of_ge hd.le, or_false]
      _ ↔ min (q e) h < p d := by rw [hpq e]
      _ ↔ q e < p d := by simp only [min_lt_iff, not_lt_of_ge hd.le, or_false]
      _ ↔ q e < q d := by rw [he]
  simp only [NormalizedProfileFamily.code, he, hr]

theorem decode_cap_le {p q : X → ExtOrd} {C h : ExtOrd}
    (hpq : SourcePrefixRows.Agree p q h) (i : ℕ) :
    min (decode p C i) h ≤ decode q C i := by
  by_cases hi : i = 0
  · subst i; simp only [decode_zero, bot_le, inf_of_le_left, Std.le_refl]
  apply le_decode hi ((min_le_left _ _).trans (decode_bound _ _ _))
  intro d hd
  by_cases hq : q d < h
  · have hqp : SourcePrefixRows.Agree q p h := fun e => (hpq e).symm
    have he := eq_of_agree_lt hqp hq
    have hc := code_eq_of_agree_lt hqp hq
    rw [hc] at hd
    exact (min_le_left _ _).trans ((decode_le p C hd).trans_eq he.symm)
  · exact (min_le_right _ _).trans (le_of_not_gt hq)

/-- Right-filled scalar readings are natural at every cap; no visible-cut
restriction is needed for this grade-one comparison. -/
theorem decode_caps {p q : X → ExtOrd} {C h : ExtOrd}
    (hpq : SourcePrefixRows.Agree p q h) (i : ℕ) :
    min (decode p C i) h = min (decode q C i) h := by
  apply le_antisymm
  · exact le_min (decode_cap_le hpq i) (min_le_right _ _)
  · exact le_min (decode_cap_le (fun d => (hpq d).symm) i) (min_le_right _ _)

open Classical in
noncomputable def splitCut (p : X → ExtOrd) (h : ExtOrd) : ℕ :=
  (Finset.univ.filter (fun d => p d < h)).sup (rankCode p) + 1

theorem splitCut_pos (p : X → ExtOrd) (h : ExtOrd) : 0 < splitCut p h := Nat.succ_pos _

theorem splitCut_bound (p : X → ExtOrd) (h : ExtOrd) :
    splitCut p h ≤ Fintype.card X + 1 := by
  classical
  exact Nat.add_le_add_right (Finset.sup_le fun d _ => code_le p d) 1

theorem code_lt_splitCut {p : X → ExtOrd} {h : ExtOrd} {d : X} (hd : p d < h) :
    rankCode p d < splitCut p h := by
  classical
  exact Nat.lt_succ_of_le (Finset.le_sup (f := rankCode p)
    (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd⟩))

theorem splitCut_le_code {p q : X → ExtOrd} {h : ExtOrd}
    (hpq : SourcePrefixRows.Agree p q h) (hh : ⊥ < h) {d : X} (hd : h ≤ q d) :
    splitCut p h ≤ rankCode q d := by
  classical
  have hdpos : 0 < rankCode q d := by
    have hn : q d ≠ ⊥ := ne_bot_of_gt (hh.trans_le hd)
    exact Nat.pos_of_ne_zero (fun he => hn ((code_zero q d).mp he))
  have hs : (Finset.univ.filter (fun e => p e < h)).sup (rankCode p) ≤ rankCode q d - 1 := by
    apply Finset.sup_le
    intro e he
    have hel := (Finset.mem_filter.mp he).2
    have heq := eq_of_agree_lt hpq hel
    have hc := code_eq_of_agree_lt hpq hel
    have hlt : rankCode q e < rankCode q d := by
      rw [lt_iff_not_ge, code_order]
      exact not_le_of_gt (heq ▸ hel.trans_le hd)
    omega
  change _ + 1 ≤ rankCode q d
  omega

theorem encoded_agree_splitCut {p q : X → ExtOrd} {h : ExtOrd}
    (hpq : SourcePrefixRows.Agree p q h) (hh : ⊥ < h) :
    FiniteProfileControllers.Agree (rankCode p) (rankCode q) (splitCut p h) := by
  intro d
  by_cases hd : p d < h
  · rw [code_eq_of_agree_lt hpq hd]
  · have hpd := splitCut_le_code (fun _ => rfl) hh (le_of_not_gt hd)
    have hqd : h ≤ q d := by
      have he := hpq d
      rw [min_eq_right (le_of_not_gt hd)] at he
      exact he.trans_le (min_le_left _ _)
    rw [min_eq_right hpd, min_eq_right (splitCut_le_code hpq hh hqd)]

theorem cut_reaches {p q : X → ExtOrd} {C h : ExtOrd}
    (hpq : SourcePrefixRows.Agree p q h) (hh : ⊥ < h) (hC : h ≤ C) :
    h ≤ decode p C (FiniteProfileControllers.cut
      (Fintype.card X + 1) (rankCode p) (rankCode q)) ∧
    h ≤ decode q C (FiniteProfileControllers.cut
      (Fintype.card X + 1) (rankCode p) (rankCode q)) := by
  let e := FiniteProfileControllers.cut (Fintype.card X + 1) (rankCode p) (rankCode q)
  have he : splitCut p h ≤ e := FiniteProfileControllers.le_cut
    (splitCut_bound p h) (encoded_agree_splitCut hpq hh)
  have hen : e ≠ 0 := by have := splitCut_pos p h; omega
  constructor
  · apply le_decode hen hC
    intro d hd
    by_contra hn
    have := code_lt_splitCut (lt_of_not_ge hn)
    omega
  · apply le_decode hen hC
    intro d hd
    by_contra hn
    have hq := lt_of_not_ge hn
    have hqp : SourcePrefixRows.Agree q p h := fun d => (hpq d).symm
    have hpd : p d < h := (eq_of_agree_lt hqp hq) ▸ hq
    have heq := code_eq_of_agree_lt hpq hpd
    have := code_lt_splitCut hpd
    omega

variable {Q : Type*}

/-- The selected whole section, on distinct boundary and controller occurrences. -/
noncomputable def selected (profiles : Q → X → ℕ) (p : X → ExtOrd) (C : ExtOrd) :
    X ⊕ Q → ExtOrd
  | .inl d => p d
  | .inr q => decode p C
      (FiniteProfileControllers.cut (Fintype.card X + 1) (rankCode p) (profiles q))

theorem selected_read (profiles : Q → X → ℕ) (p : X → ExtOrd) (C : ExtOrd) (d : X) :
    selected profiles p C (.inl d) = p d := rfl

theorem selected_bound (profiles : Q → X → ℕ) {p : X → ExtOrd} {C : ExtOrd}
    (hp : ∀ d, p d ≤ C) (d : X ⊕ Q) : selected profiles p C d ≤ C := by
  cases d with
  | inl d => exact hp d
  | inr q => exact decode_bound _ _ _

theorem selected_support (profiles : Q → X → ℕ) (p : X → ExtOrd) (C : ExtOrd) (d : X ⊕ Q) :
    selected profiles p C d = ⊥ ∨ selected profiles p C d = C ∨
      ∃ x, selected profiles p C d = p x := by
  cases d with
  | inl d => exact Or.inr (Or.inr ⟨d, rfl⟩)
  | inr q => exact decode_support _ _ _

/-- No chosen whole completion enters this cap-naturality theorem. Both
sections are the explicit finite decoder construction above. -/
theorem selected_agreement (profiles : Q → X → ℕ) {p q : X → ExtOrd} {C h : ExtOrd}
    (hpq : SourcePrefixRows.Agree p q h) (hC : h ≤ C) :
    SourcePrefixRows.Agree (selected profiles p C) (selected profiles q C) h := by
  intro d
  cases d with
  | inl d => exact hpq d
  | inr c =>
    change min (decode p C _) h = min (decode q C _) h
    by_cases hh : h = ⊥
    · subst h; simp only [bot_le, inf_of_le_right]
    have hpos := bot_lt_iff_ne_bot.mpr hh
    let H := Fintype.card X + 1
    let e := FiniteProfileControllers.cut H (rankCode p) (rankCode q)
    let i := FiniteProfileControllers.cut H (rankCode p) (profiles c)
    let j := FiniteProfileControllers.cut H (rankCode q) (profiles c)
    have hij : min i e = min j e :=
      FiniteProfileControllers.cross_agreement H (rankCode p) (rankCode q) (profiles c)
    have hreach := cut_reaches hpq hpos hC
    change min (decode p C i) h = min (decode q C j) h
    by_cases hi : i < e
    · have hj : j = i := by omega
      rw [hj]
      exact decode_caps hpq i
    · have hie : e ≤ i := Nat.le_of_not_gt hi
      have hje : e ≤ j := by omega
      rw [min_eq_right (hreach.1.trans (decode_mono p C hie)),
        min_eq_right (hreach.2.trans (decode_mono q C hje))]

theorem selected_joint [Finite Q] {profiles : Q → X → ℕ}
    (hprofiles : ∀ q d, profiles q d ≤ Fintype.card X + 1)
    {p : X → ExtOrd} {C : ExtOrd} (hp : ∀ d, SelfVis 1 (p d))
    (hC : SelfVis 1 C) (hbound : ∀ d, p d ≤ C)
    (q : Q) (heq : profiles q = rankCode p) :
    FiniteProfileControllers.Joint (Fintype.card X + 1) profiles (selected profiles p C) := by
  have h := FiniteProfileControllers.label_joint hprofiles q (decode p C)
    (decode_mono p C) (decode_zero p C) (decode_visible hp hC)
  have he : (fun d => decode p C
      (FiniteProfileControllers.index (Fintype.card X + 1) profiles q d)) =
      selected profiles p C := by
    funext d
    cases d with
    | inl d => simpa only [FiniteProfileControllers.index, selected, heq] using decode_read hbound d
    | inr c => simp only [FiniteProfileControllers.index, selected, heq]
  rwa [he] at h

end VaughtConjecture.Knight.GradeOneSelectedSections

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.GradeOneBoundaryFamily
section _Consolidated_006

/-! # The finite normalized family of an actual grade-one boundary

No abstract order-closure or section-supply contract is assumed. A
bottom-reflecting finite interpolation transports the actual semantics,
including the higher-threshold source-block conditions. The family is the
finite set of lawful, rank-normalized boundary profiles.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.GradeOneBoundaryFamily

open Transform Value ExtOrd SlotControllerFamily
open FullRowLifting NormalizedProfileFamily

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D)

local notation "rankCode" => NormalizedProfileFamily.code

theorem bottom_respects : RespectsSemantics sem (fun _ => ⊥) :=
  RespectsSemantics.bot sem

/-- Normalization preserves lawfulness for arbitrary actual grade-one rows.
This does not infer full order-closure or erase an inherited bottom pattern. -/
theorem normalize_respects (hg : ∀ d : Cell D, D.grade d = 1)
    {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) :
    RespectsSemantics sem (fun d => value (rankCode p d)) := by
  let ν := orderInterpolate p (fun d => value (rankCode p d))
  have hread : ∀ d, ν (p d) = value (rankCode p d) :=
    orderInterpolate_read
      (fun d e h => value_mono ((code_order p d e).mpr h))
      (fun d h => by rw [(code_zero p d).mpr h]; rfl)
  have hv : ∀ d, SelfVis 1 (p d) := fun d => hg d ▸ (hp.orderly d).symm
  have hb : ∀ x, ν x = ⊥ ↔ x = ⊥ := orderInterpolate_bottom_iff
    (fun d h => (value_code_bot p d).mp h)
  have hr := map_respects_of_bounded_reflecting
    (orderInterpolate_bounded hv (fun _ => value_visible _)) hb
    (fun d : D.below (A, 1) => (hg d.1).le) (hp.toBelow (A, 1))
  have hwhole := hr.toRespects
    (fun d => ⟨D.isPlan.subset_of_mem (D.scope_mem_plan d), (hg d).le⟩)
  change RespectsSemantics sem (fun d => ν (p d)) at hwhole
  simpa only [hread] using hwhole

/-- Every family member is an actual respecting normalized boundary profile. -/
def Profile := {p : Cell D → Fin (D.card + 1) //
  RespectsSemantics sem (fun d => value (p d).val) ∧
    ∀ d, rankCode (fun e => value (p e).val) d = (p d).val}

instance : Finite (Profile sem) := by unfold Profile; infer_instance
noncomputable instance : Fintype (Profile sem) := Fintype.ofFinite (Profile sem)

def levels (q : Profile sem) (d : Cell D) : ℕ := (q.val d).val

theorem levels_bound (q : Profile sem) (d : Cell D) : levels sem q d ≤ D.card :=
  Nat.le_of_lt_succ (q.val d).isLt

theorem profile_card_le : Fintype.card (Profile sem) ≤ (D.card + 1) ^ D.card := by
  have h := Fintype.card_le_of_injective (fun p : Profile sem => p.val) Subtype.val_injective
  simpa only [Fintype.card_fun, Fintype.card_fin] using h

noncomputable def encode (hg : ∀ d : Cell D, D.grade d = 1)
    {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) : Profile sem :=
  ⟨fun d => ⟨rankCode p d, by simpa using Nat.lt_succ_of_le (code_le p d)⟩,
    normalize_respects sem hg hp, code_idempotent p⟩

theorem levels_encode (hg : ∀ d : Cell D, D.grade d = 1)
    {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) :
    levels sem (encode sem hg hp) = rankCode p := rfl

theorem nonempty (hg : ∀ d : Cell D, D.grade d = 1) : Nonempty (Profile sem) :=
  ⟨encode sem hg (bottom_respects sem)⟩

/-- A whole selected section on the explicit boundary-plus-family inventory.
This already includes all new-controller localities and availability. Literal
old-owner lawfulness is supplied by the actual prescribed input, not by an
assumed completion. The geometric installation is performed separately. -/
theorem selected_joint (hg : ∀ d : Cell D, D.grade d = 1)
    {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) {C : ExtOrd}
    (hC : SelfVis 1 C) (hbound : ∀ d, p d ≤ C) :
    FiniteProfileControllers.Joint (D.card + 1) (levels sem)
      (GradeOneSelectedSections.selected (levels sem) p C) := by
  have h := GradeOneSelectedSections.selected_joint
    (fun q d => (levels_bound sem q d).trans (by simp))
    (fun d => hg d ▸ (hp.orderly d).symm) hC hbound (encode sem hg hp) (levels_encode sem hg hp)
  simpa only [Fintype.card_fin] using h

end VaughtConjecture.Knight.GradeOneBoundaryFamily

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.NormalizedProfileLifting
section _Consolidated_007

/-! # Uniform original-cap lifting for normalized finite profile families

The controller is constructed from the input order/refinement laws. The
output again has those laws by `NormalizedProfileFamily.family`, so the
algebraic construction may be reapplied. No support-plan assembly, nonbottom
higher-grade controller, guarded forcing, or legal successor is asserted.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.NormalizedProfileLifting

open Transform Value ExtOrd SlotControllerFamily FullRowLifting
open NormalizedProfileFamily SlotPatternRefinement

local notation "rankCode" => NormalizedProfileFamily.code

variable {X : Type*} [Fintype X] (L : OrderLaw X)

theorem active_cover {r : X ⊕ Profile L → ExtOrd} {p : X → ExtOrd} {γ : ExtOrd}
    (hr : (family L).holds r) (hp : L.holds p)
    (hγ : ⊥ < γ) (hag : ∀ d, min (r (.inl d)) γ = min (p d) γ)
    (hreach : ∃ d, γ ≤ p d) :
    ∃ q : Profile L, γ ≤ r (.inr q) ∧
      TransformsTo (fun _ : X => 1) (fun d => value (profile L q d)) p := by
  classical
  obtain ⟨q, f, hf, h0, _, he⟩ := hr.exists_shape
  have hag' (d : X) : min (f (profile L q d)) γ = min (p d) γ := by
    simpa only [he, FiniteProfileControllers.index] using hag d
  have htop : γ ≤ f (Fintype.card X) := by
    obtain ⟨d, hd⟩ := hreach
    have hh := hag' d
    rw [min_eq_right hd] at hh
    exact (hh.symm.trans_le (min_le_left _ _)).trans (hf (profile_bound L q d))
  have hex : ∃ n : ℕ, γ ≤ f n := ⟨Fintype.card X, htop⟩
  let a := Nat.find hex
  have hab : a ≤ Fintype.card X := Nat.find_min' hex htop
  have hfa : γ ≤ f a := Nat.find_spec hex
  have hlo : ∀ k, k < a → f k < γ := fun k hk => lt_of_not_ge (Nat.find_min hex hk)
  have ha : 0 < a := by
    by_contra hn
    have haz : a = 0 := by omega
    rw [haz, h0] at hfa
    exact (not_le_of_gt hγ) hfa
  have low (d : X) (hd : profile L q d < a) : p d = f (profile L q d) := by
    have hh := (hag' d).symm
    rw [min_eq_left (hlo _ hd).le] at hh
    have hpd : p d < γ := by
      by_contra hn
      rw [min_eq_right (le_of_not_gt hn)] at hh
      exact (ne_of_lt (hlo _ hd)) hh.symm
    rwa [min_eq_left hpd.le] at hh
  have high (d : X) (hd : a ≤ profile L q d) : γ ≤ p d := by
    have hh := hag' d
    rw [min_eq_right (hfa.trans (hf hd))] at hh
    exact hh.trans_le (min_le_left _ _)
  have hsep (d e : X) (hd : profile L q d < a) (he : a ≤ profile L q e) :
      rankCode p d < rankCode p e := by
    rw [lt_iff_not_ge, code_order]
    have hpd : p d < γ := (low d hd).trans_lt (hlo _ hd)
    exact not_le_of_gt (hpd.trans_le (high e he))
  let s := mix (profile L q) (rankCode p) a
  have hs : L.holds (fun d => value (s d)) :=
    L.refine ha q.property.1 (encoded_lawful L hp) hsep
  let q' := encode L hs
  have sl (d : X) (hd : profile L q d < a) : s d = profile L q d := by
    simp only [s, mix, hd, ↓reduceIte]
  have su (d : X) (hd : a ≤ profile L q d) : a ≤ s d := by
    simp only [s, mix, Nat.not_lt.mpr hd, ↓reduceIte]
    omega
  have hagree : FiniteProfileControllers.Agree (profile L q) (profile L q') a :=
    prefix_agree L q s ha sl su
  have hc : a ≤ FiniteProfileControllers.cut (Fintype.card X) (profile L q) (profile L q') :=
    FiniteProfileControllers.le_cut hab hagree
  refine ⟨q', ?_, ?_⟩
  · rw [he]
    exact hfa.trans (hf hc)
  · apply transforms_of_table
    · exact L.visible hp
    · intro d hd
      have hv : value (s d) = ⊥ := (code_zero (fun e => value (s e)) d).mp hd
      have hsz : s d = 0 := Nat.eq_zero_of_le_zero ((value_le_iff _ 0).mp hv.le)
      have hqd : profile L q d < a := by
        by_contra hn
        have hh := su d (Nat.le_of_not_gt hn)
        omega
      have hqz : profile L q d = 0 := (sl d hqd).symm.trans hsz
      rw [low d hqd, hqz, h0]
    · intro d e hde
      have hvalues : value (s d) ≤ value (s e) :=
        (code_order (fun j => value (s j)) d e).mp hde
      have hse := (value_le_iff _ _).mp hvalues
      by_cases hd : profile L q d < a
      · by_cases he : profile L q e < a
        · rw [low d hd, low e he]
          exact hf (by rwa [sl d hd, sl e he] at hse)
        · exact ((low d hd).trans_lt (hlo _ hd)).le.trans (high e (Nat.le_of_not_gt he))
      · by_cases he : profile L q e < a
        · have hh := su d (Nat.le_of_not_gt hd)
          rw [sl e he] at hse
          omega
        · apply (code_order p d e).mp
          simp only [s, mix, hd, he, ↓reduceIte] at hse
          omega

private theorem transform_order {Y : Type*} {s t : Y → ExtOrd}
    (h : TransformsTo (fun _ : Y => 1) s t) (d e : Y) (hde : s d ≤ s e) : t d ≤ t e := by
  obtain ⟨g, σ, _, _, _, hm, _, hr⟩ := h
  rw [hr d, hr e]
  exact min_le_min_right _ (hm hde)

private theorem transform_bottom {Y : Type*} {s t : Y → ExtOrd}
    (h : TransformsTo (fun _ : Y => 1) s t) (d : Y) (hd : s d = ⊥) : t d = ⊥ := by
  obtain ⟨g, σ, _, _, hb, _, _, hr⟩ := h
  rw [hr d, hd, hb, min_bot_left]

/-- Every lawful whole input lifts at the original cap against every joint
ambient. All newly added controller caps are retained as well. -/
theorem lift {a : X ⊕ Profile L → ExtOrd} {p : X → ExtOrd} {γ : ExtOrd}
    (ha : (family L).holds a) (hp : L.holds p)
    (hγ : SelfVis 1 γ) (hag : ∀ d, min (a (.inl d)) γ = min (p d) γ) :
    ∃ r, (family L).holds r ∧
      (∀ d, min (r d) γ = min (a d) γ) ∧ ∀ d, r (.inl d) = p d := by
  classical
  by_cases hbot : γ = ⊥
  · obtain ⟨r, hr, he⟩ := exists_section L hp
    exact ⟨r, hr, fun d => by simp only [hbot, min_bot_right], he⟩
  by_cases hreach : ∃ d, γ ≤ p d
  swap
  · refine ⟨a, ha, fun _ => rfl, ?_⟩
    intro d
    have hd : p d < γ := lt_of_not_ge (fun h => hreach ⟨d, h⟩)
    exact ((cap_eq_iff_profile _ _ _).mp (hag d)).1 hd
  obtain ⟨q, hact, hface⟩ := active_cover L ha hp (bot_lt_iff_ne_bot.mpr hbot) hag hreach
  let s := FiniteProfileControllers.row (Fintype.card X) (profile L) q
  let t : X ⊕ Profile L → ExtOrd := fun d => min (a d) γ
  have htrace : TransformsTo (fun _ : X ⊕ Profile L => 1) s t := by
    have ht := (ha.2.1 q).cap (fun _ => le_rfl) hγ
    have he : ∀ d, min (min (a d) (a (.inr q))) γ = min (a d) γ := by
      intro d
      rw [min_assoc, min_eq_right hact]
    simpa only [he] using ht
  have htvis : ∀ d, SelfVis 1 (t d) := fun d => selfVis_min (ha.1 d) hγ
  have hcheck : Propagation.Check s Sum.inl p t γ :=
    Propagation.check_of_compatible_order (transform_order hface) (transform_order htrace)
      (transform_bottom hface) (transform_bottom htrace)
      (fun d => by simpa only [t, min_assoc, min_self] using hag d)
  let r := Propagation.close s Sum.inl p t γ
  have hrvis : ∀ d, SelfVis 1 (r d) :=
    Propagation.close_visible s Sum.inl (L.visible hp) htvis hγ
  have hj : (family L).holds r := by
    apply FiniteProfileRefinement.joint_of_order (profile_bound L) q r hrvis
    · intro d hd
      apply hcheck.2.2 d
      change value (FiniteProfileControllers.index (Fintype.card X) (profile L) q d) = ⊥
      rw [hd]
      rfl
    · intro d e hde
      exact Propagation.close_order _ _ _ _ _ (value_mono hde)
  refine ⟨r, hj, ?_, ?_⟩
  · intro d
    have hh : min (r d) γ = min (t d) γ := by
      apply (cap_eq_iff_profile _ _ _).mpr
      constructor
      · intro hd
        apply le_antisymm (hcheck.1 d hd)
        have hl := Propagation.cap_le_close s Sum.inl p t γ d
        rwa [min_eq_left hd.le] at hl
      · intro hd
        have hl := Propagation.cap_le_close s Sum.inl p t γ d
        rwa [min_eq_right hd] at hl
    simpa only [t, min_assoc, min_self] using hh
  · intro d
    exact le_antisymm (hcheck.2.1 d) (Propagation.prescribed_le_close s Sum.inl p t γ d)

end VaughtConjecture.Knight.NormalizedProfileLifting

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.ProfileFaceUnion
section _Consolidated_008

/-! # Occurrence-exact unions of two faces

The common face is identified once; every other occurrence is retained.
The construction is independent of labels and source codes. It supplies a
boundary inventory, not the missing full-scope rows of a support plan.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.ProfileFaceUnion

variable {C X Y : Type*} (f : C ↪ X) (g : C ↪ Y)

abbrev Carrier := X ⊕ {y : Y // y ∉ Set.range g}

def left (x : X) : Carrier (X := X) g := .inl x

open Classical in
noncomputable def right (y : Y) : Carrier (X := X) g :=
  if h : y ∈ Set.range g then .inl (f h.choose) else .inr ⟨y, h⟩

theorem right_shared (c : C) : right f g (g c) = left g (f c) := by
  classical
  have h : g c ∈ Set.range g := ⟨c, rfl⟩
  rw [right, dite_eq_left h]
  exact congrArg (fun d => Sum.inl (f d)) (g.injective h.choose_spec)

theorem right_private (y : {y : Y // y ∉ Set.range g}) :
    right f g y = .inr y := by
  classical
  simp only [right, dite_eq_right y.property]

theorem left_injective : Function.Injective (left g : X → Carrier (X := X) g) :=
  Sum.inl_injective

theorem right_injective : Function.Injective (right f g) := by
  classical
  intro y z h
  by_cases hy : y ∈ Set.range g
  · obtain ⟨c, rfl⟩ := hy
    rw [right_shared] at h
    by_cases hz : z ∈ Set.range g
    · obtain ⟨d, rfl⟩ := hz
      rw [right_shared] at h
      exact congrArg g (f.injective (Sum.inl.inj h))
    · rw [right, dite_eq_right hz] at h
      cases h
  · rw [right, dite_eq_right hy] at h
    by_cases hz : z ∈ Set.range g
    · obtain ⟨d, rfl⟩ := hz
      rw [right_shared] at h
      cases h
    · rw [right, dite_eq_right hz] at h
      exact congrArg Subtype.val (Sum.inr.inj h)

theorem overlap (x : X) (y : Y) :
    left g x = right f g y ↔ ∃ c, f c = x ∧ g c = y := by
  classical
  constructor
  · intro h
    by_cases hy : y ∈ Set.range g
    · obtain ⟨c, rfl⟩ := hy
      rw [right_shared] at h
      exact ⟨c, (Sum.inl.inj h).symm, rfl⟩
    · rw [right, dite_eq_right hy] at h
      cases h
  · rintro ⟨c, rfl, rfl⟩
    exact (right_shared f g c).symm

theorem covered (z : Carrier (X := X) g) :
    (∃ x, left g x = z) ∨ ∃ y, right f g y = z := by
  cases z with
  | inl x => exact Or.inl ⟨x, rfl⟩
  | inr y => exact Or.inr ⟨y, right_private f g y⟩

def paste {V : Type*} (p : X → V) (q : Y → V) : Carrier (X := X) g → V
  | .inl x => p x
  | .inr y => q y

theorem paste_left {V : Type*} (p : X → V) (q : Y → V) (x : X) :
    paste g p q (left g x) = p x := rfl

theorem paste_right {V : Type*} {p : X → V} {q : Y → V}
    (h : ∀ c, p (f c) = q (g c)) (y : Y) : paste g p q (right f g y) = q y := by
  classical
  by_cases hy : y ∈ Set.range g
  · obtain ⟨c, rfl⟩ := hy
    rw [right_shared]
    exact h c
  · rw [right, dite_eq_right hy]
    rfl

/-- Prescribed face values paste if and only if they agree at every
shared occurrence, including auxiliaries with coincident indices. -/
theorem paste_iff {V : Type*} (p : X → V) (q : Y → V) :
    (∃ r : Carrier (X := X) g → V, (∀ x, r (left g x) = p x) ∧
      ∀ y, r (right f g y) = q y) ↔ ∀ c, p (f c) = q (g c) := by
  constructor
  · rintro ⟨r, hl, hr⟩ c
    exact (hl _).symm.trans ((congrArg r (right_shared f g c).symm).trans (hr _))
  · intro h
    exact ⟨paste g p q, paste_left g p q, paste_right f g h⟩

open NormalizedProfileFamily Transform Value ExtOrd

/-- The boundary law is exactly the conjunction of the two face laws.
Its normalization/refinement properties are proved componentwise. -/
noncomputable def law (L : OrderLaw X) (R : OrderLaw Y) :
    OrderLaw (Carrier (X := X) g) where
  holds p := L.holds (p ∘ left g) ∧ R.holds (p ∘ right f g)
  bottom := ⟨L.bottom, R.bottom⟩
  visible hp z := by
    rcases covered f g z with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · exact L.visible hp.1 x
    · exact R.visible hp.2 y
  order hp hv hz hm := ⟨L.order hp.1 (fun x => hv _) (fun x => hz _)
    (fun x y => hm _ _), R.order hp.2 (fun x => hv _) (fun x => hz _)
      (fun x y => hm _ _)⟩
  refine ha hq hb hs := ⟨L.refine ha hq.1 hb.1 (fun x y => hs _ _),
    R.refine ha hq.2 hb.2 (fun x y => hs _ _)⟩

theorem paste_lawful (L : OrderLaw X) (R : OrderLaw Y)
    {p : X → ExtOrd} {q : Y → ExtOrd} (hp : L.holds p) (hq : R.holds q)
    (h : ∀ c, p (f c) = q (g c)) : (law f g L R).holds (paste g p q) := by
  constructor
  · exact hp
  · simpa only [Function.comp_def, paste_right f g h] using hq

end VaughtConjecture.Knight.ProfileFaceUnion

end

end _Consolidated_008
