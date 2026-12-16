/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.Data.Finset.Sort
public import Mathlib.Order.Prod.Lex.Basic
public import VaughtConjecture.Knight.Part01
public import VaughtConjecture.Knight.Part02
public import VaughtConjecture.Knight.Part04
public import VaughtConjecture.Knight.Part07
public import VaughtConjecture.Knight.Part10
public import VaughtConjecture.Knight.Part11
public import VaughtConjecture.Knight.Part12
public import VaughtConjecture.Knight.Part15
public import VaughtConjecture.Knight.Part16
public import VaughtConjecture.Knight.Part19
public import VaughtConjecture.Knight.Part21

/-!
# `VaughtConjecture.Knight.Part22`

Consolidated from 34 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.GradeOneBoundaryFamily
section _Consolidated_001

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

end _Consolidated_001

-- Source: VaughtConjecture.Knight.NormalizedProfileLifting
section _Consolidated_002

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

end _Consolidated_002

-- Source: VaughtConjecture.Knight.ProfileFaceUnion
section _Consolidated_003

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

end _Consolidated_003

-- Source: VaughtConjecture.Knight.ProfileFaceGluing
section _Consolidated_004

/-! # Original-cap completion survives face gluing and profile saturation

`CapFace` is the relative lifting property of a literal occurrence map.
Gluing two such maps along their common face constructs the property on both
inclusions into the union. Saturation preserves it by the proved profile
lifting theorem. These are boundary and row-family statements; no forcing
condition or new support-plan legality is inferred.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.ProfileFaceGluing

open Transform Value ExtOrd NormalizedProfileFamily

variable {C X Y Z : Type*}

/-- Restriction and completion at the original grade-one-visible cap.
All target occurrences, not only the named face, retain their capped values. -/
structure CapFace (P : (X → ExtOrd) → Prop) (Q : (Y → ExtOrd) → Prop)
    (f : X → Y) : Prop where
  restrict : ∀ {a}, Q a → P (a ∘ f)
  lift : ∀ {p a γ}, P p → Q a → SelfVis 1 γ →
    (∀ x, min (a (f x)) γ = min (p x) γ) →
    ∃ r, Q r ∧ (∀ x, r (f x) = p x) ∧ ∀ y, min (r y) γ = min (a y) γ

theorem CapFace.comp {P : (X → ExtOrd) → Prop} {Q : (Y → ExtOrd) → Prop}
    {R : (Z → ExtOrd) → Prop} {f : X → Y} {g : Y → Z}
    (hf : CapFace P Q f) (hg : CapFace Q R g) : CapFace P R (g ∘ f) where
  restrict ha := hf.restrict (hg.restrict ha)
  lift hp ha hγ hc := by
    obtain ⟨q, hq, he, hcap⟩ := hf.lift hp (hg.restrict ha) hγ hc
    obtain ⟨r, hr, hre, hrc⟩ := hg.lift hq ha hγ (fun y => (hcap y).symm)
    exact ⟨r, hr, fun x => (hre _).trans (he x), hrc⟩

theorem CapFace.exists_section {P : (X → ExtOrd) → Prop} {Q : (Y → ExtOrd) → Prop}
    {f : X → Y} (hf : CapFace P Q f) (h0 : Q (fun _ => ⊥))
    {p : X → ExtOrd} (hp : P p) : ∃ r, Q r ∧ ∀ x, r (f x) = p x := by
  obtain ⟨r, hr, he, _⟩ := hf.lift hp h0 (selfVis_bot 1)
    (fun _ => by simp only [min_bot_right])
  exact ⟨r, hr, he⟩

variable (f : C ↪ X) (g : C ↪ Y) (L : OrderLaw X) (R : OrderLaw Y)
variable {K : (C → ExtOrd) → Prop}

open ProfileFaceUnion

/-- Completing the other face on the shared lower domain proves the
relative lifting property for the entire left face, with all auxiliaries. -/
theorem left_face (hf : CapFace K L.holds f) (hg : CapFace K R.holds g) :
    CapFace L.holds (law f g L R).holds (left g) where
  restrict ha := ha.1
  lift {p a γ} hp ha hγ hc := by
    obtain ⟨q, hq, he, hcap⟩ := hg.lift (hf.restrict hp) ha.2 hγ (by
      intro c
      simpa only [Function.comp_apply, right_shared] using hc (f c))
    have hover : ∀ c, p (f c) = q (g c) := fun c => (he c).symm
    refine ⟨ProfileFaceUnion.paste g p q, paste_lawful f g L R hp hq hover,
      paste_left g p q, ?_⟩
    intro z
    rcases covered f g z with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · exact (hc x).symm
    · rw [paste_right f g hover]
      exact hcap y

theorem right_face (hf : CapFace K L.holds f) (hg : CapFace K R.holds g) :
    CapFace R.holds (law f g L R).holds (right f g) where
  restrict ha := ha.2
  lift {p a γ} hp ha hγ hc := by
    obtain ⟨q, hq, he, hcap⟩ := hf.lift (hg.restrict hp) ha.1 hγ (by
      intro c
      simpa only [Function.comp_apply, right_shared] using hc (g c))
    have hover : ∀ c, q (f c) = p (g c) := he
    refine ⟨ProfileFaceUnion.paste g q p, paste_lawful f g L R hq hp hover,
      paste_right f g hover, ?_⟩
    intro z
    rcases covered f g z with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · exact hcap x
    · rw [paste_right f g hover]
      exact (hc y).symm

noncomputable instance [Fintype X] [Fintype Y] : Fintype (Carrier (X := X) g) := by
  classical
  unfold Carrier
  infer_instance

/-- Adding every normalized full profile preserves each proved capped
face inclusion. This does not postulate new-row respect or active coverage. -/
theorem family_face [Fintype X] : CapFace L.holds (family L).holds Sum.inl where
  restrict := restriction L
  lift hp ha hγ hc := by
    obtain ⟨r, hr, hcap, he⟩ := NormalizedProfileLifting.lift L ha hp hγ hc
    exact ⟨r, hr, he, hcap⟩

theorem saturated_left [Fintype X] [Fintype Y]
    (hf : CapFace K L.holds f) (hg : CapFace K R.holds g) :
    CapFace L.holds (family (law f g L R)).holds (Sum.inl ∘ left g) :=
  (left_face f g L R hf hg).comp (family_face (law f g L R))

theorem saturated_right [Fintype X] [Fintype Y]
    (hf : CapFace K L.holds f) (hg : CapFace K R.holds g) :
    CapFace R.holds (family (law f g L R)).holds (Sum.inl ∘ right f g) :=
  (right_face f g L R hf hg).comp (family_face (law f g L R))

/-- Two entire lawful faces agreeing literally on the overlap can be
prescribed simultaneously against an arbitrary lawful saturated ambient. -/
theorem simultaneous_lift [Fintype X] [Fintype Y]
    {p : X → ExtOrd} {q : Y → ExtOrd}
    {a : Carrier (X := X) g ⊕ Profile (law f g L R) → ExtOrd} {γ : ExtOrd}
    (hp : L.holds p) (hq : R.holds q) (hover : ∀ c, p (f c) = q (g c))
    (ha : (family (law f g L R)).holds a) (hγ : SelfVis 1 γ)
    (hl : ∀ x, min (a (.inl (left g x))) γ = min (p x) γ)
    (hr : ∀ y, min (a (.inl (right f g y))) γ = min (q y) γ) :
    ∃ r, (family (law f g L R)).holds r ∧
      (∀ x, r (.inl (left g x)) = p x) ∧
      (∀ y, r (.inl (right f g y)) = q y) ∧
      ∀ z, min (r z) γ = min (a z) γ := by
  obtain ⟨r, hr', he, hc⟩ := (family_face (law f g L R)).lift
    (paste_lawful f g L R hp hq hover) ha hγ (by
      intro z
      rcases covered f g z with ⟨x, rfl⟩ | ⟨y, rfl⟩
      · exact hl x
      · rw [paste_right f g hover]
        exact hr y)
  exact ⟨r, hr', fun x => he _, fun y => (he _).trans (paste_right f g hover y), hc⟩

end VaughtConjecture.Knight.ProfileFaceGluing

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.ProfileBoundaryOrder
section _Consolidated_005

/-! # Simultaneous ordering of arbitrary finite face inventories

Two increasing embeddings of a common finite inventory admit a common
ordered union. Shared occurrences are identified exactly once, private
occurrences remain distinct, and both entire old orders are preserved.
No inventory size or initial prefix is fixed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.ProfileBoundaryOrder

open ProfileFaceUnion

variable {c n m : ℕ}

def rank (f : Fin c ↪ Fin n) (x : Fin n) : ℕ :=
  (Finset.univ.filter (fun i => f i ≤ x)).card

theorem rank_mono (f : Fin c ↪ Fin n) : Monotone (rank f) := by
  intro x y hxy
  apply Finset.card_le_card
  intro i hi
  exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,
    (Finset.mem_filter.mp hi).2.trans hxy⟩

theorem rank_lt_at_shared (f : Fin c ↪ Fin n) {x y : Fin n}
    (hxy : x < y) (hy : y ∈ Set.range f) : rank f x < rank f y := by
  obtain ⟨i, rfl⟩ := hy
  apply Finset.card_lt_card
  apply Finset.ssubset_iff_subset_ne.mpr
  refine ⟨?_, ?_⟩
  · intro j hj
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,
      (Finset.mem_filter.mp hj).2.trans hxy.le⟩
  · intro he
    have hi : i ∈ Finset.univ.filter (fun j => f j ≤ f i) := by simp
    rw [← he] at hi
    exact (not_le_of_gt hxy) (Finset.mem_filter.mp hi).2

theorem rank_shared (f : Fin c ↪ Fin n) (g : Fin c ↪ Fin m)
    (hf : StrictMono f) (hg : StrictMono g) (i : Fin c) :
    rank f (f i) = rank g (g i) := by
  unfold rank
  congr 1
  ext j
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, hf.le_iff_le, hg.le_iff_le]

noncomputable def faceKey (f : Fin c ↪ Fin n) (tag : ℕ) (x : Fin n) : ℕ ×ₗ ℕ := by
  classical
  exact toLex (rank f x, if x ∈ Set.range f then 0 else tag + x.val)

theorem faceKey_strict (f : Fin c ↪ Fin n) {tag : ℕ} (htag : 0 < tag) :
    StrictMono (faceKey f tag) := by
  classical
  intro x y hxy
  change toLex (_, _) < toLex (_, _)
  rw [Prod.Lex.toLex_lt_toLex]
  by_cases hr : rank f x < rank f y
  · exact Or.inl hr
  · have he : rank f x = rank f y := le_antisymm (rank_mono f hxy.le) (le_of_not_gt hr)
    refine Or.inr ⟨he, ?_⟩
    have hy : y ∉ Set.range f := fun hy => hr (rank_lt_at_shared f hxy hy)
    rw [ite_eq_right hy]
    by_cases hx : x ∈ Set.range f
    · rw [ite_eq_left hx]
      omega
    · rw [ite_eq_right hx]
      exact Nat.add_lt_add_left hxy tag

theorem faceKey_shared (f : Fin c ↪ Fin n) (g : Fin c ↪ Fin m)
    (hf : StrictMono f) (hg : StrictMono g) (i : Fin c) :
    faceKey f 1 (f i) = faceKey g (n + 1) (g i) := by
  classical
  simp only [faceKey, Set.mem_range_self, ite_true, rank_shared f g hf hg i]

theorem faceKey_overlap (f : Fin c ↪ Fin n) (g : Fin c ↪ Fin m)
    (hf : StrictMono f) (hg : StrictMono g) (x : Fin n) (y : Fin m) :
    faceKey f 1 x = faceKey g (n + 1) y ↔ ∃ i, f i = x ∧ g i = y := by
  classical
  constructor
  · intro h
    have ho := congrArg (fun k : ℕ ×ₗ ℕ => (ofLex k).2) h
    change (if x ∈ Set.range f then 0 else 1 + x.val) =
      (if y ∈ Set.range g then 0 else n + 1 + y.val) at ho
    by_cases hx : x ∈ Set.range f
    · obtain ⟨i, rfl⟩ := hx
      have he := (faceKey_shared f g hf hg i).symm.trans h
      exact ⟨i, rfl, (faceKey_strict g (by omega : 0 < n + 1)).injective he⟩
    · rw [ite_eq_right hx] at ho
      by_cases hy : y ∈ Set.range g
      · rw [ite_eq_left hy] at ho
        omega
      · rw [ite_eq_right hy] at ho
        have := x.isLt
        omega
  · rintro ⟨i, rfl, rfl⟩
    exact faceKey_shared f g hf hg i

noncomputable def key (f : Fin c ↪ Fin n) (g : Fin c ↪ Fin m) :
    Carrier (X := Fin n) g → ℕ ×ₗ ℕ :=
  ProfileFaceUnion.paste g (faceKey f 1) (faceKey g (n + 1))

theorem key_left (f : Fin c ↪ Fin n) (g : Fin c ↪ Fin m) (x : Fin n) :
    key f g (left g x) = faceKey f 1 x := rfl

theorem key_right (f : Fin c ↪ Fin n) (g : Fin c ↪ Fin m)
    (hf : StrictMono f) (hg : StrictMono g) (y : Fin m) :
    key f g (right f g y) = faceKey g (n + 1) y :=
  paste_right f g (faceKey_shared f g hf hg) y

theorem key_injective (f : Fin c ↪ Fin n) (g : Fin c ↪ Fin m)
    (hf : StrictMono f) (hg : StrictMono g) : Function.Injective (key f g) := by
  intro x y h
  rcases x with x | x <;> rcases y with y | y
  · exact congrArg Sum.inl ((faceKey_strict f (by decide : 0 < 1)).injective h)
  · obtain ⟨i, _, hi⟩ := (faceKey_overlap f g hf hg x y.val).mp h
    exact False.elim (y.property ⟨i, hi⟩)
  · obtain ⟨i, _, hi⟩ := (faceKey_overlap f g hf hg y x.val).mp h.symm
    exact False.elim (x.property ⟨i, hi⟩)
  · exact congrArg Sum.inr (Subtype.ext
      ((faceKey_strict g (by omega : 0 < n + 1)).injective h))

noncomputable instance (f : Fin c ↪ Fin n) (g : Fin c ↪ Fin m) :
    Fintype (Set.range (key f g)) := Fintype.ofFinite _

noncomputable def keyEquiv (f : Fin c ↪ Fin n) (g : Fin c ↪ Fin m)
    (hf : StrictMono f) (hg : StrictMono g) :
    Carrier (X := Fin n) g ≃ Set.range (key f g) :=
  Equiv.ofInjective (key f g) (key_injective f g hf hg)

noncomputable def enumeration (f : Fin c ↪ Fin n) (g : Fin c ↪ Fin m)
    (hf : StrictMono f) (hg : StrictMono g) :
    Carrier (X := Fin n) g ≃ Fin (Fintype.card (Carrier (X := Fin n) g)) :=
  (keyEquiv f g hf hg).trans
    (Fintype.orderIsoFinOfCardEq _ (Fintype.card_congr (keyEquiv f g hf hg)).symm).symm.toEquiv

theorem enumeration_left (f : Fin c ↪ Fin n) (g : Fin c ↪ Fin m)
    (hf : StrictMono f) (hg : StrictMono g) :
    StrictMono (fun x => enumeration f g hf hg (left g x)) := by
  intro x y hxy
  apply (Fintype.orderIsoFinOfCardEq _
    (Fintype.card_congr (keyEquiv f g hf hg)).symm).symm.strictMono
  exact faceKey_strict f (by decide : 0 < 1) hxy

theorem enumeration_right (f : Fin c ↪ Fin n) (g : Fin c ↪ Fin m)
    (hf : StrictMono f) (hg : StrictMono g) :
    StrictMono (fun y => enumeration f g hf hg (right f g y)) := by
  intro x y hxy
  apply (Fintype.orderIsoFinOfCardEq _
    (Fintype.card_congr (keyEquiv f g hf hg)).symm).symm.strictMono
  change key f g (right f g x) < key f g (right f g y)
  rw [key_right f g hf hg, key_right f g hf hg]
  exact faceKey_strict g (by omega : 0 < n + 1) hxy

end VaughtConjecture.Knight.ProfileBoundaryOrder

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.AmalgamatedBoundary
section _Consolidated_006

/-! # An ordered boundary on an arbitrary binary support plan

The constructor retains every occurrence of both old schemes, identifying
only the specified entire overlap. Both old orders and every inherited
lower domain are exact. Completeness is proved at every proper index.
Full-scope cells and their semantics are not supplied by this boundary.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.AmalgamatedBoundary

open AmalgamationPlan AmalgamatedBoundaryPlan

variable {ι : Type*} [DecidableEq ι]

/-- Put a scheme on an injective image of its point domain, without changing
its occurrence enumeration. -/
def pointImage {κ : Type*} [DecidableEq κ] {B : Finset ι} {C : Finset κ}
    (D : CellScheme B) (e : ι ↪ κ) (he : B.image e = C) : CellScheme C where
  plan := D.plan.image (Finset.image e)
  isPlan := he ▸ Plan.isPlan_image e D.isPlan
  card := D.card
  cell d := ((D.scope d).image e, D.grade d)
  cell_mem d := by
    obtain ⟨hm, hp, hc⟩ := Plan.mem_gradedPlan.mp (D.cell_mem d)
    refine Plan.mem_gradedPlan.mpr ⟨Finset.mem_image.mpr ⟨_, hm, rfl⟩, hp, ?_⟩
    change D.grade d ≤ (D.scope d).card at hc
    simpa only [Finset.card_image_of_injective _ e.injective] using hc

theorem pointImage_complete {κ : Type*} [DecidableEq κ] {B : Finset ι} {C : Finset κ}
    (D : CellScheme B) (e : ι ↪ κ) (he : B.image e = C) (hD : D.IsComplete) :
    (pointImage D e he).IsComplete := by
  intro BJ hBJ
  obtain ⟨hm, hp, hc⟩ := Plan.mem_gradedPlan.mp hBJ
  obtain ⟨K, hK, hKB⟩ := Finset.mem_image.mp hm
  have hj : BJ.2 ≤ K.card := by
    rw [← hKB, Finset.card_image_of_injective _ e.injective] at hc
    exact hc
  obtain ⟨d, hd⟩ := hD (K, BJ.2) (Plan.mem_gradedPlan.mpr ⟨hK, hp, hj⟩)
  refine ⟨d, ?_⟩
  change ((D.cell d).1.image e, (D.cell d).2) = BJ
  rw [hd]
  exact Prod.ext hKB rfl

/-- Exact shared occurrences of two ordered faces in one ambient point set.
The exhaustion fields concern geometry only, not labels or transformations. -/
structure Overlap {B C : Finset ι} (D : CellScheme B) (E : CellScheme C) (k : ℕ) where
  f : Fin k ↪ Cell D
  g : Fin k ↪ Cell E
  f_mono : StrictMono f
  g_mono : StrictMono g
  shared : ∀ i, D.cell (f i) = E.cell (g i)
  left_exhaustive : ∀ d, D.scope d ⊆ C → ∃ i, f i = d
  right_exhaustive : ∀ e, E.scope e ⊆ B → ∃ i, g i = e

variable {A : Finset ι} (s : Step A)
variable (D : CellScheme (A.erase s.a)) (E : CellScheme (A.erase s.b))
variable {k : ℕ} (w : Overlap D E k)

variable {s}

abbrev Boundary := ProfileFaceUnion.Carrier (X := Cell D) w.g

noncomputable def index : Boundary D E w → Finset ι × ℕ :=
  ProfileFaceUnion.paste w.g D.cell E.cell

theorem index_left (d : Cell D) :
    index D E w (ProfileFaceUnion.left w.g d) = D.cell d := rfl

theorem index_right (e : Cell E) :
    index D E w (ProfileFaceUnion.right w.f w.g e) = E.cell e :=
  ProfileFaceUnion.paste_right w.f w.g w.shared e

variable (s)

theorem inside_left (z : Boundary D E w) (hz : (index D E w z).1 ⊆ A.erase s.a) :
    ∃ d, ProfileFaceUnion.left w.g d = z := by
  rcases ProfileFaceUnion.covered w.f w.g z with ⟨d, rfl⟩ | ⟨e, rfl⟩
  · exact ⟨d, rfl⟩
  · rw [index_right] at hz
    obtain ⟨i, rfl⟩ := w.right_exhaustive e hz
    exact ⟨w.f i, (ProfileFaceUnion.right_shared w.f w.g i).symm⟩

theorem inside_right (z : Boundary D E w) (hz : (index D E w z).1 ⊆ A.erase s.b) :
    ∃ e, ProfileFaceUnion.right w.f w.g e = z := by
  rcases ProfileFaceUnion.covered w.f w.g z with ⟨d, rfl⟩ | ⟨e, rfl⟩
  · obtain ⟨i, rfl⟩ := w.left_exhaustive d hz
    exact ⟨w.g i, ProfileFaceUnion.right_shared w.f w.g i⟩
  · exact ⟨e, rfl⟩

theorem below_left (d : Cell D) (z : Boundary D E w) :
    GradedLe (index D E w z) (D.cell d) ↔
      ∃ e : D.below (D.cell d), ProfileFaceUnion.left w.g e.1 = z := by
  constructor
  · intro h
    obtain ⟨e, rfl⟩ := inside_left s D E w z
      (h.1.trans (D.isPlan.subset_of_mem (D.scope_mem_plan d)))
    exact ⟨⟨e, h⟩, rfl⟩
  · rintro ⟨e, rfl⟩
    exact e.2

theorem below_right (d : Cell E) (z : Boundary D E w) :
    GradedLe (index D E w z) (E.cell d) ↔
      ∃ e : E.below (E.cell d), ProfileFaceUnion.right w.f w.g e.1 = z := by
  constructor
  · intro h
    obtain ⟨e, rfl⟩ := inside_right s D E w z
      (h.1.trans (E.isPlan.subset_of_mem (E.scope_mem_plan d)))
    rw [index_right] at h
    exact ⟨⟨e, h⟩, rfl⟩
  · rintro ⟨e, rfl⟩
    rw [index_right]
    exact e.2

theorem no_full (z : Boundary D E w) : (index D E w z).1 ≠ A := by
  rcases ProfileFaceUnion.covered w.f w.g z with ⟨d, rfl⟩ | ⟨e, rfl⟩
  · intro h
    have hs := D.isPlan.subset_of_mem (D.scope_mem_plan d)
    change D.scope d = A at h
    rw [h] at hs
    exact Finset.notMem_erase s.a A (hs s.ha)
  · rw [index_right]
    intro h
    have hs := E.isPlan.subset_of_mem (E.scope_mem_plan e)
    change E.scope e = A at h
    rw [h] at hs
    exact Finset.notMem_erase s.b A (hs s.hb)

variable (hD : D.plan = s.left) (hE : E.plan = s.right)

include hD hE in
theorem index_mem (z : Boundary D E w) : index D E w z ∈ Plan.gradedPlan s.plan := by
  rcases ProfileFaceUnion.covered w.f w.g z with ⟨d, rfl⟩ | ⟨e, rfl⟩
  · obtain ⟨hm, hp, hc⟩ := Plan.mem_gradedPlan.mp (D.cell_mem d)
    rw [hD] at hm
    exact Plan.mem_gradedPlan.mpr ⟨Finset.mem_union_left _ (Finset.mem_union_left _ hm), hp, hc⟩
  · rw [index_right]
    obtain ⟨hm, hp, hc⟩ := Plan.mem_gradedPlan.mp (E.cell_mem e)
    rw [hE] at hm
    exact Plan.mem_gradedPlan.mpr ⟨Finset.mem_union_left _ (Finset.mem_union_right _ hm), hp, hc⟩

section
variable {s}

noncomputable def enumeration : Boundary D E w ≃ Fin (Fintype.card (Boundary D E w)) :=
  ProfileBoundaryOrder.enumeration w.f w.g w.f_mono w.g_mono

end

/-- The ordered proper boundary, before installing full-scope cells. -/
noncomputable def scheme : CellScheme A where
  plan := s.plan
  isPlan := isPlan s
  card := Fintype.card (Boundary D E w)
  cell d := index D E w ((enumeration D E w).symm d)
  cell_mem _ := index_mem s D E w hD hE _

theorem scope_proper (c : Cell (scheme s D E w hD hE)) :
    (scheme s D E w hD hE).scope c ≠ A :=
  no_full s D E w ((enumeration D E w).symm c)

noncomputable def leftCell (d : Cell D) : Cell (scheme s D E w hD hE) :=
  enumeration D E w (ProfileFaceUnion.left w.g d)

noncomputable def rightCell (e : Cell E) : Cell (scheme s D E w hD hE) :=
  enumeration D E w (ProfileFaceUnion.right w.f w.g e)

theorem left_index (d : Cell D) :
    (scheme s D E w hD hE).cell (leftCell s D E w hD hE d) = D.cell d := by
  change index D E w ((enumeration D E w).symm (enumeration D E w _)) = _
  rw [Equiv.symm_apply_apply]
  rfl

theorem right_index (e : Cell E) :
    (scheme s D E w hD hE).cell (rightCell s D E w hD hE e) = E.cell e := by
  change index D E w ((enumeration D E w).symm (enumeration D E w _)) = _
  rw [Equiv.symm_apply_apply, index_right]

theorem left_order : StrictMono (leftCell s D E w hD hE) :=
  ProfileBoundaryOrder.enumeration_left w.f w.g w.f_mono w.g_mono

theorem right_order : StrictMono (rightCell s D E w hD hE) :=
  ProfileBoundaryOrder.enumeration_right w.f w.g w.f_mono w.g_mono

theorem left_exhaustive (c : Cell (scheme s D E w hD hE))
    (hc : (scheme s D E w hD hE).scope c ⊆ A.erase s.a) :
    ∃ d, leftCell s D E w hD hE d = c := by
  obtain ⟨d, hd⟩ := inside_left s D E w ((enumeration D E w).symm c) hc
  exact ⟨d, (congrArg (enumeration D E w) hd).trans ((enumeration D E w).apply_symm_apply c)⟩

theorem right_exhaustive (c : Cell (scheme s D E w hD hE))
    (hc : (scheme s D E w hD hE).scope c ⊆ A.erase s.b) :
    ∃ e, rightCell s D E w hD hE e = c := by
  obtain ⟨e, he⟩ := inside_right s D E w ((enumeration D E w).symm c) hc
  exact ⟨e, (congrArg (enumeration D E w) he).trans ((enumeration D E w).apply_symm_apply c)⟩

theorem overlap (d : Cell D) (e : Cell E) :
    leftCell s D E w hD hE d = rightCell s D E w hD hE e ↔
      ∃ i, w.f i = d ∧ w.g i = e := by
  change enumeration D E w _ = enumeration D E w _ ↔ _
  rw [Equiv.apply_eq_iff_eq]
  exact ProfileFaceUnion.overlap w.f w.g d e

noncomputable def leftBelow (d : Cell D) : D.below (D.cell d) ≃
    (scheme s D E w hD hE).below ((scheme s D E w hD hE).cell (leftCell s D E w hD hE d)) :=
  Equiv.ofBijective (fun e => ⟨leftCell s D E w hD hE e.1, by
    rw [left_index, left_index]
    exact e.2⟩) ⟨by
    intro e f h
    exact Subtype.ext ((left_order s D E w hD hE).injective (congrArg Subtype.val h)), by
    intro e
    have he := e.2.trans (show GradedLe
      ((scheme s D E w hD hE).cell (leftCell s D E w hD hE d)) (D.cell d) from by
      rw [left_index]
      exact GradedLe.refl _)
    obtain ⟨f, hf⟩ := (below_left s D E w d ((enumeration D E w).symm e.1)).mp he
    exact ⟨f, Subtype.ext ((congrArg (enumeration D E w) hf).trans
      ((enumeration D E w).apply_symm_apply e.1))⟩⟩

noncomputable def rightBelow (d : Cell E) : E.below (E.cell d) ≃
    (scheme s D E w hD hE).below ((scheme s D E w hD hE).cell (rightCell s D E w hD hE d)) :=
  Equiv.ofBijective (fun e => ⟨rightCell s D E w hD hE e.1, by
    rw [right_index, right_index]
    exact e.2⟩) ⟨by
    intro e f h
    exact Subtype.ext ((right_order s D E w hD hE).injective (congrArg Subtype.val h)), by
    intro e
    have he := e.2.trans (show GradedLe
      ((scheme s D E w hD hE).cell (rightCell s D E w hD hE d)) (E.cell d) from by
      rw [right_index]
      exact GradedLe.refl _)
    obtain ⟨f, hf⟩ := (below_right s D E w d ((enumeration D E w).symm e.1)).mp he
    exact ⟨f, Subtype.ext ((congrArg (enumeration D E w) hf).trans
      ((enumeration D E w).apply_symm_apply e.1))⟩⟩

/-- No new proper graded index is left uninhabited by the boundary. -/
theorem complete_proper (hDc : D.IsComplete) (hEc : E.IsComplete)
    {BJ : Finset ι × ℕ} (hBJ : BJ ∈ Plan.gradedPlan s.plan) (hB : BJ.1 ≠ A) :
    ∃ c, (scheme s D E w hD hE).cell c = BJ := by
  rcases proper_index_cover s hBJ hB with hl | hr
  · rw [← hD] at hl
    obtain ⟨d, hd⟩ := hDc BJ hl
    exact ⟨leftCell s D E w hD hE d, (left_index s D E w hD hE d).trans hd⟩
  · rw [← hE] at hr
    obtain ⟨e, he⟩ := hEc BJ hr
    exact ⟨rightCell s D E w hD hE e, (right_index s D E w hD hE e).trans he⟩

end VaughtConjecture.Knight.AmalgamatedBoundary

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.AmalgamatedBoundaryRows
section _Consolidated_007

/-! # Literal semantics on a uniformly ordered proper boundary

The two inherited tables are glued on their exact occurrence overlap.
No display is recoded and no faithful transformations are composed.
Only equality of the shared source rows is required for row installation.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.AmalgamatedBoundaryRows

open AmalgamationPlan AmalgamatedBoundaryPlan AmalgamatedBoundary
open Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι]

open Classical in
/-- Extend a semantic row by bottom outside its actual lower domain. -/
noncomputable def total {B : Finset ι} {D : CellScheme B} (sem : Semantics D)
    (c d : Cell D) : ExtOrd :=
  if h : GradedLe (D.cell d) (D.cell c) then sem.E c ⟨d, h⟩ else ⊥

theorem total_below {B : Finset ι} {D : CellScheme B} (sem : Semantics D)
    (c : Cell D) (d : D.below (D.cell c)) : total sem c d.1 = sem.E c d := by
  rw [total, dite_eq_left d.2]
  exact congrArg (sem.E c) (Subtype.ext rfl)

theorem total_outside {B : Finset ι} {D : CellScheme B} (sem : Semantics D)
    (c d : Cell D) (h : ¬ GradedLe (D.cell d) (D.cell c)) : total sem c d = ⊥ := by
  simp only [total, dite_eq_right h]

section Push
variable {B C : Finset ι} {D : CellScheme B} {K : CellScheme C}
variable (f : Cell D → Cell K) (hf : Function.Injective f)
variable (hi : ∀ d, K.cell (f d) = D.cell d) (sem : Semantics D)

noncomputable def pushRow (c : Cell D) : Cell K → ExtOrd :=
  Function.extend f (total sem c) (fun _ => ⊥)

include hf in
theorem pushRow_at (c d : Cell D) : pushRow f sem c (f d) = total sem c d :=
  hf.extend_apply _ _ _

include hf hi in
theorem pushRow_outside (c : Cell D) (z : Cell K)
    (hz : ¬ GradedLe (K.cell z) (D.cell c)) : pushRow f sem c z = ⊥ := by
  classical
  by_cases h : ∃ d, f d = z
  · obtain ⟨d, rfl⟩ := h
    rw [pushRow_at f hf]
    apply total_outside
    simpa only [hi] using hz
  · exact Function.extend_apply' _ _ _ h

end Push

variable {A : Finset ι} (s : Step A)
variable (D : CellScheme (A.erase s.a)) (E : CellScheme (A.erase s.b))
variable {k : ℕ} (w : Overlap D E k) (hD : D.plan = s.left) (hE : E.plan = s.right)
variable (semD : Semantics D) (semE : Semantics E)

local notation "K" => scheme s D E w hD hE
local notation "l" => leftCell s D E w hD hE
local notation "r" => rightCell s D E w hD hE

/-- Source equality on all shared occurrences, including every auxiliary. -/
def Compatible : Prop :=
  ∀ i j, total semD (w.f i) (w.f j) = total semE (w.g i) (w.g j)

theorem shared_cell (i : Fin k) : l (w.f i) = r (w.g i) :=
  (overlap s D E w hD hE _ _).mpr ⟨i, rfl, rfl⟩

theorem covered (c : Cell K) : (∃ d, l d = c) ∨ ∃ e, r e = c := by
  rcases ProfileFaceUnion.covered w.f w.g ((enumeration D E w).symm c) with
    ⟨d, hd⟩ | ⟨e, he⟩
  · exact Or.inl ⟨d, (congrArg (enumeration D E w) hd).trans
      ((enumeration D E w).apply_symm_apply c)⟩
  · exact Or.inr ⟨e, (congrArg (enumeration D E w) he).trans
      ((enumeration D E w).apply_symm_apply c)⟩

theorem pushRow_shared (hc : Compatible s D E w semD semE) (i : Fin k) :
    pushRow l semD (w.f i) = pushRow r semE (w.g i) := by
  funext z
  by_cases hz : GradedLe ((K).cell z) (D.cell (w.f i))
  · have hzl : GradedLe ((K).cell z) ((K).cell (l (w.f i))) := by
      rw [left_index]
      exact hz
    obtain ⟨d, hd⟩ := (leftBelow s D E w hD hE (w.f i)).surjective ⟨z, hzl⟩
    have he : l d.1 = z := congrArg Subtype.val hd
    have hdc : D.scope d.1 ⊆ A.erase s.b := by
      have hs := d.2.1
      change D.scope d.1 ⊆ (D.cell (w.f i)).1 at hs
      have hs' : (D.cell (w.f i)).1 ⊆ (E.cell (w.g i)).1 :=
        subset_of_eq (congrArg Prod.fst (w.shared i))
      exact hs.trans (hs'.trans (E.isPlan.subset_of_mem (E.scope_mem_plan _)))
    obtain ⟨j, hj⟩ := w.left_exhaustive d.1 hdc
    rw [← he, ← hj, pushRow_at l (left_order s D E w hD hE).injective,
      shared_cell, pushRow_at r (right_order s D E w hD hE).injective]
    exact hc i j
  · rw [pushRow_outside l (left_order s D E w hD hE).injective
      (left_index s D E w hD hE) semD _ _ hz,
      pushRow_outside r (right_order s D E w hD hE).injective
      (right_index s D E w hD hE) semE]
    rwa [← w.shared]

noncomputable def table (c : Cell K) : Cell K → ExtOrd :=
  ProfileFaceUnion.paste w.g (pushRow l semD) (pushRow r semE)
    ((enumeration D E w).symm c)

theorem table_left (c d : Cell D) : table s D E w hD hE semD semE (l c) (l d) =
    total semD c d := by
  change ProfileFaceUnion.paste w.g (pushRow l semD) (pushRow r semE)
    ((enumeration D E w).symm
    (enumeration D E w (ProfileFaceUnion.left w.g c))) (l d) = _
  rw [Equiv.symm_apply_apply]
  exact pushRow_at l (left_order s D E w hD hE).injective semD c d

theorem table_right (hc : Compatible s D E w semD semE) (c d : Cell E) :
    table s D E w hD hE semD semE (r c) (r d) = total semE c d := by
  change ProfileFaceUnion.paste w.g (pushRow l semD) (pushRow r semE)
    ((enumeration D E w).symm
    (enumeration D E w (ProfileFaceUnion.right w.f w.g c))) (r d) = _
  rw [Equiv.symm_apply_apply, ProfileFaceUnion.paste_right w.f w.g
    (pushRow_shared s D E w hD hE semD semE hc)]
  exact pushRow_at r (right_order s D E w hD hE).injective semE c d

variable (hc : Compatible s D E w semD semE)

include hc in
theorem table_orderly (c : Cell K) (d : (K).below ((K).cell c)) :
    table s D E w hD hE semD semE c d.1 =
      extVisibilityReplace (table s D E w hD hE semD semE c d.1)
        ((K).grade d.1) ((K).grade d.1) := by
  rcases covered s D E w hD hE c with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · obtain ⟨e, rfl⟩ := (leftBelow s D E w hD hE c).surjective d
    change table s D E w hD hE semD semE (l c) (l e.1) =
      extVisibilityReplace (table s D E w hD hE semD semE (l c) (l e.1))
        ((K).cell (l e.1)).2 ((K).cell (l e.1)).2
    rw [table_left, total_below, left_index]
    exact semD.orderly c e
  · obtain ⟨e, rfl⟩ := (rightBelow s D E w hD hE c).surjective d
    change table s D E w hD hE semD semE (r c) (r e.1) =
      extVisibilityReplace (table s D E w hD hE semD semE (r c) (r e.1))
        ((K).cell (r e.1)).2 ((K).cell (r e.1)).2
    rw [table_right s D E w hD hE semD semE hc, total_below, right_index]
    exact semE.orderly c e

/-- Both rows are copied literally; the common rows agree by compatibility. -/
noncomputable def rows : Semantics K where
  E c d := table s D E w hD hE semD semE c d.1
  orderly := table_orderly s D E w hD hE semD semE hc

theorem rows_left (c : Cell D) (d : D.below (D.cell c)) :
    (rows s D E w hD hE semD semE hc).E (l c) (leftBelow s D E w hD hE c d) =
      semD.E c d :=
  (table_left s D E w hD hE semD semE c d.1).trans (total_below semD c d)

theorem rows_right (c : Cell E) (d : E.below (E.cell c)) :
    (rows s D E w hD hE semD semE hc).E (r c) (rightBelow s D E w hD hE c d) =
      semE.E c d :=
  (table_right s D E w hD hE semD semE hc c d.1).trans (total_below semE c d)

end VaughtConjecture.Knight.AmalgamatedBoundaryRows

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.AmalgamatedBoundarySemantics
section _Consolidated_008

/-! # Uniform semantic assembly of two exact inherited faces

The constructed proper boundary is coded and consistent when its two faces
are. A whole boundary labelling respects exactly when its two face
restrictions respect. Every lifting clause with a proper upper scope
transfers from one old face at the original cap. Full-target lifting and
full-scope profile rows are not supplied by this module.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.AmalgamatedBoundarySemantics

open AmalgamationPlan AmalgamatedBoundaryPlan AmalgamatedBoundary AmalgamatedBoundaryRows
open Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} (s : Step A)
variable (D : CellScheme (A.erase s.a)) (E : CellScheme (A.erase s.b))
variable {k : ℕ} (w : Overlap D E k) (hD : D.plan = s.left) (hE : E.plan = s.right)
variable (semD : Semantics D) (semE : Semantics E)
variable (hc : Compatible s D E w semD semE)

local notation "K" => scheme s D E w hD hE
local notation "l" => leftCell s D E w hD hE
local notation "r" => rightCell s D E w hD hE
local notation "sem" => rows s D E w hD hE semD semE hc

noncomputable def leftFace : ExactSemanticFace semD sem where
  map := ⟨l, (left_order s D E w hD hE).injective⟩
  index := left_index s D E w hD hE
  exhaustive := left_exhaustive s D E w hD hE
  row := rows_left s D E w hD hE semD semE hc

noncomputable def rightFace : ExactSemanticFace semE sem where
  map := ⟨r, (right_order s D E w hD hE).injective⟩
  index := right_index s D E w hD hE
  exhaustive := right_exhaustive s D E w hD hE
  row := rows_right s D E w hD hE semD semE hc

theorem consistent (hd : semD.IsConsistent) (he : semE.IsConsistent) : (sem).IsConsistent := by
  intro c
  rcases covered s D E w hD hE c with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · exact (leftFace s D E w hD hE semD semE hc).consistent_at hd c
  · exact (rightFace s D E w hD hE semD semE hc).consistent_at he c

theorem coded (hd : semD.IsCoded) (he : semE.IsCoded) : (sem).IsCoded := by
  intro c d
  rcases covered s D E w hD hE c with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · exact (leftFace s D E w hD hE semD semE hc).coded_at hd c d
  · exact (rightFace s D E w hD hE semD semE hc).coded_at he c d

/-- There are no additional cross-face lawfulness conditions on the proper
boundary: every locality and availability target is inherited. -/
theorem respects_iff (p : Cell K → ExtOrd) : RespectsSemantics sem p ↔
    RespectsSemantics semD (p ∘ l) ∧ RespectsSemantics semE (p ∘ r) := by
  constructor
  · intro hp
    exact ⟨(leftFace s D E w hD hE semD semE hc).restrict hp,
      (rightFace s D E w hD hE semD semE hc).restrict hp⟩
  · rintro ⟨hpD, hpE⟩
    constructor
    · intro c
      rcases covered s D E w hD hE c with ⟨c, rfl⟩ | ⟨c, rfl⟩
      · change p (l c) = extVisibilityReplace (p (l c))
          ((K).cell (l c)).2 ((K).cell (l c)).2
        rw [left_index]
        exact hpD.orderly c
      · change p (r c) = extVisibilityReplace (p (r c))
          ((K).cell (r c)).2 ((K).cell (r c)).2
        rw [right_index]
        exact hpE.orderly c
    · intro c
      rcases covered s D E w hD hE c with ⟨c, rfl⟩ | ⟨c, rfl⟩
      · exact (leftFace s D E w hD hE semD semE hc).locality_of_restrict hpD c
      · exact (rightFace s D E w hD hE semD semE hc).locality_of_restrict hpE c
    · intro c e hs hg
      rcases covered s D E w hD hE e with ⟨e, rfl⟩ | ⟨e, rfl⟩
      · exact (leftFace s D E w hD hE semD semE hc).availability_at hpD c e hs hg
      · exact (rightFace s D E w hD hE semD semE hc).availability_at hpE c e hs hg

noncomputable def paste (p : Cell D → ExtOrd) (q : Cell E → ExtOrd) : Cell K → ExtOrd :=
  ProfileFaceUnion.paste w.g p q ∘ (enumeration D E w).symm

theorem paste_left (p : Cell D → ExtOrd) (q : Cell E → ExtOrd) (d : Cell D) :
    paste s D E w hD hE p q (l d) = p d := by
  change ProfileFaceUnion.paste w.g p q ((enumeration D E w).symm
    (enumeration D E w (ProfileFaceUnion.left w.g d))) = p d
  rw [Equiv.symm_apply_apply]
  rfl

theorem paste_right (p : Cell D → ExtOrd) (q : Cell E → ExtOrd)
    (h : ∀ i, p (w.f i) = q (w.g i)) (e : Cell E) :
    paste s D E w hD hE p q (r e) = q e := by
  change ProfileFaceUnion.paste w.g p q ((enumeration D E w).symm
    (enumeration D E w (ProfileFaceUnion.right w.f w.g e))) = q e
  rw [Equiv.symm_apply_apply]
  exact ProfileFaceUnion.paste_right w.f w.g h e

theorem paste_respects {p : Cell D → ExtOrd} {q : Cell E → ExtOrd}
    (hp : RespectsSemantics semD p) (hq : RespectsSemantics semE q)
    (h : ∀ i, p (w.f i) = q (w.g i)) :
    RespectsSemantics sem (paste s D E w hD hE p q) := by
  apply (respects_iff s D E w hD hE semD semE hc _).mpr
  constructor
  · simpa only [Function.comp_def, paste_left] using hp
  · simpa only [Function.comp_def, paste_right s D E w hD hE p q h] using hq

/-- Two whole faces have a lawful simultaneous boundary section exactly
when every shared label agrees. No common whole completion is assumed. -/
theorem section_iff {p : Cell D → ExtOrd} {q : Cell E → ExtOrd}
    (hp : RespectsSemantics semD p) (hq : RespectsSemantics semE q) :
    (∃ t, RespectsSemantics sem t ∧ (∀ d, t (l d) = p d) ∧ ∀ e, t (r e) = q e) ↔
      ∀ i, p (w.f i) = q (w.g i) := by
  constructor
  · rintro ⟨t, _, hl, hr⟩ i
    exact (hl _).symm.trans ((congrArg t (shared_cell s D E w hD hE i)).trans (hr _))
  · intro h
    exact ⟨paste s D E w hD hE p q,
      paste_respects s D E w hD hE semD semE hc hp hq h,
      paste_left s D E w hD hE p q, paste_right s D E w hD hE p q h⟩

theorem section_unique {p q : Cell K → ExtOrd}
    (hl : ∀ d, p (l d) = q (l d)) (hr : ∀ e, p (r e) = q (r e)) : p = q := by
  funext c
  rcases covered s D E w hD hE c with ⟨d, rfl⟩ | ⟨e, rfl⟩
  · exact hl d
  · exact hr e

/-- All proper-upper lifting clauses are discharged by the inherited
bountifulness, retaining every auxiliary and the original ambient cap. -/
theorem proper_lift (hd : semD.IsBountiful) (he : semE.IsBountiful)
    {CI BJ : Finset ι × ℕ} (hCI : CI ∈ Plan.gradedPlan (K).plan)
    (hBJ : BJ ∈ Plan.gradedPlan (K).plan) (h : GradedLe CI BJ) (hne : CI ≠ BJ)
    (hB : BJ.1 ≠ A) (p : (K).below CI → ExtOrd) (q : (K).below BJ → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow sem CI p) (hq : RespectsSemanticsBelow sem BJ q)
    (hγ : extVisibilityReplace γ BJ.2 BJ.2 = γ)
    (ha : ∀ d, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q', RespectsSemanticsBelow sem BJ q' ∧
      (∀ d, min (q' d) γ = min (q d) γ) ∧
      ∀ d, q' (CellScheme.below.mono h d) = p d := by
  rcases proper_pair_cover s hCI hBJ h hB with hleft | hright
  · have hbs := s.left_plan.subset_of_mem (Plan.mem_gradedPlan.mp hleft.2).1
    rw [← hD] at hleft
    exact (leftFace s D E w hD hE semD semE hc).lift hbs hleft.1 hleft.2 h hne hd
      p q γ hp hq hγ ha
  · have hbs := s.right_plan.subset_of_mem (Plan.mem_gradedPlan.mp hright.2).1
    rw [← hE] at hright
    exact (rightFace s D E w hD hE semD semE hc).lift hbs hright.1 hright.2 h hne he
      p q γ hp hq hγ ha

end VaughtConjecture.Knight.AmalgamatedBoundarySemantics

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.GradeOneSourceCarrier
section _Consolidated_009

/-! # Actual occurrences for the first supported controller layer

Append exactly the constructed normalized family to the proper grade-one
boundary. The old cells keep their enumeration and complete lower domains.
There are no lower positive full-scope grades and no mute higher placeholders.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.GradeOneSourceCarrier

open AmalgamationPlan Transform Value ExtOrd GradeOneBoundaryFamily

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 0 < A.card)

noncomputable def scheme : CellScheme A where
  plan := D.plan
  isPlan := D.isPlan
  card := D.card + Fintype.card (Profile sem)
  cell := Fin.addCases D.cell (fun _ => (A, 1))
  cell_mem c := by
    refine Fin.addCases ?_ ?_ c
    · intro d; simpa only [Fin.addCases_left] using D.cell_mem d
    · intro q
      simp only [Fin.addCases_right]
      exact Plan.mem_gradedPlan.mpr ⟨D.isPlan.domain_mem, Nat.one_pos, hA⟩

abbrev Occ := Cell D ⊕ Profile sem

noncomputable def enumeration : Occ sem ≃ Cell (scheme sem hA) :=
  (Equiv.sumCongr (Equiv.refl _) (Fintype.equivFin (Profile sem))).trans finSumFinEquiv

noncomputable def toCell (d : Occ sem) : Cell (scheme sem hA) := enumeration sem hA d
noncomputable def toOcc (d : Cell (scheme sem hA)) : Occ sem := (enumeration sem hA).symm d

@[simp] theorem toOcc_toCell (d : Occ sem) : toOcc sem hA (toCell sem hA d) = d :=
  (enumeration sem hA).symm_apply_apply d

@[simp] theorem toCell_toOcc (d : Cell (scheme sem hA)) : toCell sem hA (toOcc sem hA d) = d :=
  (enumeration sem hA).apply_symm_apply d

def index : Occ sem → Finset ι × ℕ
  | .inl d => D.cell d
  | .inr _ => (A, 1)

theorem cell_toCell (d : Occ sem) : (scheme sem hA).cell (toCell sem hA d) = index sem d := by
  cases d with
  | inl d =>
    change Fin.addCases D.cell (fun _ => (A, 1))
      (Fin.castAdd (Fintype.card (Profile sem)) d) = D.cell d
    exact Fin.addCases_left d
  | inr q =>
    change Fin.addCases D.cell (fun _ => (A, 1))
      (Fin.natAdd D.card (Fintype.equivFin (Profile sem) q)) = (A, 1)
    exact Fin.addCases_right (Fintype.equivFin (Profile sem) q)

theorem cell_eq (d : Cell (scheme sem hA)) :
    (scheme sem hA).cell d = index sem (toOcc sem hA d) := by
  rw [← cell_toCell, toCell_toOcc]

theorem old_order : StrictMono (fun d : Cell D => toCell sem hA (.inl d)) :=
  Fin.strictMono_castAdd _

variable (hproper : ∀ d : Cell D, D.scope d ≠ A)

include hproper in
theorem below_old (x : Occ sem) (c : Cell D)
    (h : GradedLe (index sem x) (D.cell c)) :
    ∃ d : D.below (D.cell c), x = .inl d.1 := by
  cases x with
  | inl d => exact ⟨⟨d, h⟩, rfl⟩
  | inr q => exact False.elim (hproper c (Finset.Subset.antisymm
      (D.isPlan.subset_of_mem (D.scope_mem_plan c)) h.1))

noncomputable def ownerEquiv (c : Cell D) :
    D.below (D.cell c) ≃ (scheme sem hA).below ((scheme sem hA).cell (toCell sem hA (.inl c))) :=
  Equiv.ofBijective
    (fun d => ⟨toCell sem hA (.inl d.1), by simpa only [cell_toCell, index] using d.2⟩)
    ⟨by
      intro d e h
      exact Subtype.ext ((old_order sem hA).injective (congrArg Subtype.val h)), by
      intro e
      have he : GradedLe (index sem (toOcc sem hA e.1)) (D.cell c) := by
        simpa only [cell_eq, toOcc_toCell, index] using e.2
      obtain ⟨d, hd⟩ := below_old sem hproper _ c he
      refine ⟨d, Subtype.ext ?_⟩
      change toCell sem hA (.inl d.1) = e.1
      rw [← hd, toCell_toOcc]⟩

theorem ownerEquiv_val (c : Cell D) (d : D.below (D.cell c)) :
    (ownerEquiv sem hA hproper c d).1 = toCell sem hA (.inl d.1) := rfl

noncomputable def oldTable : Occ sem → Occ sem → ExtOrd
  | .inl c, .inl d => AmalgamatedBoundaryRows.total sem c d
  | _, _ => ⊥

include hproper in
theorem oldTable_visible (c d : Occ sem) (h : GradedLe (index sem d) (index sem c)) :
    SelfVis (index sem d).2 (oldTable sem c d) := by
  cases c with
  | inl c =>
    obtain ⟨e, rfl⟩ := below_old sem hproper d c h
    change SelfVis (D.grade e.1) (AmalgamatedBoundaryRows.total sem c e.1)
    rw [AmalgamatedBoundaryRows.total_below]
    exact (sem.orderly c e).symm
  | inr q => cases d <;> exact selfVis_bot _

noncomputable def base : Semantics (scheme sem hA) where
  E c d := oldTable sem (toOcc sem hA c) (toOcc sem hA d.1)
  orderly c d := by
    have h : GradedLe (index sem (toOcc sem hA d.1)) (index sem (toOcc sem hA c)) := by
      simpa only [← cell_eq] using d.2
    have hv := oldTable_visible sem hproper _ _ h
    change oldTable sem (toOcc sem hA c) (toOcc sem hA d.1) =
      extVisibilityReplace (oldTable sem (toOcc sem hA c) (toOcc sem hA d.1))
      ((scheme sem hA).cell d.1).2
      ((scheme sem hA).cell d.1).2
    simpa only [cell_eq] using hv.symm

theorem base_old (c : Cell D) (d : D.below (D.cell c)) :
    (base sem hA hproper).E (toCell sem hA (.inl c)) (ownerEquiv sem hA hproper c d) =
      sem.E c d := by
  change oldTable sem (toOcc sem hA (toCell sem hA (.inl c)))
    (toOcc sem hA (ownerEquiv sem hA hproper c d).1) = _
  rw [ownerEquiv_val, toOcc_toCell, toOcc_toCell]
  exact AmalgamatedBoundaryRows.total_below sem c d

theorem base_respects_iff (c : Cell D)
    (p : (scheme sem hA).below ((scheme sem hA).cell (toCell sem hA (.inl c))) → ExtOrd) :
    RespectsSemanticsBelow (base sem hA hproper) _ p ↔
      RespectsSemanticsBelow sem (D.cell c) (p ∘ ownerEquiv sem hA hproper c) := by
  have h := respects_iff_of_equiv (sem' := sem) (sem := base sem hA hproper)
    (ownerEquiv sem hA hproper c)
    (fun d => (congrArg Prod.snd (cell_toCell sem hA (.inl d.1))).symm)
    (fun d e => ?_) (fun b d hd => ?_) (p ∘ ownerEquiv sem hA hproper c)
  · have he : (p ∘ ownerEquiv sem hA hproper c) ∘
        (ownerEquiv sem hA hproper c).symm = p := by
      funext d; simp only [Function.comp_apply, Equiv.apply_symm_apply]
    rw [he] at h
    exact h.symm
  · change D.scope d.1 ⊆ D.scope e.1 ↔
      ((scheme sem hA).cell (toCell sem hA (.inl d.1))).1 ⊆
      ((scheme sem hA).cell (toCell sem hA (.inl e.1))).1
    rw [cell_toCell, cell_toCell]
    rfl
  · exact (base_old sem hA hproper b.1 d).symm

theorem grade_one (hg : ∀ d : Cell D, D.grade d = 1) (c : Cell (scheme sem hA)) :
    (scheme sem hA).grade c = 1 := by
  change ((scheme sem hA).cell c).2 = 1
  rw [cell_eq]
  cases toOcc sem hA c with
  | inl d => exact hg d
  | inr q => rfl

include hproper in
theorem old_not_full (d : Cell D) :
    (scheme sem hA).cell (toCell sem hA (.inl d)) ≠ (A, 1) := by
  rw [cell_toCell]
  exact fun he => hproper d (congrArg Prod.fst he)

noncomputable def controller (q : Profile sem) :
    SourcePrefixLayer.Controller (scheme sem hA) 1 :=
  ⟨toCell sem hA (.inr q), cell_toCell sem hA (.inr q)⟩

noncomputable def controllerEquiv :
    Profile sem ≃ SourcePrefixLayer.Controller (scheme sem hA) 1 :=
  Equiv.ofBijective (controller sem hA) ⟨by
    intro p q hpq
    have h := (enumeration sem hA).injective (congrArg Subtype.val hpq)
    exact Sum.inr.inj h, by
    intro c
    have hc := c.2
    rw [cell_eq] at hc
    cases he : toOcc sem hA c.1 with
    | inl d =>
      rw [he] at hc
      exact False.elim (hproper d (congrArg Prod.fst hc))
    | inr q =>
      refine ⟨q, Subtype.ext ?_⟩
      change toCell sem hA (.inr q) = c.1
      rw [← he, toCell_toOcc]⟩

end VaughtConjecture.Knight.GradeOneSourceCarrier

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.OrderedFaceBoundary
section _Consolidated_010

/-! # Ordered inherited boundary for two arbitrary visible faces

Generalizes the occurrence construction of `AmalgamatedBoundary` beyond coatom
geometry. The common plan is supplied, every occurrence of both inputs is retained,
and exactly the specified overlap is identified. Both original orders and complete
lower domains are preserved. No cells at new mixed indices are constructed here.

This is the ordered-boundary part of new25, not a receiving probe.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.OrderedFaceBoundary

open AmalgamationPlan
open AmalgamatedBoundary (Overlap)

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
variable (D : CellScheme B) (E : CellScheme C)
variable {k : ℕ} (w : Overlap D E k)

abbrev Boundary := ProfileFaceUnion.Carrier (X := Cell D) w.g

noncomputable def index : Boundary D E w → Finset ι × ℕ :=
  ProfileFaceUnion.paste w.g D.cell E.cell

theorem index_left (d : Cell D) :
    index D E w (ProfileFaceUnion.left w.g d) = D.cell d := rfl

theorem index_right (e : Cell E) :
    index D E w (ProfileFaceUnion.right w.f w.g e) = E.cell e :=
  ProfileFaceUnion.paste_right w.f w.g w.shared e

theorem inside_left (z : Boundary D E w) (hz : (index D E w z).1 ⊆ B) :
    ∃ d, ProfileFaceUnion.left w.g d = z := by
  rcases ProfileFaceUnion.covered w.f w.g z with ⟨d, rfl⟩ | ⟨e, rfl⟩
  · exact ⟨d, rfl⟩
  · rw [index_right] at hz
    obtain ⟨i, rfl⟩ := w.right_exhaustive e hz
    exact ⟨w.f i, (ProfileFaceUnion.right_shared w.f w.g i).symm⟩

theorem inside_right (z : Boundary D E w) (hz : (index D E w z).1 ⊆ C) :
    ∃ e, ProfileFaceUnion.right w.f w.g e = z := by
  rcases ProfileFaceUnion.covered w.f w.g z with ⟨d, rfl⟩ | ⟨e, rfl⟩
  · obtain ⟨i, rfl⟩ := w.left_exhaustive d hz
    exact ⟨w.g i, ProfileFaceUnion.right_shared w.f w.g i⟩
  · exact ⟨e, rfl⟩

theorem below_left (d : Cell D) (z : Boundary D E w) :
    GradedLe (index D E w z) (D.cell d) ↔
      ∃ e : D.below (D.cell d), ProfileFaceUnion.left w.g e.1 = z := by
  constructor
  · intro h
    obtain ⟨e, rfl⟩ := inside_left D E w z
      (h.1.trans (D.isPlan.subset_of_mem (D.scope_mem_plan d)))
    exact ⟨⟨e, h⟩, rfl⟩
  · rintro ⟨e, rfl⟩
    exact e.2

theorem below_right (d : Cell E) (z : Boundary D E w) :
    GradedLe (index D E w z) (E.cell d) ↔
      ∃ e : E.below (E.cell d), ProfileFaceUnion.right w.f w.g e.1 = z := by
  constructor
  · intro h
    obtain ⟨e, rfl⟩ := inside_right D E w z
      (h.1.trans (E.isPlan.subset_of_mem (E.scope_mem_plan d)))
    rw [index_right] at h
    exact ⟨⟨e, h⟩, rfl⟩
  · rintro ⟨e, rfl⟩
    rw [index_right]
    exact e.2

variable (R : Finset (Finset ι)) (hR : Plan.IsPlan A R)
variable (hD : D.plan ⊆ R) (hE : E.plan ⊆ R)

include hD hE in
theorem index_mem (z : Boundary D E w) : index D E w z ∈ Plan.gradedPlan R := by
  rcases ProfileFaceUnion.covered w.f w.g z with ⟨d, rfl⟩ | ⟨e, rfl⟩
  · obtain ⟨hm, hp, hc⟩ := Plan.mem_gradedPlan.mp (D.cell_mem d)
    exact Plan.mem_gradedPlan.mpr ⟨hD hm, hp, hc⟩
  · rw [index_right]
    obtain ⟨hm, hp, hc⟩ := Plan.mem_gradedPlan.mp (E.cell_mem e)
    exact Plan.mem_gradedPlan.mpr ⟨hE hm, hp, hc⟩

noncomputable def enumeration : Boundary D E w ≃ Fin (Fintype.card (Boundary D E w)) :=
  ProfileBoundaryOrder.enumeration w.f w.g w.f_mono w.g_mono

/-- The ordered inherited boundary, with no mixed cells installed. -/
noncomputable def scheme : CellScheme A where
  plan := R
  isPlan := hR
  card := Fintype.card (Boundary D E w)
  cell d := index D E w ((enumeration D E w).symm d)
  cell_mem _ := index_mem D E w R hD hE _

noncomputable def leftCell (d : Cell D) : Cell (scheme D E w R hR hD hE) :=
  enumeration D E w (ProfileFaceUnion.left w.g d)

noncomputable def rightCell (e : Cell E) : Cell (scheme D E w R hR hD hE) :=
  enumeration D E w (ProfileFaceUnion.right w.f w.g e)

theorem left_index (d : Cell D) :
    (scheme D E w R hR hD hE).cell (leftCell D E w R hR hD hE d) = D.cell d := by
  change index D E w ((enumeration D E w).symm (enumeration D E w _)) = _
  rw [Equiv.symm_apply_apply]
  rfl

theorem right_index (e : Cell E) :
    (scheme D E w R hR hD hE).cell (rightCell D E w R hR hD hE e) = E.cell e := by
  change index D E w ((enumeration D E w).symm (enumeration D E w _)) = _
  rw [Equiv.symm_apply_apply, index_right]

theorem left_order : StrictMono (leftCell D E w R hR hD hE) :=
  ProfileBoundaryOrder.enumeration_left w.f w.g w.f_mono w.g_mono

theorem right_order : StrictMono (rightCell D E w R hR hD hE) :=
  ProfileBoundaryOrder.enumeration_right w.f w.g w.f_mono w.g_mono

theorem left_exhaustive (c : Cell (scheme D E w R hR hD hE))
    (hc : (scheme D E w R hR hD hE).scope c ⊆ B) :
    ∃ d, leftCell D E w R hR hD hE d = c := by
  obtain ⟨d, hd⟩ := inside_left D E w ((enumeration D E w).symm c) hc
  exact ⟨d, (congrArg (enumeration D E w) hd).trans
    ((enumeration D E w).apply_symm_apply c)⟩

theorem right_exhaustive (c : Cell (scheme D E w R hR hD hE))
    (hc : (scheme D E w R hR hD hE).scope c ⊆ C) :
    ∃ e, rightCell D E w R hR hD hE e = c := by
  obtain ⟨e, he⟩ := inside_right D E w ((enumeration D E w).symm c) hc
  exact ⟨e, (congrArg (enumeration D E w) he).trans
    ((enumeration D E w).apply_symm_apply c)⟩

theorem overlap (d : Cell D) (e : Cell E) :
    leftCell D E w R hR hD hE d = rightCell D E w R hR hD hE e ↔
      ∃ i, w.f i = d ∧ w.g i = e := by
  change enumeration D E w _ = enumeration D E w _ ↔ _
  rw [Equiv.apply_eq_iff_eq]
  exact ProfileFaceUnion.overlap w.f w.g d e

noncomputable def leftBelow (d : Cell D) : D.below (D.cell d) ≃
    (scheme D E w R hR hD hE).below
      ((scheme D E w R hR hD hE).cell (leftCell D E w R hR hD hE d)) :=
  Equiv.ofBijective (fun e => ⟨leftCell D E w R hR hD hE e.1, by
    rw [left_index, left_index]
    exact e.2⟩) ⟨by
    intro e f h
    exact Subtype.ext ((left_order D E w R hR hD hE).injective (congrArg Subtype.val h)), by
    intro e
    have he := e.2.trans (show GradedLe
      ((scheme D E w R hR hD hE).cell (leftCell D E w R hR hD hE d)) (D.cell d) from by
      rw [left_index]
      exact GradedLe.refl _)
    obtain ⟨f, hf⟩ := (below_left D E w d ((enumeration D E w).symm e.1)).mp he
    exact ⟨f, Subtype.ext ((congrArg (enumeration D E w) hf).trans
      ((enumeration D E w).apply_symm_apply e.1))⟩⟩

noncomputable def rightBelow (d : Cell E) : E.below (E.cell d) ≃
    (scheme D E w R hR hD hE).below
      ((scheme D E w R hR hD hE).cell (rightCell D E w R hR hD hE d)) :=
  Equiv.ofBijective (fun e => ⟨rightCell D E w R hR hD hE e.1, by
    rw [right_index, right_index]
    exact e.2⟩) ⟨by
    intro e f h
    exact Subtype.ext ((right_order D E w R hR hD hE).injective (congrArg Subtype.val h)), by
    intro e
    have he := e.2.trans (show GradedLe
      ((scheme D E w R hR hD hE).cell (rightCell D E w R hR hD hE d)) (E.cell d) from by
      rw [right_index]
      exact GradedLe.refl _)
    obtain ⟨f, hf⟩ := (below_right D E w d ((enumeration D E w).symm e.1)).mp he
    exact ⟨f, Subtype.ext ((congrArg (enumeration D E w) hf).trans
      ((enumeration D E w).apply_symm_apply e.1))⟩⟩

/-- Completeness at an old index is inherited; new mixed indices are not claimed complete. -/
theorem complete_on_input (hDc : D.IsComplete) (hEc : E.IsComplete)
    {BJ : Finset ι × ℕ}
    (hBJ : BJ ∈ Plan.gradedPlan D.plan ∨ BJ ∈ Plan.gradedPlan E.plan) :
    ∃ c, (scheme D E w R hR hD hE).cell c = BJ := by
  rcases hBJ with hl | hr
  · obtain ⟨d, hd⟩ := hDc BJ hl
    exact ⟨leftCell D E w R hR hD hE d, (left_index D E w R hR hD hE d).trans hd⟩
  · obtain ⟨e, he⟩ := hEc BJ hr
    exact ⟨rightCell D E w R hR hD hE e, (right_index D E w R hR hD hE e).trans he⟩

end VaughtConjecture.Knight.OrderedFaceBoundary

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.OrderedFaceBoundaryRows
section _Consolidated_011

/-! # Literal semantics on two arbitrary ordered inherited faces

The two inherited tables are glued on their exact occurrence overlap.
No display is recoded and no faithful transformations are composed.
Only equality of the shared source rows is required for row installation.
Generalizes `AmalgamatedBoundaryRows` without requiring coatom geometry.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.OrderedFaceBoundaryRows

open AmalgamationPlan OrderedFaceBoundary Transform Value ExtOrd
open AmalgamatedBoundary (Overlap)
open AmalgamatedBoundaryRows (total total_below pushRow pushRow_at pushRow_outside)

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
variable (D : CellScheme B) (E : CellScheme C)
variable {k : ℕ} (w : Overlap D E k)
variable (R : Finset (Finset ι)) (hR : Plan.IsPlan A R)
variable (hD : D.plan ⊆ R) (hE : E.plan ⊆ R)
variable (semD : Semantics D) (semE : Semantics E)

local notation "K" => scheme D E w R hR hD hE
local notation "l" => leftCell D E w R hR hD hE
local notation "r" => rightCell D E w R hR hD hE

/-- Source equality on all shared occurrences, including every auxiliary. -/
def Compatible : Prop :=
  ∀ i j, total semD (w.f i) (w.f j) = total semE (w.g i) (w.g j)

theorem shared_cell (i : Fin k) : l (w.f i) = r (w.g i) :=
  (overlap D E w R hR hD hE _ _).mpr ⟨i, rfl, rfl⟩

theorem covered (c : Cell K) : (∃ d, l d = c) ∨ ∃ e, r e = c := by
  rcases ProfileFaceUnion.covered w.f w.g ((enumeration D E w).symm c) with
    ⟨d, hd⟩ | ⟨e, he⟩
  · exact Or.inl ⟨d, (congrArg (enumeration D E w) hd).trans
      ((enumeration D E w).apply_symm_apply c)⟩
  · exact Or.inr ⟨e, (congrArg (enumeration D E w) he).trans
      ((enumeration D E w).apply_symm_apply c)⟩

theorem pushRow_shared (hc : Compatible D E w semD semE) (i : Fin k) :
    pushRow l semD (w.f i) = pushRow r semE (w.g i) := by
  funext z
  by_cases hz : GradedLe ((K).cell z) (D.cell (w.f i))
  · have hzl : GradedLe ((K).cell z) ((K).cell (l (w.f i))) := by
      rw [left_index]
      exact hz
    obtain ⟨d, hd⟩ := (leftBelow D E w R hR hD hE (w.f i)).surjective ⟨z, hzl⟩
    have he : l d.1 = z := congrArg Subtype.val hd
    have hdc : D.scope d.1 ⊆ C := by
      have hs := d.2.1
      change D.scope d.1 ⊆ (D.cell (w.f i)).1 at hs
      have hs' : (D.cell (w.f i)).1 ⊆ (E.cell (w.g i)).1 :=
        subset_of_eq (congrArg Prod.fst (w.shared i))
      exact hs.trans (hs'.trans (E.isPlan.subset_of_mem (E.scope_mem_plan _)))
    obtain ⟨j, hj⟩ := w.left_exhaustive d.1 hdc
    rw [← he, ← hj, pushRow_at l (left_order D E w R hR hD hE).injective,
      shared_cell, pushRow_at r (right_order D E w R hR hD hE).injective]
    exact hc i j
  · rw [pushRow_outside l (left_order D E w R hR hD hE).injective
      (left_index D E w R hR hD hE) semD _ _ hz,
      pushRow_outside r (right_order D E w R hR hD hE).injective
      (right_index D E w R hR hD hE) semE]
    rwa [← w.shared]

noncomputable def table (c : Cell K) : Cell K → ExtOrd :=
  ProfileFaceUnion.paste w.g (pushRow l semD) (pushRow r semE)
    ((enumeration D E w).symm c)

theorem table_left (c d : Cell D) : table D E w R hR hD hE semD semE (l c) (l d) =
    total semD c d := by
  change ProfileFaceUnion.paste w.g (pushRow l semD) (pushRow r semE)
    ((enumeration D E w).symm
    (enumeration D E w (ProfileFaceUnion.left w.g c))) (l d) = _
  rw [Equiv.symm_apply_apply]
  exact pushRow_at l (left_order D E w R hR hD hE).injective semD c d

theorem table_right (hc : Compatible D E w semD semE) (c d : Cell E) :
    table D E w R hR hD hE semD semE (r c) (r d) = total semE c d := by
  change ProfileFaceUnion.paste w.g (pushRow l semD) (pushRow r semE)
    ((enumeration D E w).symm
    (enumeration D E w (ProfileFaceUnion.right w.f w.g c))) (r d) = _
  rw [Equiv.symm_apply_apply, ProfileFaceUnion.paste_right w.f w.g
    (pushRow_shared D E w R hR hD hE semD semE hc)]
  exact pushRow_at r (right_order D E w R hR hD hE).injective semE c d

variable (hc : Compatible D E w semD semE)

include hc in
theorem table_orderly (c : Cell K) (d : (K).below ((K).cell c)) :
    table D E w R hR hD hE semD semE c d.1 =
      extVisibilityReplace (table D E w R hR hD hE semD semE c d.1)
        ((K).grade d.1) ((K).grade d.1) := by
  rcases covered D E w R hR hD hE c with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · obtain ⟨e, rfl⟩ := (leftBelow D E w R hR hD hE c).surjective d
    change table D E w R hR hD hE semD semE (l c) (l e.1) =
      extVisibilityReplace (table D E w R hR hD hE semD semE (l c) (l e.1))
        ((K).cell (l e.1)).2 ((K).cell (l e.1)).2
    rw [table_left, total_below, left_index]
    exact semD.orderly c e
  · obtain ⟨e, rfl⟩ := (rightBelow D E w R hR hD hE c).surjective d
    change table D E w R hR hD hE semD semE (r c) (r e.1) =
      extVisibilityReplace (table D E w R hR hD hE semD semE (r c) (r e.1))
        ((K).cell (r e.1)).2 ((K).cell (r e.1)).2
    rw [table_right D E w R hR hD hE semD semE hc, total_below, right_index]
    exact semE.orderly c e

/-- Both rows are copied literally; the common rows agree by compatibility. -/
noncomputable def rows : Semantics K where
  E c d := table D E w R hR hD hE semD semE c d.1
  orderly := table_orderly D E w R hR hD hE semD semE hc

theorem rows_left (c : Cell D) (d : D.below (D.cell c)) :
    (rows D E w R hR hD hE semD semE hc).E (l c) (leftBelow D E w R hR hD hE c d) =
      semD.E c d :=
  (table_left D E w R hR hD hE semD semE c d.1).trans (total_below semD c d)

theorem rows_right (c : Cell E) (d : E.below (E.cell c)) :
    (rows D E w R hR hD hE semD semE hc).E (r c) (rightBelow D E w R hR hD hE c d) =
      semE.E c d :=
  (table_right D E w R hR hD hE semD semE hc c d.1).trans (total_below semE c d)

end VaughtConjecture.Knight.OrderedFaceBoundaryRows

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.OrderedFaceBoundarySemantics
section _Consolidated_012

/-! # Lawful pasting on two arbitrary exact ordered faces

Generalizes `AmalgamatedBoundarySemantics` beyond coatom geometry.
The constructed inherited boundary is coded and consistent when both inputs are.
A boundary labelling is lawful exactly when both literal face restrictions are.
Compatible lawful inputs therefore have a unique lawful boundary paste.

No completeness or lifting at new mixed indices is asserted. The boundary has no
new owners; it is not packaged as a legal receiving scheme.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.OrderedFaceBoundarySemantics

open AmalgamationPlan OrderedFaceBoundary OrderedFaceBoundaryRows
open AmalgamatedBoundary (Overlap)
open Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
variable (D : CellScheme B) (E : CellScheme C)
variable {k : ℕ} (w : Overlap D E k)
variable (R : Finset (Finset ι)) (hR : Plan.IsPlan A R)
variable (hD : D.plan ⊆ R) (hE : E.plan ⊆ R)
variable (semD : Semantics D) (semE : Semantics E)
variable (hc : Compatible D E w semD semE)

local notation "K" => scheme D E w R hR hD hE
local notation "l" => leftCell D E w R hR hD hE
local notation "r" => rightCell D E w R hR hD hE
local notation "sem" => rows D E w R hR hD hE semD semE hc

noncomputable def leftFace : ExactSemanticFace semD sem where
  map := ⟨l, (left_order D E w R hR hD hE).injective⟩
  index := left_index D E w R hR hD hE
  exhaustive := left_exhaustive D E w R hR hD hE
  row := rows_left D E w R hR hD hE semD semE hc

noncomputable def rightFace : ExactSemanticFace semE sem where
  map := ⟨r, (right_order D E w R hR hD hE).injective⟩
  index := right_index D E w R hR hD hE
  exhaustive := right_exhaustive D E w R hR hD hE
  row := rows_right D E w R hR hD hE semD semE hc

theorem consistent (hd : semD.IsConsistent) (he : semE.IsConsistent) : (sem).IsConsistent := by
  intro c
  rcases covered D E w R hR hD hE c with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · exact (leftFace D E w R hR hD hE semD semE hc).consistent_at hd c
  · exact (rightFace D E w R hR hD hE semD semE hc).consistent_at he c

theorem coded (hd : semD.IsCoded) (he : semE.IsCoded) : (sem).IsCoded := by
  intro c d
  rcases covered D E w R hR hD hE c with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · exact (leftFace D E w R hR hD hE semD semE hc).coded_at hd c d
  · exact (rightFace D E w R hR hD hE semD semE hc).coded_at he c d

/-- There are no additional cross-face lawfulness conditions on the proper
boundary: every locality and availability target is inherited. -/
theorem respects_iff (p : Cell K → ExtOrd) : RespectsSemantics sem p ↔
    RespectsSemantics semD (p ∘ l) ∧ RespectsSemantics semE (p ∘ r) := by
  constructor
  · intro hp
    exact ⟨(leftFace D E w R hR hD hE semD semE hc).restrict hp,
      (rightFace D E w R hR hD hE semD semE hc).restrict hp⟩
  · rintro ⟨hpD, hpE⟩
    constructor
    · intro c
      rcases covered D E w R hR hD hE c with ⟨c, rfl⟩ | ⟨c, rfl⟩
      · change p (l c) = extVisibilityReplace (p (l c))
          ((K).cell (l c)).2 ((K).cell (l c)).2
        rw [left_index]
        exact hpD.orderly c
      · change p (r c) = extVisibilityReplace (p (r c))
          ((K).cell (r c)).2 ((K).cell (r c)).2
        rw [right_index]
        exact hpE.orderly c
    · intro c
      rcases covered D E w R hR hD hE c with ⟨c, rfl⟩ | ⟨c, rfl⟩
      · exact (leftFace D E w R hR hD hE semD semE hc).locality_of_restrict hpD c
      · exact (rightFace D E w R hR hD hE semD semE hc).locality_of_restrict hpE c
    · intro c e hs hg
      rcases covered D E w R hR hD hE e with ⟨e, rfl⟩ | ⟨e, rfl⟩
      · exact (leftFace D E w R hR hD hE semD semE hc).availability_at hpD c e hs hg
      · exact (rightFace D E w R hR hD hE semD semE hc).availability_at hpE c e hs hg

noncomputable def paste (p : Cell D → ExtOrd) (q : Cell E → ExtOrd) : Cell K → ExtOrd :=
  ProfileFaceUnion.paste w.g p q ∘ (enumeration D E w).symm

theorem paste_left (p : Cell D → ExtOrd) (q : Cell E → ExtOrd) (d : Cell D) :
    paste D E w R hR hD hE p q (l d) = p d := by
  change ProfileFaceUnion.paste w.g p q ((enumeration D E w).symm
    (enumeration D E w (ProfileFaceUnion.left w.g d))) = p d
  rw [Equiv.symm_apply_apply]
  rfl

theorem paste_right (p : Cell D → ExtOrd) (q : Cell E → ExtOrd)
    (h : ∀ i, p (w.f i) = q (w.g i)) (e : Cell E) :
    paste D E w R hR hD hE p q (r e) = q e := by
  change ProfileFaceUnion.paste w.g p q ((enumeration D E w).symm
    (enumeration D E w (ProfileFaceUnion.right w.f w.g e))) = q e
  rw [Equiv.symm_apply_apply]
  exact ProfileFaceUnion.paste_right w.f w.g h e

theorem paste_respects {p : Cell D → ExtOrd} {q : Cell E → ExtOrd}
    (hp : RespectsSemantics semD p) (hq : RespectsSemantics semE q)
    (h : ∀ i, p (w.f i) = q (w.g i)) :
    RespectsSemantics sem (paste D E w R hR hD hE p q) := by
  apply (respects_iff D E w R hR hD hE semD semE hc _).mpr
  constructor
  · simpa only [Function.comp_def, paste_left] using hp
  · simpa only [Function.comp_def, paste_right D E w R hR hD hE p q h] using hq

/-- Two whole faces have a lawful simultaneous boundary section exactly
when every shared label agrees. No common whole completion is assumed. -/
theorem section_iff {p : Cell D → ExtOrd} {q : Cell E → ExtOrd}
    (hp : RespectsSemantics semD p) (hq : RespectsSemantics semE q) :
    (∃ t, RespectsSemantics sem t ∧ (∀ d, t (l d) = p d) ∧ ∀ e, t (r e) = q e) ↔
      ∀ i, p (w.f i) = q (w.g i) := by
  constructor
  · rintro ⟨t, _, hl, hr⟩ i
    exact (hl _).symm.trans ((congrArg t (shared_cell D E w R hR hD hE i)).trans (hr _))
  · intro h
    exact ⟨paste D E w R hR hD hE p q,
      paste_respects D E w R hR hD hE semD semE hc hp hq h,
      paste_left D E w R hR hD hE p q, paste_right D E w R hR hD hE p q h⟩

theorem section_unique {p q : Cell K → ExtOrd}
    (hl : ∀ d, p (l d) = q (l d)) (hr : ∀ e, p (r e) = q (r e)) : p = q := by
  funext c
  rcases covered D E w R hR hD hE c with ⟨d, rfl⟩ | ⟨e, rfl⟩
  · exact hl d
  · exact hr e

end VaughtConjecture.Knight.OrderedFaceBoundarySemantics

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.PointImageSemantics
section _Consolidated_013

/-! # Literal semantics under an injective change of point domain

Changing the point domain leaves the occurrence enumeration and every row
value unchanged. The lower-domain equivalences transport consistency and
coding without changing labels or composing transformations.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.PointImageSemantics

open AmalgamationPlan Transform Value ExtOrd AmalgamatedBoundary

variable {ι κ : Type*} [DecidableEq ι] [DecidableEq κ]
variable {B : Finset ι} {C : Finset κ} (D : CellScheme B) (e : ι ↪ κ)
variable (he : B.image e = C) (sem : Semantics D)

local notation "K" => pointImage D e he

theorem below_iff (d c : Cell D) :
    GradedLe ((K).cell d) ((K).cell c) ↔ GradedLe (D.cell d) (D.cell c) := by
  change ((D.scope d).image e ⊆ (D.scope c).image e ∧ D.grade d ≤ D.grade c) ↔ _
  rw [Finset.image_subset_image_iff e.injective]
  rfl

def belowEquiv (c : Cell D) : D.below (D.cell c) ≃ (K).below ((K).cell c) where
  toFun d := ⟨d.1, (below_iff D e he d.1 c).mpr d.2⟩
  invFun d := ⟨d.1, (below_iff D e he d.1 c).mp d.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

def rows : Semantics K where
  E c d := sem.E c ((belowEquiv D e he c).symm d)
  orderly c d := sem.orderly c ((belowEquiv D e he c).symm d)

theorem row (c : Cell D) (d : D.below (D.cell c)) :
    (rows D e he sem).E c (belowEquiv D e he c d) = sem.E c d := by
  change sem.E c ((belowEquiv D e he c).symm (belowEquiv D e he c d)) = _
  rw [Equiv.symm_apply_apply]

theorem consistent (hc : sem.IsConsistent) : (rows D e he sem).IsConsistent := by
  intro c
  exact RespectsSemanticsBelow.of_equiv (sem := sem) (sem' := rows D e he sem)
    (belowEquiv D e he c).symm (fun _ => rfl)
    (fun _ _ => Finset.image_subset_image_iff e.injective) (fun _ _ _ => rfl) (hc c)

theorem coded (hc : sem.IsCoded) : (rows D e he sem).IsCoded := by
  intro c d
  exact hc c ((belowEquiv D e he c).symm d)

theorem total_eq (c d : Cell D) :
    AmalgamatedBoundaryRows.total (rows D e he sem) c d =
      AmalgamatedBoundaryRows.total sem c d := by
  classical
  by_cases h : GradedLe (D.cell d) (D.cell c)
  · have hh := (below_iff D e he d c).mpr h
    exact (AmalgamatedBoundaryRows.total_below (rows D e he sem) c ⟨d, hh⟩).trans
      (AmalgamatedBoundaryRows.total_below sem c ⟨d, h⟩).symm
  · rw [AmalgamatedBoundaryRows.total_outside _ _ _
      (fun hh => h ((below_iff D e he d c).mp hh)),
      AmalgamatedBoundaryRows.total_outside _ _ _ h]

/-- Whole labellings remain literal under the point-domain change. -/
theorem respects_iff (p : Cell D → ExtOrd) :
    RespectsSemantics (rows D e he sem) p ↔ RespectsSemantics sem p := by
  constructor
  · intro hp
    refine ⟨hp.orderly, ?_, ?_⟩
    · intro c
      have h := (hp.locality c).reindex (belowEquiv D e he c)
      exact transformsTo_congr rfl (by funext d; exact row D e he sem c d) rfl h
    · intro c d hs hg
      obtain ⟨z, hz, hle⟩ := hp.availability c d (Finset.image_subset_image hs) hg
      refine ⟨z, ?_, hle⟩
      apply Prod.ext
      · exact Finset.image_injective e.injective (congrArg Prod.fst hz)
      · exact congrArg (fun x : Finset κ × ℕ => x.2) hz
  · intro hp
    refine ⟨hp.orderly, ?_, ?_⟩
    · intro c
      exact (hp.locality c).reindex (belowEquiv D e he c).symm
    · intro c d hs hg
      obtain ⟨z, hz, hle⟩ := hp.availability c d
        ((Finset.image_subset_image_iff e.injective).mp hs) hg
      refine ⟨z, ?_, hle⟩
      exact Prod.ext (congrArg (Finset.image e) (congrArg Prod.fst hz))
        (congrArg (fun x : Finset ι × ℕ => x.2) hz)

end VaughtConjecture.Knight.PointImageSemantics

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.NativePrivateFace
section _Consolidated_014

/-! # The full native private domain as an actual placed semantic face

An occurrence-exact semantic face under an injective point placement supplies
the full private lower-domain equivalence and lawfulness transport. No
selected-section or ambient-extension hypothesis is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.NativePrivateFace
open Transform Value ExtOrd CappedDonor
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A S : Finset ι} {D : CellScheme A}
variable {N : ℕ} (C : SemScheme N) (place : Fin N ↪ ι) (hS : Finset.univ.image place = S)
variable {sem : Semantics D}
variable (E : ExactSemanticFace (PointImageSemantics.rows C.scheme place hS C.rows) sem)

theorem index (d : Cell C.scheme) :
    D.cell (E.map d) = ((C.scheme.scope d).image place, C.scheme.grade d) := E.index d

def fullEquiv : C.scheme.below (effC N N) ≃ D.below (S, N) :=
  Equiv.ofBijective (fun d => ⟨E.map d.1, by
    rw [index C place hS E]
    exact ⟨hS ▸ Finset.image_subset_image (Finset.subset_univ _), gradeC_le d.1⟩⟩) ⟨by
    intro d e he
    exact Subtype.ext (E.map.injective (congrArg Subtype.val he)), by
    intro d
    obtain ⟨c, hc⟩ := E.exhaustive d.1 d.2.1
    exact ⟨⟨c, Finset.subset_univ _, le_min (gradeC_le c) (gradeC_le c)⟩,
      Subtype.ext hc⟩⟩

theorem fullEquiv_grade (d : C.scheme.below (effC N N)) :
    D.grade (fullEquiv C place hS E d).1 = C.scheme.grade d.1 :=
  congrArg Prod.snd (index C place hS E d.1)

theorem respects_iff (p : D.below (S, N) → ExtOrd) :
    RespectsSemanticsBelow sem (S, N) p ↔
      RespectsSemanticsBelow C.rows (effC N N) (p ∘ fullEquiv C place hS E) := by
  have h := respects_iff_of_equiv (sem' := C.rows) (sem := sem)
    (fullEquiv C place hS E) (fun d => (fullEquiv_grade C place hS E d).symm)
    (fun d e => ?_) (fun c d hd => ?_) (p ∘ fullEquiv C place hS E)
  · have he : (p ∘ fullEquiv C place hS E) ∘ (fullEquiv C place hS E).symm = p := by
      funext d
      simp only [Function.comp_apply, Equiv.apply_symm_apply]
    rw [he] at h
    exact h.symm
  · change C.scheme.scope d.1 ⊆ C.scheme.scope e.1 ↔
      (D.cell (E.map d.1)).1 ⊆ (D.cell (E.map e.1)).1
    rw [index C place hS E, index C place hS E, Finset.image_subset_image_iff place.injective]
  · exact ((E.row c.1 (PointImageSemantics.belowEquiv C.scheme place hS c.1 d)).trans
      (PointImageSemantics.row C.scheme place hS C.rows c.1 d)).symm

end
end VaughtConjecture.Knight.NativePrivateFace

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.PointImageBountiful
section _Consolidated_015

/-! # Bountifulness under an injective change of point domain

Both lower domains retain the same occurrences and source values. The
original cap and arbitrary target-local ambient transport literally.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.PointImageSemantics

open AmalgamationPlan Transform Value ExtOrd AmalgamatedBoundary

variable {ι κ : Type*} [DecidableEq ι] [DecidableEq κ]
variable {B : Finset ι} {C : Finset κ} (D : CellScheme B) (e : ι ↪ κ)
variable (he : B.image e = C) (sem : Semantics D)

local notation "K" => pointImage D e he

theorem respects_owner_iff (c : Cell D) (q : (K).below ((K).cell c) → ExtOrd) :
    RespectsSemanticsBelow (rows D e he sem) ((K).cell c) q ↔
      RespectsSemanticsBelow sem (D.cell c) (q ∘ belowEquiv D e he c) :=
  respects_iff_of_equiv (belowEquiv D e he c).symm (fun _ => rfl)
    (fun _ _ => Finset.image_subset_image_iff e.injective) (fun _ _ _ => rfl) q

theorem bountiful (hD : D.IsComplete) (hb : sem.IsBountiful) :
    (rows D e he sem).IsBountiful := by
  intro CI BJ hCI hBJ h hne p a γ hp ha hγ hag
  obtain ⟨c, hc⟩ := pointImage_complete D e he hD CI hCI
  obtain ⟨d, hd⟩ := pointImage_complete D e he hD BJ hBJ
  cases hc
  cases hd
  have h' := (below_iff D e he c d).mp h
  have hne' : D.cell c ≠ D.cell d := by
    intro heq
    exact hne (congrArg (fun z : Finset ι × ℕ => (z.1.image e, z.2)) heq)
  exact bountiful_of_equiv (sem' := rows D e he sem) (sem := sem) h h'
    (belowEquiv D e he d).symm (belowEquiv D e he c).symm (fun _ => rfl)
    (respects_owner_iff D e he sem d) (respects_owner_iff D e he sem c)
    (hb (D.cell c) (D.cell d) (D.cell_mem c) (D.cell_mem d) h' hne') rfl
    p a γ hp ha hγ hag

end VaughtConjecture.Knight.PointImageSemantics

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.SemSchemeBoundaryInput
section _Consolidated_016

/-! # Proper boundary from two compatible legal input schemes

The inputs are two actual `SemScheme`s, their point placements, and literal
equality of their common face. Shared occurrence maps and row compatibility
are constructed from restriction; no semantic transport or lifting clause is
an input. The resulting boundary retains all old occurrences and is complete
at proper indices. It has no full-scope cells and is not yet an amalgam.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.SemSchemeBoundaryInput

open AmalgamationPlan AmalgamatedBoundaryPlan AmalgamatedBoundary
open Transform Value ExtOrd

noncomputable section

section Face

variable {m n : ℕ} (D : SemScheme n) (F : SemScheme m) (f : Fin m ↪ Fin n)
  (hv : Finset.univ.image f ∈ D.scheme.plan) (hf : D.restrictFace f hv = F)

/-- The original ordered occurrence map, transported through literal face equality. -/
def faceMap : Cell F.scheme ↪o Cell D.scheme := by
  subst F
  exact CellScheme.restrictFace.toCell D.scheme f hv

theorem faceMap_index (d : Cell F.scheme) :
    D.scheme.cell (faceMap D F f hv hf d) =
      ((F.scheme.scope d).image f, F.scheme.grade d) := by
  subst F
  exact (CellScheme.restrictFace.pushGraded_cell D.scheme f hv d).symm

theorem faceMap_exhaustive (d : Cell D.scheme)
    (hd : D.scheme.scope d ⊆ Finset.univ.image f) :
    ∃ i, faceMap D F f hv hf i = d := by
  subst F
  exact CellScheme.restrictFace.exists_toCell_eq D.scheme f hv hd

/-- Equality includes every actual shared row argument, and bottom outside its lower set. -/
theorem faceMap_total (c d : Cell F.scheme) :
    AmalgamatedBoundaryRows.total D.rows (faceMap D F f hv hf c)
      (faceMap D F f hv hf d) = AmalgamatedBoundaryRows.total F.rows c d := by
  subst F
  classical
  change AmalgamatedBoundaryRows.total D.rows
      (CellScheme.restrictFace.toCell D.scheme f hv c)
      (CellScheme.restrictFace.toCell D.scheme f hv d) = _
  by_cases h : GradedLe ((D.restrictFace f hv).scheme.cell d)
      ((D.restrictFace f hv).scheme.cell c)
  · have h' := CellScheme.restrictFace.gradedLe_of_restrictFace D.scheme f hv h
    rw [AmalgamatedBoundaryRows.total_below _ _ ⟨_, h'⟩,
      AmalgamatedBoundaryRows.total_below _ _ ⟨_, h⟩]
    rfl
  · rw [AmalgamatedBoundaryRows.total_outside _ _ _ h,
      AmalgamatedBoundaryRows.total_outside _ _ _ (fun h' =>
        h ((CellScheme.restrictFace.gradedLe_restrictFace_iff D.scheme f hv).mpr h'))]

end Face

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} (s : Step A)

/-- Geometric presentation of two legal coatom inputs with one literal common face.
There are no output consistency, completion, or lifting fields. -/
structure Input (m nL nR : ℕ) where
  left : SemScheme nL
  right : SemScheme nR
  common : SemScheme m
  placeLeft : Fin nL ↪ ι
  placeRight : Fin nR ↪ ι
  imageLeft : Finset.univ.image placeLeft = A.erase s.a
  imageRight : Finset.univ.image placeRight = A.erase s.b
  commonLeft : Fin m ↪ Fin nL
  commonRight : Fin m ↪ Fin nR
  visibleLeft : Finset.univ.image commonLeft ∈ left.scheme.plan
  visibleRight : Finset.univ.image commonRight ∈ right.scheme.plan
  faceLeft : left.restrictFace commonLeft visibleLeft = common
  faceRight : right.restrictFace commonRight visibleRight = common
  commute : commonLeft.trans placeLeft = commonRight.trans placeRight
  intersection : (Finset.univ.image commonLeft).image placeLeft =
    A.erase s.a ∩ A.erase s.b
  planLeft : left.scheme.plan.image (Finset.image placeLeft) = s.left
  planRight : right.scheme.plan.image (Finset.image placeRight) = s.right

namespace Input

variable {s} {m nL nR : ℕ} (I : Input s m nL nR)

abbrev leftScheme := pointImage I.left.scheme I.placeLeft I.imageLeft
abbrev rightScheme := pointImage I.right.scheme I.placeRight I.imageRight
abbrev leftRows := PointImageSemantics.rows I.left.scheme I.placeLeft I.imageLeft I.left.rows
abbrev rightRows := PointImageSemantics.rows I.right.scheme I.placeRight I.imageRight I.right.rows

private theorem common_image_right :
    (Finset.univ.image I.commonRight).image I.placeRight =
      A.erase s.a ∩ A.erase s.b := by
  rw [Finset.image_image, ← I.intersection, Finset.image_image]
  exact congrArg (fun e : Fin m ↪ ι => Finset.univ.image e) I.commute.symm

private theorem image_common (T : Finset (Fin m)) :
    (T.image I.commonLeft).image I.placeLeft =
      (T.image I.commonRight).image I.placeRight := by
  rw [Finset.image_image, Finset.image_image]
  exact congrArg (fun e : Fin m ↪ ι => T.image e) I.commute

/-- The overlap is derived from the actual restricted occurrence enumerations. -/
def shared : Overlap I.leftScheme I.rightScheme I.common.scheme.card where
  f := (faceMap I.left I.common I.commonLeft I.visibleLeft I.faceLeft).toEmbedding
  g := (faceMap I.right I.common I.commonRight I.visibleRight I.faceRight).toEmbedding
  f_mono := (faceMap I.left I.common I.commonLeft I.visibleLeft I.faceLeft).strictMono
  g_mono := (faceMap I.right I.common I.commonRight I.visibleRight I.faceRight).strictMono
  shared d := by
    change ((I.left.scheme.cell
        (faceMap I.left I.common I.commonLeft I.visibleLeft I.faceLeft d)).1.image I.placeLeft,
        (I.left.scheme.cell
          (faceMap I.left I.common I.commonLeft I.visibleLeft I.faceLeft d)).2) =
      ((I.right.scheme.cell
        (faceMap I.right I.common I.commonRight I.visibleRight I.faceRight d)).1.image I.placeRight,
        (I.right.scheme.cell
          (faceMap I.right I.common I.commonRight I.visibleRight I.faceRight d)).2)
    rw [faceMap_index I.left I.common I.commonLeft I.visibleLeft I.faceLeft d,
      faceMap_index I.right I.common I.commonRight I.visibleRight I.faceRight d]
    exact Prod.ext (image_common I _) rfl
  left_exhaustive d hd := by
    apply faceMap_exhaustive
    apply (Finset.image_subset_image_iff I.placeLeft.injective).mp
    rw [I.intersection]
    exact Finset.subset_inter
      (by rw [← I.imageLeft]; exact Finset.image_subset_image (Finset.subset_univ _)) hd
  right_exhaustive d hd := by
    apply faceMap_exhaustive
    apply (Finset.image_subset_image_iff I.placeRight.injective).mp
    rw [common_image_right I]
    exact Finset.subset_inter hd
      (by rw [← I.imageRight]; exact Finset.image_subset_image (Finset.subset_univ _))

theorem compatible : AmalgamatedBoundaryRows.Compatible s I.leftScheme I.rightScheme
    I.shared I.leftRows I.rightRows := by
  intro c d
  exact (PointImageSemantics.total_eq I.left.scheme I.placeLeft I.imageLeft I.left.rows
    (I.shared.f c) (I.shared.f d)).trans
    (((faceMap_total I.left I.common I.commonLeft I.visibleLeft I.faceLeft c d).trans
      (faceMap_total I.right I.common I.commonRight I.visibleRight I.faceRight c d).symm).trans
      (PointImageSemantics.total_eq I.right.scheme I.placeRight I.imageRight I.right.rows
        (I.shared.g c) (I.shared.g d)).symm)

abbrev boundary := AmalgamatedBoundary.scheme s I.leftScheme I.rightScheme I.shared
  I.planLeft I.planRight
abbrev rows := AmalgamatedBoundaryRows.rows s I.leftScheme I.rightScheme I.shared
  I.planLeft I.planRight I.leftRows I.rightRows I.compatible

def leftFace : ExactSemanticFace I.leftRows I.rows :=
  AmalgamatedBoundarySemantics.leftFace s I.leftScheme I.rightScheme I.shared
    I.planLeft I.planRight I.leftRows I.rightRows I.compatible

def rightFace : ExactSemanticFace I.rightRows I.rows :=
  AmalgamatedBoundarySemantics.rightFace s I.leftScheme I.rightScheme I.shared
    I.planLeft I.planRight I.leftRows I.rightRows I.compatible

theorem consistent : I.rows.IsConsistent :=
  AmalgamatedBoundarySemantics.consistent s I.leftScheme I.rightScheme I.shared
    I.planLeft I.planRight I.leftRows I.rightRows I.compatible
    (PointImageSemantics.consistent _ _ _ _ I.left.consistent)
    (PointImageSemantics.consistent _ _ _ _ I.right.consistent)

theorem coded : I.rows.IsCoded :=
  AmalgamatedBoundarySemantics.coded s I.leftScheme I.rightScheme I.shared
    I.planLeft I.planRight I.leftRows I.rightRows I.compatible
    (PointImageSemantics.coded _ _ _ _ I.left.rows_coded)
    (PointImageSemantics.coded _ _ _ _ I.right.rows_coded)

theorem proper (d : Cell I.boundary) : I.boundary.scope d ≠ A :=
  AmalgamatedBoundary.scope_proper s I.leftScheme I.rightScheme I.shared
    I.planLeft I.planRight d

theorem complete_proper {J : Finset ι × ℕ} (hJ : J ∈ Plan.gradedPlan I.boundary.plan)
    (hproper : J.1 ≠ A) : ∃ d, I.boundary.cell d = J :=
  AmalgamatedBoundary.complete_proper s I.leftScheme I.rightScheme I.shared
    I.planLeft I.planRight
    (pointImage_complete _ _ _ I.left.complete)
    (pointImage_complete _ _ _ I.right.complete) hJ hproper

theorem covered (d : Cell I.boundary) :
    I.boundary.scope d ⊆ A.erase s.a ∨ I.boundary.scope d ⊆ A.erase s.b := by
  rcases AmalgamatedBoundaryRows.covered s I.leftScheme I.rightScheme I.shared
    I.planLeft I.planRight d with ⟨d, rfl⟩ | ⟨d, rfl⟩
  · exact Or.inl (by
      change (I.boundary.cell _).1 ⊆ _
      rw [AmalgamatedBoundary.left_index s I.leftScheme I.rightScheme I.shared
        I.planLeft I.planRight d]
      exact I.leftScheme.isPlan.subset_of_mem (I.leftScheme.scope_mem_plan d))
  · exact Or.inr (by
      change (I.boundary.cell _).1 ⊆ _
      rw [AmalgamatedBoundary.right_index s I.leftScheme I.rightScheme I.shared
        I.planLeft I.planRight d]
      exact I.rightScheme.isPlan.subset_of_mem (I.rightScheme.scope_mem_plan d))

theorem grade_le (d : Cell I.boundary) : I.boundary.grade d ≤ max nL nR := by
  rcases AmalgamatedBoundaryRows.covered s I.leftScheme I.rightScheme I.shared
    I.planLeft I.planRight d with ⟨d, rfl⟩ | ⟨d, rfl⟩
  · change (I.boundary.cell _).2 ≤ _
    rw [AmalgamatedBoundary.left_index s I.leftScheme I.rightScheme I.shared
      I.planLeft I.planRight d]
    have hd : I.left.scheme.grade d ≤ nL := by
      simpa using (I.left.scheme.grade_le_card_scope d).trans (Finset.card_le_univ _)
    exact hd.trans (le_max_left _ _)
  · change (I.boundary.cell _).2 ≤ _
    rw [AmalgamatedBoundary.right_index s I.leftScheme I.rightScheme I.shared
      I.planLeft I.planRight d]
    have hd : I.right.scheme.grade d ≤ nR := by
      simpa using (I.right.scheme.grade_le_card_scope d).trans (Finset.card_le_univ _)
    exact hd.trans (le_max_right _ _)

include I in
theorem card_left : (A.erase s.a).card = nL := by
  rw [← I.imageLeft, Finset.card_image_of_injective _ I.placeLeft.injective]
  exact Finset.card_fin nL

include I in
theorem card_right : (A.erase s.b).card = nR := by
  rw [← I.imageRight, Finset.card_image_of_injective _ I.placeRight.injective]
  exact Finset.card_fin nR

theorem left_visible : A.erase s.a ∈ I.boundary.plan :=
  Finset.mem_union_left _ (Finset.mem_union_left _ s.left_plan.domain_mem)

theorem right_visible : A.erase s.b ∈ I.boundary.plan :=
  Finset.mem_union_left _ (Finset.mem_union_right _ s.right_plan.domain_mem)

theorem intersection_visible : A.erase s.a ∩ A.erase s.b ∈ I.boundary.plan := by
  rw [AmalgamatedBoundaryPlan.erased_inter s]
  exact Finset.mem_union_left _ (Finset.mem_union_left _ s.common_left)

theorem proper_scope_cover {C : Finset ι} (hC : C ∈ I.boundary.plan) (hne : C ≠ A) :
    C ⊆ A.erase s.a ∨ C ⊆ A.erase s.b := by
  change C ∈ s.left ∪ s.right ∪ {A} at hC
  rcases Finset.mem_union.mp hC with hC | hC
  · exact (Finset.mem_union.mp hC).imp s.left_plan.subset_of_mem s.right_plan.subset_of_mem
  · exact False.elim (hne (Finset.mem_singleton.mp hC))

/-- The proper-target lifting hypotheses come from the original legal inputs. -/
theorem proper_lift {CI BJ : Finset ι × ℕ}
    (hCI : CI ∈ Plan.gradedPlan I.boundary.plan)
    (hBJ : BJ ∈ Plan.gradedPlan I.boundary.plan) (h : GradedLe CI BJ)
    (hne : CI ≠ BJ) (hB : BJ.1 ≠ A)
    (p : I.boundary.below CI → ExtOrd) (q : I.boundary.below BJ → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow I.rows CI p) (hq : RespectsSemanticsBelow I.rows BJ q)
    (hγ : extVisibilityReplace γ BJ.2 BJ.2 = γ)
    (ha : ∀ d, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q', RespectsSemanticsBelow I.rows BJ q' ∧
      (∀ d, min (q' d) γ = min (q d) γ) ∧
      ∀ d, q' (CellScheme.below.mono h d) = p d :=
  AmalgamatedBoundarySemantics.proper_lift s I.leftScheme I.rightScheme I.shared
    I.planLeft I.planRight I.leftRows I.rightRows I.compatible
    (PointImageSemantics.bountiful _ _ _ _ I.left.complete I.left.bountiful)
    (PointImageSemantics.bountiful _ _ _ _ I.right.complete I.right.bountiful)
    hCI hBJ h hne hB p q γ hp hq hγ ha

end Input
end
end VaughtConjecture.Knight.SemSchemeBoundaryInput

end

end _Consolidated_016

-- Source: VaughtConjecture.Knight.CoatomBoundaryPresentation
section _Consolidated_017

/-! # Deriving the placed boundary from abstract coatom inputs

The two embeddings and literal common-face restrictions determine every
geometric field of `SemSchemeBoundaryInput.Input`. No plan, overlap map,
semantic compatibility, or old-face lifting hypothesis is supplied separately.
This constructs the proper boundary, not full-scope rows or an amalgam type.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.CoatomBoundaryPresentation

open AmalgamationPlan AmalgamatedBoundaryPlan SemSchemeBoundaryInput

noncomputable section

variable {n : ℕ}

theorem exists_missing (f : Fin (n + 1) ↪ Fin (n + 2)) :
    ∃ a, Finset.univ.image f = Finset.univ.erase a := by
  classical
  have hc : (Finset.univ \ Finset.univ.image f).card = 1 := by
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _),
      Finset.card_image_of_injective _ f.injective]
    simp
  obtain ⟨a, ha⟩ := Finset.card_eq_one.mp hc
  refine ⟨a, ?_⟩
  ext x
  have hx := Finset.ext_iff.mp ha x
  simp only [Finset.mem_sdiff, Finset.mem_univ, true_and, Finset.mem_singleton] at hx
  simp only [Finset.mem_erase, Finset.mem_univ, and_true]
  tauto

def missing (f : Fin (n + 1) ↪ Fin (n + 2)) : Fin (n + 2) :=
  Classical.choose (exists_missing f)

theorem image_missing (f : Fin (n + 1) ↪ Fin (n + 2)) :
    Finset.univ.image f = Finset.univ.erase (missing f) :=
  Classical.choose_spec (exists_missing f)

variable (C : CoatomPair n)

theorem missing_ne : missing C.f₁ ≠ missing C.f₂ := by
  intro h
  apply C.ne
  rw [image_missing, image_missing, h]

/-- Commutation and cardinalities force the shared image to be the full intersection. -/
theorem common_image :
    (Finset.univ.image C.g₁).image C.f₁ =
      (Finset.univ.erase (missing C.f₁)).erase (missing C.f₂) := by
  classical
  have hcomm : (Finset.univ.image C.g₁).image C.f₁ =
      (Finset.univ.image C.g₂).image C.f₂ := by
    rw [Finset.image_image, Finset.image_image]
    exact congrArg (fun e : Fin n ↪ Fin (n + 2) => Finset.univ.image e) C.comm
  apply Finset.eq_of_subset_of_card_le
  · intro x hx
    have hl : x ∈ Finset.univ.image C.f₁ :=
      Finset.image_subset_image (Finset.subset_univ _) hx
    have hr : x ∈ Finset.univ.image C.f₂ :=
      Finset.image_subset_image (Finset.subset_univ _) (hcomm ▸ hx)
    rw [image_missing] at hl hr
    exact Finset.mem_erase.mpr ⟨(Finset.mem_erase.mp hr).1, hl⟩
  · rw [Finset.card_image_of_injective _ C.f₁.injective,
      Finset.card_image_of_injective _ C.g₁.injective,
      Finset.card_erase_of_mem (Finset.mem_erase.mpr
        ⟨(missing_ne C).symm, Finset.mem_univ _⟩),
      Finset.card_erase_of_mem (Finset.mem_univ _)]
    simp

/-- Only literal legal input schemes and their visible common restriction. -/
structure Data where
  left : SemScheme (n + 1)
  right : SemScheme (n + 1)
  common : SemScheme n
  visibleLeft : Finset.univ.image C.g₁ ∈ left.scheme.plan
  visibleRight : Finset.univ.image C.g₂ ∈ right.scheme.plan
  faceLeft : left.restrictFace C.g₁ visibleLeft = common
  faceRight : right.restrictFace C.g₂ visibleRight = common

namespace Data

variable {C} (D : Data C)

theorem common_image_right :
    (Finset.univ.image C.g₂).image C.f₂ =
      (Finset.univ.erase (missing C.f₁)).erase (missing C.f₂) := by
  rw [← common_image C, Finset.image_image, Finset.image_image]
  exact congrArg (fun e : Fin n ↪ Fin (n + 2) => Finset.univ.image e) C.comm.symm

theorem common_plan :
    Plan.restrictPlan (D.left.scheme.plan.image (Finset.image C.f₁))
        ((Finset.univ.erase (missing C.f₁)).erase (missing C.f₂)) =
      Plan.restrictPlan (D.right.scheme.plan.image (Finset.image C.f₂))
        ((Finset.univ.erase (missing C.f₁)).erase (missing C.f₂)) := by
  rw [← common_image C, restrictPlan_image,
    ← image_restrictFace_plan D.left.scheme C.g₁ D.visibleLeft]
  rw [common_image C, ← common_image_right (C := C), restrictPlan_image,
    ← image_restrictFace_plan D.right.scheme C.g₂ D.visibleRight]
  have hl := congrArg (fun E : SemScheme n => E.scheme.plan) D.faceLeft
  have hr := congrArg (fun E : SemScheme n => E.scheme.plan) D.faceRight
  change (D.left.scheme.restrictFace C.g₁ D.visibleLeft).plan = _ at hl
  change (D.right.scheme.restrictFace C.g₂ D.visibleRight).plan = _ at hr
  rw [hl, hr, Finset.image_image, Finset.image_image]
  congr 1
  funext T
  simp only [Function.comp_apply, Finset.image_image]
  exact congrArg (fun e : Fin n ↪ Fin (n + 2) => T.image e) C.comm

/-- The step plan is derived, including its common restriction equation. -/
def step : Step (Finset.univ : Finset (Fin (n + 2))) where
  a := missing C.f₁
  b := missing C.f₂
  ha := Finset.mem_univ _
  hb := Finset.mem_univ _
  different := missing_ne C
  left := D.left.scheme.plan.image (Finset.image C.f₁)
  right := D.right.scheme.plan.image (Finset.image C.f₂)
  left_plan := image_missing C.f₁ ▸ Plan.isPlan_image C.f₁ D.left.scheme.isPlan
  right_plan := image_missing C.f₂ ▸ Plan.isPlan_image C.f₂ D.right.scheme.isPlan
  common_left := common_image C ▸ Finset.mem_image_of_mem _ D.visibleLeft
  common_right := common_image_right (C := C) ▸ Finset.mem_image_of_mem _ D.visibleRight
  common := common_plan D

/-- Canonical adapter to the proper-boundary constructor; all geometry is proved. -/
def input : Input D.step n (n + 1) (n + 1) where
  left := D.left
  right := D.right
  common := D.common
  placeLeft := C.f₁
  placeRight := C.f₂
  imageLeft := image_missing C.f₁
  imageRight := image_missing C.f₂
  commonLeft := C.g₁
  commonRight := C.g₂
  visibleLeft := D.visibleLeft
  visibleRight := D.visibleRight
  faceLeft := D.faceLeft
  faceRight := D.faceRight
  commute := C.comm
  intersection := by
    rw [AmalgamatedBoundaryPlan.erased_inter]
    exact common_image C
  planLeft := rfl
  planRight := rfl

end Data

/-- Compatible stage types provide the raw input data, with their original schemes literal.
The labels are not extended here. -/
def of_compatible {α : Ordinal.{0}} {pa pb : S α (n + 1)}
    (h : C.Compatible pa pb) : Data C := by
  classical
  let r := Classical.choose h
  have hl := (Classical.choose_spec h).1
  have hr := (Classical.choose_spec h).2
  let vl := Classical.choose (face_of_typeMap_eq_some C.g₁ hl)
  let vr := Classical.choose (face_of_typeMap_eq_some C.g₂ hr)
  exact ⟨pa.scheme, pb.scheme, r.scheme, vl, vr,
    Classical.choose_spec (face_of_typeMap_eq_some C.g₁ hl),
    Classical.choose_spec (face_of_typeMap_eq_some C.g₂ hr)⟩

end
end VaughtConjecture.Knight.CoatomBoundaryPresentation

end

end _Consolidated_017

-- Source: VaughtConjecture.Knight.SourceLayerCarrier
section _Consolidated_018

/-! # Appending a full-scope layer above an actual lower inventory

Unlike the first-grade carrier, inherited owners may already have full scope.
Strictly smaller grade, not proper scope, keeps every new controller out of
their lower domains. All inherited occurrences and their enumeration survive.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.SourceLayerCarrier

open AmalgamationPlan Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
variable (D : CellScheme A) (Q : Type*) [Fintype Q] (k : ℕ)
variable (hk : 0 < k) (hA : k ≤ A.card)

noncomputable def scheme : CellScheme A where
  plan := D.plan
  isPlan := D.isPlan
  card := D.card + Fintype.card Q
  cell := Fin.addCases D.cell (fun _ => (A, k))
  cell_mem c := by
    refine Fin.addCases ?_ ?_ c
    · intro d; simpa only [Fin.addCases_left] using D.cell_mem d
    · intro q
      simp only [Fin.addCases_right]
      exact Plan.mem_gradedPlan.mpr ⟨D.isPlan.domain_mem, hk, hA⟩

noncomputable def enumeration : (Cell D ⊕ Q) ≃ Cell (scheme D Q k hk hA) :=
  (Equiv.sumCongr (Equiv.refl _) (Fintype.equivFin Q)).trans finSumFinEquiv

noncomputable def toCell (d : Cell D ⊕ Q) : Cell (scheme D Q k hk hA) :=
  enumeration D Q k hk hA d

noncomputable def toOcc (d : Cell (scheme D Q k hk hA)) : Cell D ⊕ Q :=
  (enumeration D Q k hk hA).symm d

@[simp] theorem toOcc_toCell (d : Cell D ⊕ Q) :
    toOcc D Q k hk hA (toCell D Q k hk hA d) = d :=
  (enumeration D Q k hk hA).symm_apply_apply d

@[simp] theorem toCell_toOcc (d : Cell (scheme D Q k hk hA)) :
    toCell D Q k hk hA (toOcc D Q k hk hA d) = d :=
  (enumeration D Q k hk hA).apply_symm_apply d

def index : Cell D ⊕ Q → Finset ι × ℕ
  | .inl d => D.cell d
  | .inr _ => (A, k)

theorem cell_toCell (d : Cell D ⊕ Q) :
    (scheme D Q k hk hA).cell (toCell D Q k hk hA d) = index D Q k d := by
  cases d with
  | inl d =>
    change Fin.addCases D.cell (fun _ => (A, k)) (Fin.castAdd (Fintype.card Q) d) = D.cell d
    exact Fin.addCases_left d
  | inr q =>
    change Fin.addCases D.cell (fun _ => (A, k))
      (Fin.natAdd D.card (Fintype.equivFin Q q)) = (A, k)
    exact Fin.addCases_right (Fintype.equivFin Q q)

theorem cell_eq (d : Cell (scheme D Q k hk hA)) :
    (scheme D Q k hk hA).cell d = index D Q k (toOcc D Q k hk hA d) := by
  rw [← cell_toCell, toCell_toOcc]

theorem old_order : StrictMono (fun d : Cell D => toCell D Q k hk hA (.inl d)) :=
  Fin.strictMono_castAdd _

variable (hgrade : ∀ d : Cell D, D.grade d < k)

omit [Fintype Q] in
include hgrade in
theorem below_old (x : Cell D ⊕ Q) (c : Cell D)
    (h : GradedLe (index D Q k x) (D.cell c)) :
    ∃ d : D.below (D.cell c), x = .inl d.1 := by
  cases x with
  | inl d => exact ⟨⟨d, h⟩, rfl⟩
  | inr q => exact False.elim (not_le_of_gt (hgrade c) h.2)

noncomputable def ownerEquiv (c : Cell D) : D.below (D.cell c) ≃
    (scheme D Q k hk hA).below ((scheme D Q k hk hA).cell (toCell D Q k hk hA (.inl c))) :=
  Equiv.ofBijective
    (fun d => ⟨toCell D Q k hk hA (.inl d.1), by
      simpa only [cell_toCell, index] using d.2⟩)
    ⟨by
      intro d e h
      exact Subtype.ext ((old_order D Q k hk hA).injective (congrArg Subtype.val h)), by
      intro e
      have he : GradedLe (index D Q k (toOcc D Q k hk hA e.1)) (D.cell c) := by
        simpa only [cell_eq, toOcc_toCell, index] using e.2
      obtain ⟨d, hd⟩ := below_old D Q k hgrade _ c he
      refine ⟨d, Subtype.ext ?_⟩
      change toCell D Q k hk hA (.inl d.1) = e.1
      rw [← hd, toCell_toOcc]⟩

theorem ownerEquiv_val (c : Cell D) (d : D.below (D.cell c)) :
    (ownerEquiv D Q k hk hA hgrade c d).1 = toCell D Q k hk hA (.inl d.1) := rfl

include hgrade in
theorem old_not_full (d : Cell D) :
    (scheme D Q k hk hA).cell (toCell D Q k hk hA (.inl d)) ≠ (A, k) := by
  rw [cell_toCell]
  exact fun he => (ne_of_lt (hgrade d)) (congrArg Prod.snd he)

theorem old_occurrence (d : Cell (scheme D Q k hk hA))
    (hd : (scheme D Q k hk hA).cell d ≠ (A, k)) :
    ∃ x : Cell D, d = toCell D Q k hk hA (.inl x) := by
  cases he : toOcc D Q k hk hA d with
  | inl x => exact ⟨x, by rw [← he, toCell_toOcc]⟩
  | inr q => exact False.elim (hd (by rw [cell_eq, he]; rfl))

noncomputable def controller (q : Q) :
    SourcePrefixLayer.Controller (scheme D Q k hk hA) k :=
  ⟨toCell D Q k hk hA (.inr q), cell_toCell D Q k hk hA (.inr q)⟩

noncomputable def controllerEquiv : Q ≃ SourcePrefixLayer.Controller (scheme D Q k hk hA) k :=
  Equiv.ofBijective (controller D Q k hk hA) ⟨by
    intro p q hpq
    exact Sum.inr.inj ((enumeration D Q k hk hA).injective (congrArg Subtype.val hpq)), by
    intro c
    have hc := c.2
    rw [cell_eq] at hc
    cases he : toOcc D Q k hk hA c.1 with
    | inl d =>
      rw [he] at hc
      exact False.elim ((ne_of_lt (hgrade d)) (congrArg Prod.snd hc))
    | inr q =>
      refine ⟨q, Subtype.ext ?_⟩
      change toCell D Q k hk hA (.inr q) = c.1
      rw [← he, toCell_toOcc]⟩

variable (sem : Semantics D)

noncomputable def oldTable : (Cell D ⊕ Q) → (Cell D ⊕ Q) → ExtOrd
  | .inl c, .inl d => AmalgamatedBoundaryRows.total sem c d
  | _, _ => ⊥

omit [Fintype Q] in
include hgrade in
theorem oldTable_visible (c d : Cell D ⊕ Q) (h : GradedLe (index D Q k d) (index D Q k c)) :
    SelfVis (index D Q k d).2 (oldTable D Q sem c d) := by
  cases c with
  | inl c =>
    obtain ⟨e, rfl⟩ := below_old D Q k hgrade d c h
    change SelfVis (D.grade e.1) (AmalgamatedBoundaryRows.total sem c e.1)
    rw [AmalgamatedBoundaryRows.total_below]
    exact (sem.orderly c e).symm
  | inr q => cases d <;> exact selfVis_bot _

noncomputable def base : Semantics (scheme D Q k hk hA) where
  E c d := oldTable D Q sem (toOcc D Q k hk hA c) (toOcc D Q k hk hA d.1)
  orderly c d := by
    have h : GradedLe (index D Q k (toOcc D Q k hk hA d.1))
        (index D Q k (toOcc D Q k hk hA c)) := by
      simpa only [← cell_eq] using d.2
    have hv := oldTable_visible D Q k hgrade sem _ _ h
    change oldTable D Q sem (toOcc D Q k hk hA c) (toOcc D Q k hk hA d.1) =
      extVisibilityReplace (oldTable D Q sem (toOcc D Q k hk hA c) (toOcc D Q k hk hA d.1))
        ((scheme D Q k hk hA).cell d.1).2 ((scheme D Q k hk hA).cell d.1).2
    simpa only [cell_eq] using hv.symm

theorem base_old (c : Cell D) (d : D.below (D.cell c)) :
    (base D Q k hk hA hgrade sem).E (toCell D Q k hk hA (.inl c))
      (ownerEquiv D Q k hk hA hgrade c d) = sem.E c d := by
  change oldTable D Q sem (toOcc D Q k hk hA (toCell D Q k hk hA (.inl c)))
    (toOcc D Q k hk hA (ownerEquiv D Q k hk hA hgrade c d).1) = _
  rw [ownerEquiv_val, toOcc_toCell, toOcc_toCell]
  exact AmalgamatedBoundaryRows.total_below sem c d

theorem base_respects_iff (c : Cell D)
    (p : (scheme D Q k hk hA).below
      ((scheme D Q k hk hA).cell (toCell D Q k hk hA (.inl c))) → ExtOrd) :
    RespectsSemanticsBelow (base D Q k hk hA hgrade sem) _ p ↔
      RespectsSemanticsBelow sem (D.cell c) (p ∘ ownerEquiv D Q k hk hA hgrade c) := by
  have h := respects_iff_of_equiv (sem' := sem) (sem := base D Q k hk hA hgrade sem)
    (ownerEquiv D Q k hk hA hgrade c)
    (fun d => (congrArg Prod.snd (cell_toCell D Q k hk hA (.inl d.1))).symm)
    (fun d e => ?_) (fun b d hd => ?_) (p ∘ ownerEquiv D Q k hk hA hgrade c)
  · have he : (p ∘ ownerEquiv D Q k hk hA hgrade c) ∘
        (ownerEquiv D Q k hk hA hgrade c).symm = p := by
      funext d; simp only [Function.comp_apply, Equiv.apply_symm_apply]
    rw [he] at h
    exact h.symm
  · change D.scope d.1 ⊆ D.scope e.1 ↔
      ((scheme D Q k hk hA).cell (toCell D Q k hk hA (.inl d.1))).1 ⊆
      ((scheme D Q k hk hA).cell (toCell D Q k hk hA (.inl e.1))).1
    rw [cell_toCell, cell_toCell]
    rfl
  · exact (base_old D Q k hk hA hgrade sem b.1 d).symm

end VaughtConjecture.Knight.SourceLayerCarrier

end

end _Consolidated_018

-- Source: VaughtConjecture.Knight.ScopeReplicationCarrier
section _Consolidated_019

/-! # Replicating full-scope auxiliary occurrences at mixed scopes

Keep the entire original enumeration and append one scope-tagged copy of each
full-scope cell at every proper mixed plan scope permitting its grade. Erasing
a scope tag preserves the grade, but need not preserve the scope. Original
proper owners retain their domains; auxiliary owners acquire new arguments.
No semantic or lifting hypothesis enters this finite carrier construction.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ScopeReplicationCarrier
open AmalgamationPlan
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
  (D : CellScheme A) (B C : Finset ι)

def Mixed (U : Finset ι) : Prop := ¬ U ⊆ B ∧ ¬ U ⊆ C

abbrev Copy := {p : (↑D.plan) × Cell D //
  p.1.1 ≠ A ∧ Mixed B C p.1.1 ∧ D.scope p.2 = A ∧ D.grade p.2 ≤ p.1.1.card}

instance : Fintype (Copy D B C) := Fintype.ofFinite _

def scheme : CellScheme A where
  plan := D.plan
  isPlan := D.isPlan
  card := D.card + Fintype.card (Copy D B C)
  cell := Fin.addCases D.cell (fun i =>
    let p := (Fintype.equivFin (Copy D B C)).symm i
    (p.1.1.1, D.grade p.1.2))
  cell_mem c := by
    refine Fin.addCases ?_ ?_ c
    · intro d; simpa only [Fin.addCases_left] using D.cell_mem d
    · intro i
      simp only [Fin.addCases_right]
      let p := (Fintype.equivFin (Copy D B C)).symm i
      exact Plan.mem_gradedPlan.mpr ⟨p.1.1.2, D.grade_pos _, p.2.2.2.2⟩

def enumeration : (Cell D ⊕ Copy D B C) ≃ Cell (scheme D B C) :=
  (Equiv.sumCongr (Equiv.refl _) (Fintype.equivFin (Copy D B C))).trans finSumFinEquiv

abbrev old (d : Cell D) : Cell (scheme D B C) := enumeration D B C (.inl d)
abbrev added (p : Copy D B C) : Cell (scheme D B C) := enumeration D B C (.inr p)

theorem old_index (d : Cell D) : (scheme D B C).cell (old D B C d) = D.cell d := by
  change (scheme D B C).cell (Fin.castAdd (Fintype.card (Copy D B C)) d) = D.cell d
  unfold scheme
  simp only [Fin.addCases_left]

theorem added_index (p : Copy D B C) :
    (scheme D B C).cell (added D B C p) = (p.1.1.1, D.grade p.1.2) := by
  change (scheme D B C).cell (Fin.natAdd D.card (Fintype.equivFin (Copy D B C) p)) = _
  unfold scheme
  simp only [Fin.addCases_right, Equiv.symm_apply_apply]

theorem old_order : StrictMono (old D B C) := Fin.strictMono_castAdd _

theorem cases (d : Cell (scheme D B C)) :
    (∃ c, d = old D B C c) ∨ ∃ p, d = added D B C p := by
  obtain ⟨x, rfl⟩ := (enumeration D B C).surjective d
  cases x with
  | inl c => exact Or.inl ⟨c, rfl⟩
  | inr p => exact Or.inr ⟨p, rfl⟩

def erase (d : Cell (scheme D B C)) : Cell D :=
  match (enumeration D B C).symm d with
  | .inl c => c
  | .inr p => p.1.2

@[simp] theorem erase_old (d : Cell D) : erase D B C (old D B C d) = d := by
  simp only [erase, old, Equiv.symm_apply_apply]

@[simp] theorem erase_added (p : Copy D B C) : erase D B C (added D B C p) = p.1.2 := by
  simp only [erase, added, Equiv.symm_apply_apply]

theorem erase_grade (d : Cell (scheme D B C)) :
    D.grade (erase D B C d) = (scheme D B C).grade d := by
  rcases cases D B C d with ⟨c, rfl⟩ | ⟨p, rfl⟩
  · rw [erase_old]; exact (congrArg Prod.snd (old_index D B C c)).symm
  · rw [erase_added]; exact (congrArg Prod.snd (added_index D B C p)).symm

theorem erase_scope_of_ne (d : Cell (scheme D B C)) (h : D.scope (erase D B C d) ≠ A) :
    D.scope (erase D B C d) = (scheme D B C).scope d := by
  rcases cases D B C d with ⟨c, rfl⟩ | ⟨p, rfl⟩
  · rw [erase_old]; exact (congrArg Prod.fst (old_index D B C c)).symm
  · exact (h (by rw [erase_added]; exact p.2.2.2.1)).elim

theorem scope_le_erase (d : Cell (scheme D B C)) :
    (scheme D B C).scope d ⊆ D.scope (erase D B C d) := by
  rcases cases D B C d with ⟨c, rfl⟩ | ⟨p, rfl⟩
  · rw [erase_old]
    exact (congrArg Prod.fst (old_index D B C c)).le
  · rw [erase_added, p.2.2.2.1]
    exact (scheme D B C).isPlan.subset_of_mem ((scheme D B C).scope_mem_plan _)

theorem full_or_mixed (d : Cell (scheme D B C))
    (h : D.scope (erase D B C d) = A) :
    (scheme D B C).scope d = A ∨ Mixed B C ((scheme D B C).scope d) := by
  rcases cases D B C d with ⟨c, rfl⟩ | ⟨p, rfl⟩
  · exact Or.inl ((congrArg Prod.fst (old_index D B C c)).trans
      (by simpa only [erase_old, CellScheme.scope] using h))
  · exact Or.inr (by simpa only [CellScheme.scope, added_index] using p.2.2.1)

variable (hcover : ∀ c : Cell D, D.scope c ≠ A → D.scope c ⊆ B ∨ D.scope c ⊆ C)

include hcover in
theorem erase_le {d c : Cell (scheme D B C)}
    (h : GradedLe ((scheme D B C).cell d) ((scheme D B C).cell c)) :
    GradedLe (D.cell (erase D B C d)) (D.cell (erase D B C c)) := by
  refine ⟨?_, ?_⟩
  swap
  · change D.grade (erase D B C d) ≤ D.grade (erase D B C c)
    rw [erase_grade, erase_grade]
    exact h.2
  change D.scope (erase D B C d) ⊆ D.scope (erase D B C c)
  by_cases hc : D.scope (erase D B C c) = A
  · rw [hc]; exact D.isPlan.subset_of_mem (D.scope_mem_plan _)
  · rw [erase_scope_of_ne D B C c hc]
    rcases cases D B C d with ⟨e, rfl⟩ | ⟨p, rfl⟩
    · simpa only [erase_old, CellScheme.scope, old_index] using h.1
    · have hs : p.1.1.1 ⊆ D.scope (erase D B C c) := by
        rw [erase_scope_of_ne D B C c hc]
        simpa only [CellScheme.scope, added_index] using h.1
      rcases hcover _ hc with hb | hc'
      · exact (p.2.2.1.1 (hs.trans hb)).elim
      · exact (p.2.2.1.2 (hs.trans hc')).elim

def belowErase (c : Cell (scheme D B C)) :
    (scheme D B C).below ((scheme D B C).cell c) → D.below (D.cell (erase D B C c)) :=
  fun d => ⟨erase D B C d.1, erase_le D B C hcover d.2⟩

include hcover in
/-- New occurrences occupy formerly empty proper mixed indices. -/
theorem old_index_exhaustive (c : Cell D) (z : Cell (scheme D B C))
    (hz : (scheme D B C).cell z = D.cell c) : ∃ d, old D B C d = z := by
  rcases cases D B C z with ⟨d, rfl⟩ | ⟨p, rfl⟩
  · exact ⟨d, rfl⟩
  · have hs : p.1.1.1 = D.scope c := (congrArg Prod.fst (added_index D B C p)).symm.trans
      (congrArg Prod.fst hz)
    by_cases hc : D.scope c = A
    · exact (p.2.1 (hs.trans hc)).elim
    · rcases hcover c hc with hb | hc'
      · exact (p.2.2.1.1 (hs ▸ hb)).elim
      · exact (p.2.2.1.2 (hs ▸ hc')).elim

def oldBelow (J : Finset ι × ℕ) (d : D.below J) : (scheme D B C).below J :=
  ⟨old D B C d.1, by rw [old_index]; exact d.2⟩

/-- Relocate a full-scope prototype to an actual mixed scope, retaining its
identity. At the full scope use its existing occurrence. -/
def atScope (U : Finset ι) (hU : U ∈ D.plan) (hm : U = A ∨ Mixed B C U)
    (c : Cell D) (hc : D.scope c = A) (hg : D.grade c ≤ U.card) :
    Cell (scheme D B C) := by
  classical
  exact if h : U = A then old D B C c else
    added D B C ⟨(⟨U, hU⟩, c), h, hm.resolve_left h, hc, hg⟩

theorem atScope_index (U : Finset ι) (hU : U ∈ D.plan) (hm : U = A ∨ Mixed B C U)
    (c : Cell D) (hc : D.scope c = A) (hg : D.grade c ≤ U.card) :
    (scheme D B C).cell (atScope D B C U hU hm c hc hg) = (U, D.grade c) := by
  classical
  unfold atScope
  split_ifs with h
  · exact (old_index D B C c).trans (Prod.ext (hc.trans h.symm) rfl)
  · exact added_index D B C _

theorem erase_atScope (U : Finset ι) (hU : U ∈ D.plan) (hm : U = A ∨ Mixed B C U)
    (c : Cell D) (hc : D.scope c = A) (hg : D.grade c ≤ U.card) :
    erase D B C (atScope D B C U hU hm c hc hg) = c := by
  classical
  unfold atScope
  split_ifs <;> simp only [erase_old, erase_added]

/-- Any original availability witness at the erased target has an actual
occurrence at that target's scope, with exactly the same prototype. -/
theorem exists_at_index (t : Cell (scheme D B C)) (w : Cell D)
    (hw : D.cell w = D.cell (erase D B C t)) :
    ∃ z : Cell (scheme D B C),
      (scheme D B C).cell z = (scheme D B C).cell t ∧ erase D B C z = w := by
  by_cases ht : D.scope (erase D B C t) = A
  · have hws : D.scope w = A := (congrArg Prod.fst hw).trans ht
    have hwg : D.grade w = (scheme D B C).grade t :=
      (congrArg Prod.snd hw).trans (erase_grade D B C t)
    let z := atScope D B C ((scheme D B C).scope t) ((scheme D B C).scope_mem_plan t)
      (full_or_mixed D B C t ht) w hws (hwg ▸ (scheme D B C).grade_le_card_scope t)
    refine ⟨z, ?_, erase_atScope D B C _ _ _ _ _ _⟩
    exact (atScope_index D B C _ _ _ _ _ _).trans (by rw [hwg]; rfl)
  · refine ⟨old D B C w, (old_index D B C w).trans (hw.trans ?_), erase_old D B C w⟩
    exact Prod.ext (erase_scope_of_ne D B C t ht) (erase_grade D B C t)

end
end VaughtConjecture.Knight.ScopeReplicationCarrier

end

end _Consolidated_019

-- Source: VaughtConjecture.Knight.ScopeReplicationSemantics
section _Consolidated_020

/-! # Actual rows and lawful duplication across mixed scopes

The rows are pulled back along prototype erasure. Locality reuses the same
faithful witness on the enlarged domain; availability relocates the original
witness to the actual target scope. This proves consistency without any mixed
lifting or arbitrary-section extension premise. Only original proper owners
retain an entire lower domain. Full-scope owners retain their old columns.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ScopeReplicationSemantics
open AmalgamationPlan Transform Value ExtOrd ScopeReplicationCarrier
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
  (D : CellScheme A) (B C : Finset ι)
  (hcover : ∀ c : Cell D, D.scope c ≠ A → D.scope c ⊆ B ∨ D.scope c ⊆ C)
  (sem : Semantics D)

def rows : Semantics (scheme D B C) where
  E c d := sem.E (erase D B C c) (belowErase D B C hcover c d)
  orderly c d := by
    change sem.E _ _ = extVisibilityReplace (sem.E _ _)
      ((scheme D B C).grade d.1) ((scheme D B C).grade d.1)
    rw [← erase_grade]
    exact sem.orderly _ _

theorem row_eq (c : Cell (scheme D B C))
    (d : (scheme D B C).below ((scheme D B C).cell c)) :
    (rows D B C hcover sem).E c d = sem.E (erase D B C c) (belowErase D B C hcover c d) :=
  rfl

/-- Every old source column is literal, even when the owner's new lower domain
contains additional copies. -/
theorem inherited_row (c : Cell D) (d : D.below (D.cell c)) :
    (rows D B C hcover sem).E (old D B C c)
      ⟨old D B C d.1, by rw [old_index, old_index]; exact d.2⟩ = sem.E c d := by
  change sem.E _ _ = _
  exact sem.E_congr (erase_old D B C c) (erase_old D B C d.1)

/-- Lawful pullback to an actual lower domain. Its erased coordinates must lie
in the supplied original domain; no completeness or extension is assumed. -/
theorem duplicateBelow_respects {J K : Finset ι × ℕ}
    (hdom : ∀ d : (scheme D B C).below J, GradedLe (D.cell (erase D B C d.1)) K)
    {p : D.below K → ExtOrd} (hp : RespectsSemanticsBelow sem K p) :
    RespectsSemanticsBelow (rows D B C hcover sem) J
      (fun d => p ⟨erase D B C d.1, hdom d⟩) where
  orderly d := by
    change p _ = extVisibilityReplace (p _) ((scheme D B C).grade d.1)
      ((scheme D B C).grade d.1)
    rw [← erase_grade]
    exact hp.orderly _
  locality c := by
    have ht := (hp.locality ⟨erase D B C c.1, hdom c⟩).reindex
      (belowErase D B C hcover c.1)
    exact transformsTo_congr (funext fun d => erase_grade D B C d.1) rfl rfl ht
  availability c t hs hg := by
    have he := erase_le D B C hcover (d := c.1) (c := t.1) ⟨hs, hg.le⟩
    have heg : D.grade (erase D B C c.1) = D.grade (erase D B C t.1) := by
      rw [erase_grade, erase_grade]; exact hg
    obtain ⟨w, hw, hle⟩ := hp.availability
      ⟨erase D B C c.1, hdom c⟩ ⟨erase D B C t.1, hdom t⟩ he.1 heg
    obtain ⟨z, hz, hez⟩ := exists_at_index D B C t.1 w.1 hw
    refine ⟨⟨z, hz ▸ t.2⟩, hz, ?_⟩
    have hsub : (⟨erase D B C z, hdom ⟨z, hz ▸ t.2⟩⟩ : D.below K) = w :=
      Subtype.ext hez
    simpa only [hsub] using hle

/-- Duplication of any lawful whole section is lawful, including long source
rows, literal top and unsynchronized auxiliary values. -/
theorem duplicate_respects {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) :
    RespectsSemantics (rows D B C hcover sem) (p ∘ erase D B C) := by
  have hd (d : (scheme D B C).below (A, A.card)) :
      GradedLe (D.cell (erase D B C d.1)) (A, A.card) :=
    ⟨D.isPlan.subset_of_mem (D.scope_mem_plan _),
      (D.grade_le_card_scope _).trans
        (Finset.card_le_card (D.isPlan.subset_of_mem (D.scope_mem_plan _)))⟩
  exact (duplicateBelow_respects D B C hcover sem hd (hp.toBelow (A, A.card))).toRespects
    (fun d => ⟨(scheme D B C).isPlan.subset_of_mem ((scheme D B C).scope_mem_plan d),
      ((scheme D B C).grade_le_card_scope d).trans
        (Finset.card_le_card ((scheme D B C).isPlan.subset_of_mem
          ((scheme D B C).scope_mem_plan d)))⟩)

/-- Consistency of the installed replicated rows is constructed, independently
of any lifting theorem. -/
theorem consistent (hc : sem.IsConsistent) : (rows D B C hcover sem).IsConsistent := by
  intro c
  exact duplicateBelow_respects D B C hcover sem
    (fun d => erase_le D B C hcover d.2) (hc (erase D B C c))

/-- Restriction to the retained single-copy occurrences is lawful. Availability
witnesses at old indices cannot be newly appended copies. -/
theorem restrict_respects {J : Finset ι × ℕ}
    {p : (scheme D B C).below J → ExtOrd}
    (hp : RespectsSemanticsBelow (rows D B C hcover sem) J p) :
    RespectsSemanticsBelow sem J (p ∘ ScopeReplicationCarrier.oldBelow D B C J) where
  orderly d := by
    simpa only [Function.comp_apply, CellScheme.grade, ScopeReplicationCarrier.oldBelow, old_index]
      using hp.orderly (ScopeReplicationCarrier.oldBelow D B C J d)
  locality c := by
    have ht := (hp.locality (ScopeReplicationCarrier.oldBelow D B C J c)).reindex
      (fun d : D.below (D.cell c.1) =>
        (⟨old D B C d.1, by rw [old_index, old_index]; exact d.2⟩ :
          (scheme D B C).below ((scheme D B C).cell (old D B C c.1))))
    exact transformsTo_congr
      (funext fun d => congrArg Prod.snd (old_index D B C d.1))
      (funext fun d => inherited_row D B C hcover sem c.1 d) rfl ht
  availability c t hs hg := by
    obtain ⟨w, hw, hle⟩ := hp.availability (ScopeReplicationCarrier.oldBelow D B C J c) (ScopeReplicationCarrier.oldBelow D B C J t)
      (by simpa only [CellScheme.scope, ScopeReplicationCarrier.oldBelow, old_index] using hs)
      (by simpa only [CellScheme.grade, ScopeReplicationCarrier.oldBelow, old_index] using hg)
    obtain ⟨z, hz⟩ := old_index_exhaustive D B C hcover t.1 w.1
      (hw.trans (old_index D B C t.1))
    have hzJ : GradedLe (D.cell z) J := by rw [← old_index D B C z, hz]; exact w.2
    refine ⟨⟨z, hzJ⟩, ?_, ?_⟩
    · exact (old_index D B C z).symm.trans (hz ▸ hw.trans (old_index D B C t.1))
    · have he : ScopeReplicationCarrier.oldBelow D B C J ⟨z, hzJ⟩ = w := Subtype.ext hz
      change p (ScopeReplicationCarrier.oldBelow D B C J c) ≤ p (ScopeReplicationCarrier.oldBelow D B C J ⟨z, hzJ⟩)
      rw [he]
      exact hle

/-- An arbitrary lawful section assigns the same value to nested copies of
one prototype. This uses actual locality and availability, not a renderer or
any synchronization/admission hypothesis. -/
theorem copy_eq {J : Finset ι × ℕ} {p : (scheme D B C).below J → ExtOrd}
    (hp : RespectsSemanticsBelow (rows D B C hcover sem) J p)
    (a b : (scheme D B C).below J)
    (hs : (scheme D B C).scope a.1 ⊆ (scheme D B C).scope b.1)
    (he : erase D B C a.1 = erase D B C b.1) : p a = p b := by
  have hg : (scheme D B C).grade a.1 = (scheme D B C).grade b.1 :=
    (erase_grade D B C a.1).symm.trans
      ((congrArg D.grade he).trans (erase_grade D B C b.1))
  have hw : ∃ w : (scheme D B C).below J,
      (scheme D B C).cell w.1 = (scheme D B C).cell b.1 ∧ p a ≤ p w ∧ p b ≤ p w := by
    rcases le_total (p a) (p b) with h | h
    · exact ⟨b, rfl, h, le_rfl⟩
    · obtain ⟨w, hi, hv⟩ := hp.availability a b hs hg
      exact ⟨w, hi, hv, h.trans hv⟩
  obtain ⟨w, hi, ha, hb⟩ := hw
  let da : (scheme D B C).below ((scheme D B C).cell w.1) :=
    ⟨a.1, hi ▸ (show GradedLe ((scheme D B C).cell a.1) ((scheme D B C).cell b.1)
      from ⟨hs, hg.le⟩)⟩
  let db : (scheme D B C).below ((scheme D B C).cell w.1) :=
    ⟨b.1, hi ▸ GradedLe.refl _⟩
  have hrow : (rows D B C hcover sem).E w.1 da = (rows D B C hcover sem).E w.1 db :=
    sem.E_congr rfl he
  obtain ⟨g, σ, _, _, _, _, _, hread⟩ := hp.locality w
  have hval : min (p a) (p w) = min (p b) (p w) := by
    calc
      _ = min (σ ((rows D B C hcover sem).E w.1 da))
          (g ((scheme D B C).grade a.1)) := hread da
      _ = min (σ ((rows D B C hcover sem).E w.1 db))
          (g ((scheme D B C).grade b.1)) := by rw [hrow, hg]
      _ = _ := (hread db).symm
  simpa only [min_eq_left ha, min_eq_left hb] using hval

/-- Any literal original face contained in either side remains occurrence-exact. -/
def face {T : Finset ι} {E : CellScheme T} {semE : Semantics E}
    (F : ExactSemanticFace semE sem) (hT : T ⊆ B ∨ T ⊆ C) :
    ExactSemanticFace semE (rows D B C hcover sem) where
  map := F.map.trans ⟨old D B C, (old_order D B C).injective⟩
  index d := (old_index D B C (F.map d)).trans (F.index d)
  exhaustive z hz := by
    rcases cases D B C z with ⟨d, rfl⟩ | ⟨p, rfl⟩
    · obtain ⟨e, he⟩ := F.exhaustive d (by
        simpa only [CellScheme.scope, old_index] using hz)
      exact ⟨e, congrArg (old D B C) he⟩
    · have hs : p.1.1.1 ⊆ T := by
        simpa only [CellScheme.scope, added_index] using hz
      exact (hT.elim (fun h => p.2.2.1.1 (hs.trans h))
        (fun h => p.2.2.1.2 (hs.trans h))).elim
  row c d := (inherited_row D B C hcover sem (F.map c)
    ⟨F.map d.1, by rw [F.index, F.index]; exact d.2⟩).trans (F.row c d)

end
end VaughtConjecture.Knight.ScopeReplicationSemantics

end

end _Consolidated_020

-- Source: VaughtConjecture.Knight.ScopeReplicationCharts
section _Consolidated_021

/-! # Maximal charts directly on a mixed lower domain

No whole-section extension is used. An actual chart at a mixed index has a
full-scope prototype, and reads the original prototype row through erasure.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ScopeReplicationCharts
open AmalgamationPlan Transform Value ExtOrd ScopeReplicationCarrier
open ScopeReplicationSemantics AmbientGradeCharts
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
  (D : CellScheme A) (B C : Finset ι)
  (hcover : ∀ c : Cell D, D.scope c ≠ A → D.scope c ⊆ B ∨ D.scope c ⊆ C)
  (sem : Semantics D)

include hcover in
theorem erase_index {U : Finset ι} {j : ℕ} (hm : U = A ∨ Mixed B C U)
    (c : Cell (scheme D B C)) (hc : (scheme D B C).cell c = (U, j)) :
    D.cell (erase D B C c) = (A, j) := by
  apply Prod.ext
  · change D.scope (erase D B C c) = A
    by_contra hne
    have hs : D.scope (erase D B C c) = U :=
      (erase_scope_of_ne D B C c hne).trans (congrArg Prod.fst hc)
    rcases hm with rfl | hm
    · exact hne hs
    · rcases hcover _ hne with hb | hc'
      · exact hm.1 (hs ▸ hb)
      · exact hm.2 (hs ▸ hc')
  · change D.grade (erase D B C c) = j
    exact (erase_grade D B C c).trans (congrArg Prod.snd hc)

theorem exists_chart {U : Finset ι} {j : ℕ}
    (hU : U ∈ D.plan) (hm : U = A ∨ Mixed B C U) (hj : j ≤ U.card)
    (c : Cell D) (hc : D.cell c = (A, j))
    {p : (scheme D B C).below (U, j) → ExtOrd}
    (hp : RespectsSemanticsBelow (rows D B C hcover sem) (U, j) p) :
    Nonempty (Chart (rows D B C hcover sem) (U, j) p j) := by
  let d := atScope D B C U hU hm c (congrArg Prod.fst hc)
    ((congrArg Prod.snd hc).le.trans hj)
  have hd : (scheme D B C).cell d = (U, j) :=
    (atScope_index D B C U hU hm c _ _).trans
      (by rw [show D.grade c = j from congrArg Prod.snd hc])
  exact AmbientGradeCharts.exists_chart hp ⟨⟨d, hd ▸ GradedLe.refl _⟩, hd⟩

variable {U : Finset ι} {j : ℕ} {p : (scheme D B C).below (U, j) → ExtOrd}
  (Ch : Chart (rows D B C hcover sem) (U, j) p j)

theorem chart_prototype_index (hm : U = A ∨ Mixed B C U) :
    D.cell (erase D B C Ch.owner.1) = (A, j) :=
  erase_index D B C hcover hm Ch.owner.1 Ch.index

/-- Read the original row on the actual mixed domain; no missing original
coordinate is assigned a value or assumed lawful. -/
theorem read_erased (d : (scheme D B C).below (U, j)) :
    Ch.shift (sem.E (erase D B C Ch.owner.1)
      (belowErase D B C hcover Ch.owner.1 (Ch.occurrence d d.2.2))) =
      min (p d) (p Ch.owner) :=
  Ch.read_capped d d.2.2

end
end VaughtConjecture.Knight.ScopeReplicationCharts

end

end _Consolidated_021

-- Source: VaughtConjecture.Knight.ScopeReplicationAuxExtension
section _Consolidated_022

/-! # The auxiliary part of mixed extension, with individual cap receipts

At each target auxiliary use the prescription's actual copy of the same
prototype at the prescribed mixed scope. Literal retention follows from
nested copy equality. For cap retention, compare both occurrences to their
common target-scope copy in the actual ambient. No field readout determines
an unused rung's value, and no hidden-original lawfulness is assumed.
This is the auxiliary part only, not a theorem of whole extension lawfulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ScopeReplicationAuxExtension
open AmalgamationPlan Transform Value ExtOrd ScopeReplicationCarrier ScopeReplicationSemantics
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
  (D : CellScheme A) (B C : Finset ι)
  (hcover : ∀ c : Cell D, D.scope c ≠ A → D.scope c ⊆ B ∨ D.scope c ⊆ C)
  (sem : Semantics D)

def replica {U : Finset ι} {j : ℕ} (hU : U ∈ D.plan)
    (hm : U = A ∨ Mixed B C U) (hj : j ≤ U.card)
    (c : Cell D) (hc : D.scope c = A) (hg : D.grade c ≤ j) :
    (scheme D B C).below (U, j) :=
  ⟨atScope D B C U hU hm c hc (hg.trans hj),
    (atScope_index D B C U hU hm c hc (hg.trans hj)) ▸ ⟨le_rfl, hg⟩⟩

theorem replica_index {U j} (hU : U ∈ D.plan) (hm : U = A ∨ Mixed B C U) (hj : j ≤ U.card)
    (c) (hc) (hg) :
    (scheme D B C).cell (replica D B C hU hm hj c hc hg).1 = (U, D.grade c) :=
  atScope_index D B C U hU hm c hc (hg.trans hj)

theorem erase_replica {U j} (hU : U ∈ D.plan) (hm : U = A ∨ Mixed B C U) (hj : j ≤ U.card)
    (c) (hc) (hg) : erase D B C (replica D B C hU hm hj c hc hg).1 = c :=
  erase_atScope D B C U hU hm c hc (hg.trans hj)

variable {U V : Finset ι} {j : ℕ}
  (hU : U ∈ D.plan) (hmU : U = A ∨ Mixed B C U) (hjU : j ≤ U.card)

def value (p : (scheme D B C).below (U, j) → ExtOrd)
    (z : (scheme D B C).below (V, j)) (hz : D.scope (erase D B C z.1) = A) : ExtOrd :=
  p (replica D B C hU hmU hjU (erase D B C z.1) hz
    ((erase_grade D B C z.1).le.trans z.2.2))

/-- Exact retention at each prescribed auxiliary, irrespective of its height. -/
theorem literal (p : (scheme D B C).below (U, j) → ExtOrd)
    (hp : RespectsSemanticsBelow (rows D B C hcover sem) (U, j) p)
    (hUV : U ⊆ V) (z : (scheme D B C).below (U, j))
    (hz : D.scope (erase D B C z.1) = A) :
    value D B C hU hmU hjU p
      (CellScheme.below.mono (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩) z) hz = p z := by
  exact (copy_eq D B C hcover sem hp z
    (replica D B C hU hmU hjU (erase D B C z.1) hz
      ((erase_grade D B C z.1).le.trans z.2.2))
    (by
      change (scheme D B C).scope z.1 ⊆ ((scheme D B C).cell _).1
      rw [replica_index]; exact z.2.1)
    (erase_replica D B C hU hmU hjU _ _ _).symm).symm

/-- Any auxiliary under the target equals its own target-scope copy, in an
arbitrary lawful target-local section. -/
theorem eq_target_copy (hV : V ∈ D.plan) (hmV : V = A ∨ Mixed B C V) (hjV : j ≤ V.card)
    {q : (scheme D B C).below (V, j) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows D B C hcover sem) (V, j) q)
    (z : (scheme D B C).below (V, j)) (hz : D.scope (erase D B C z.1) = A) :
    q z = q (replica D B C hV hmV hjV (erase D B C z.1) hz
      ((erase_grade D B C z.1).le.trans z.2.2)) :=
  copy_eq D B C hcover sem hq z _
    (by
      change (scheme D B C).scope z.1 ⊆ ((scheme D B C).cell _).1
      rw [replica_index]; exact z.2.1)
    (erase_replica D B C hV hmV hjV _ _ _).symm

/-- Every auxiliary keeps its own old cap, including unused rungs and tips.
Only the actual prescription's cap equations and target lawfulness are used. -/
theorem cap (hV : V ∈ D.plan) (hmV : V = A ∨ Mixed B C V) (hjV : j ≤ V.card)
    (hUV : U ⊆ V) (p : (scheme D B C).below (U, j) → ExtOrd)
    {q : (scheme D B C).below (V, j) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows D B C hcover sem) (V, j) q)
    {γ : ExtOrd} (hag : ∀ d, min (q (CellScheme.below.mono
      (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩) d)) γ = min (p d) γ)
    (z : (scheme D B C).below (V, j)) (hz : D.scope (erase D B C z.1) = A) :
    min (value D B C hU hmU hjU p z hz) γ = min (q z) γ := by
  let u := replica D B C hU hmU hjU (erase D B C z.1) hz
    ((erase_grade D B C z.1).le.trans z.2.2)
  let v := replica D B C hV hmV hjV (erase D B C z.1) hz
    ((erase_grade D B C z.1).le.trans z.2.2)
  let u' := CellScheme.below.mono (D := scheme D B C) (show GradedLe (U, j) (V, j)
    from ⟨hUV, le_rfl⟩) u
  have huq : q u' = q v := copy_eq D B C hcover sem hq u' v
    (by
      change ((scheme D B C).cell u.1).1 ⊆ ((scheme D B C).cell v.1).1
      rw [replica_index, replica_index]; exact hUV)
    ((erase_replica D B C hU hmU hjU (erase D B C z.1) hz
      ((erase_grade D B C z.1).le.trans z.2.2)).trans
      (erase_replica D B C hV hmV hjV (erase D B C z.1) hz
        ((erase_grade D B C z.1).le.trans z.2.2)).symm)
  have hzq : q z = q v := eq_target_copy D B C hcover sem hV hmV hjV hq z hz
  exact (hag u).symm.trans (congrArg (fun x => min x γ) (huq.trans hzq.symm))

end
end VaughtConjecture.Knight.ScopeReplicationAuxExtension

end

end _Consolidated_022

-- Source: VaughtConjecture.Knight.ScopeReplicationLifting
section _Consolidated_023

/-! # Whole-target section equivalence and all-coordinate lift transport

On a full-scope graded domain, lawful replicated sections are exactly the
duplicates of lawful single-copy sections. This is derived from actual copy
equality. Consequently an original-face lift transfers with every occurrence's
cap retained. No mixed-prescription extension, source admission, or missing
original-face lift is assumed proved by this module.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ScopeReplicationLifting
open AmalgamationPlan Transform Value ExtOrd ScopeReplicationCarrier
open ScopeReplicationSemantics CoatomBoundaryExtension
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
  (D : CellScheme A) (B C : Finset ι)
  (hcover : ∀ c : Cell D, D.scope c ≠ A → D.scope c ⊆ B ∨ D.scope c ⊆ C)
  (sem : Semantics D)

def fullErase (j : ℕ) (d : (scheme D B C).below (A, j)) : D.below (A, j) :=
  ⟨erase D B C d.1, D.isPlan.subset_of_mem (D.scope_mem_plan _),
    (erase_grade D B C d.1).le.trans d.2.2⟩

def duplicate {j : ℕ} (p : D.below (A, j) → ExtOrd) : (scheme D B C).below (A, j) → ExtOrd :=
  p ∘ fullErase D B C j

theorem duplicate_lawful {j : ℕ} {p : D.below (A, j) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (A, j) p) :
    RespectsSemanticsBelow (rows D B C hcover sem) (A, j) (duplicate D B C p) :=
  duplicateBelow_respects D B C hcover sem (fun d => (fullErase D B C j d).2) hp

theorem restrict_duplicate {j : ℕ} (p : D.below (A, j) → ExtOrd) :
    duplicate D B C p ∘ ScopeReplicationCarrier.oldBelow D B C (A, j) = p := by
  funext d
  exact congrArg p (Subtype.ext (erase_old D B C d.1))

/-- Every auxiliary copy is retained individually, not reconstructed from
field readouts or a selected profile. -/
theorem duplicate_restrict {j : ℕ} {p : (scheme D B C).below (A, j) → ExtOrd}
    (hp : RespectsSemanticsBelow (rows D B C hcover sem) (A, j) p) :
    duplicate D B C (p ∘ ScopeReplicationCarrier.oldBelow D B C (A, j)) = p := by
  funext d
  apply (copy_eq D B C hcover sem hp d (ScopeReplicationCarrier.oldBelow D B C (A, j) (fullErase D B C j d))
    ?_ ?_).symm
  · change (scheme D B C).scope d.1 ⊆ (scheme D B C).scope (old D B C (erase D B C d.1))
    simpa only [CellScheme.scope, old_index] using scope_le_erase D B C d.1
  · exact (erase_old D B C (erase D B C d.1)).symm

/-- A single-copy original-face lift gives a replicated full-target lift at
the same external cap, bottom and top included. -/
theorem lift_to_full {I : Finset ι × ℕ} {j : ℕ} (h : GradedLe I (A, j))
    (hside : I.1 ⊆ B ∨ I.1 ⊆ C) (hl : CappedLift sem h) :
    CappedLift (rows D B C hcover sem) h := by
  intro p q γ hp hq hγ hag
  let p' := p ∘ ScopeReplicationCarrier.oldBelow D B C I
  let q' := q ∘ ScopeReplicationCarrier.oldBelow D B C (A, j)
  have hp' : RespectsSemanticsBelow sem I p' := restrict_respects D B C hcover sem hp
  have hq' : RespectsSemanticsBelow sem (A, j) q' := restrict_respects D B C hcover sem hq
  obtain ⟨r, hr, hcap, hread⟩ := hl p' q' γ hp' hq' hγ (fun d => hag (ScopeReplicationCarrier.oldBelow D B C I d))
  refine ⟨duplicate D B C r, duplicate_lawful D B C hcover sem hr, ?_, ?_⟩
  · intro d
    have hc := hcap (fullErase D B C j d)
    have he := congrFun (duplicate_restrict D B C hcover sem hq) d
    exact hc.trans (congrArg (fun x => min x γ) he)
  · intro d
    rcases cases D B C d.1 with ⟨c, hc⟩ | ⟨a, ha⟩
    · have hcI : GradedLe (D.cell c) I := by rw [← old_index D B C c, ← hc]; exact d.2
      have he : ScopeReplicationCarrier.oldBelow D B C I ⟨c, hcI⟩ = d := Subtype.ext hc.symm
      rw [← he]
      change r (fullErase D B C j (CellScheme.below.mono h
        (ScopeReplicationCarrier.oldBelow D B C I ⟨c, hcI⟩))) = p' ⟨c, hcI⟩
      have hf : fullErase D B C j (CellScheme.below.mono h
          (ScopeReplicationCarrier.oldBelow D B C I ⟨c, hcI⟩)) = CellScheme.below.mono h ⟨c, hcI⟩ :=
        Subtype.ext (erase_old D B C c)
      exact (congrArg r hf).trans (hread ⟨c, hcI⟩)
    · have hs : a.1.1.1 ⊆ I.1 := by
        simpa only [ha, added_index] using d.2.1
      exact (hside.elim (fun hb => a.2.2.1.1 (hs.trans hb))
        (fun hc => a.2.2.1.2 (hs.trans hc))).elim

end
end VaughtConjecture.Knight.ScopeReplicationLifting

end

end _Consolidated_023

-- Source: VaughtConjecture.Knight.ScopeReplicationRestriction
section _Consolidated_024

/-! # Restriction determines every auxiliary occurrence

The smaller mixed domain contains a copy of each relevant auxiliary prototype.
Two lawful target sections agreeing there agree at every auxiliary, including
copies at scopes incomparable with the prescribed scope. No field recognition
or hidden-original completion is assumed in this generic lemma.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ScopeReplicationRestriction
open AmalgamationPlan Transform Value ExtOrd ScopeReplicationCarrier
open ScopeReplicationSemantics ScopeReplicationAuxExtension
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
  (D : CellScheme A) (B C : Finset ι)
  (hcover : ∀ c : Cell D, D.scope c ≠ A → D.scope c ⊆ B ∨ D.scope c ⊆ C)
  (sem : Semantics D) {U V : Finset ι} {j : ℕ}
  (hU : U ∈ D.plan) (hmU : U = A ∨ Mixed B C U) (hjU : j ≤ U.card)
  (hV : V ∈ D.plan) (hmV : V = A ∨ Mixed B C V) (hjV : j ≤ V.card)
  (hUV : U ⊆ V)

include hU hmU hjU hV hmV hjV in
theorem auxiliary_eq {p q : (scheme D B C).below (V, j) → ExtOrd}
    (hp : RespectsSemanticsBelow (rows D B C hcover sem) (V, j) p)
    (hq : RespectsSemanticsBelow (rows D B C hcover sem) (V, j) q)
    (hag : ∀ d : (scheme D B C).below (U, j),
      p (CellScheme.below.mono (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩) d) =
      q (CellScheme.below.mono (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩) d))
    (z : (scheme D B C).below (V, j)) (hz : D.scope (erase D B C z.1) = A) :
    p z = q z := by
  let p₀ := p ∘ CellScheme.below.mono (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩)
  have hpz := cap D B C hcover sem hU hmU hjU hV hmV hjV hUV p₀ hp
    (γ := ⊤) (fun _ => rfl) z hz
  have hqz := cap D B C hcover sem hU hmU hjU hV hmV hjV hUV p₀ hq
    (γ := ⊤) (fun d => congrArg (fun x => min x ⊤) (hag d).symm) z hz
  simp only [min_top_right] at hpz hqz
  exact hpz.symm.trans hqz

end
end VaughtConjecture.Knight.ScopeReplicationRestriction

end

end _Consolidated_024

-- Source: VaughtConjecture.Knight.SeparatedSourceLayerCarrier
section _Consolidated_025

/-! # A source layer admitting retained proper owners at the same grade

Reuse the ordered sum inventory unchanged. Separation is the exact geometric
condition that a new full controller is not below an old owner. Proper scope
supplies it even when the old owner has the new controller's grade.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.SeparatedSourceLayerCarrier

open AmalgamationPlan Transform Value ExtOrd SourceLayerCarrier

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
variable (D : CellScheme A) (Q : Type*) [Fintype Q] (k : ℕ)
variable (hk : 0 < k) (hA : k ≤ A.card)

theorem separated_of_proper (hp : ∀ d : Cell D, D.scope d ≠ A) :
    ∀ d : Cell D, ¬ GradedLe (A, k) (D.cell d) := by
  intro d hd
  exact hp d (Finset.Subset.antisymm
    (D.isPlan.subset_of_mem (D.scope_mem_plan d)) hd.1)

variable (hseparated : ∀ d : Cell D, ¬ GradedLe (A, k) (D.cell d))

omit [Fintype Q] in
include hseparated in
theorem below_old (x : Cell D ⊕ Q) (c : Cell D)
    (h : GradedLe (index D Q k x) (D.cell c)) :
    ∃ d : D.below (D.cell c), x = .inl d.1 := by
  cases x with
  | inl d => exact ⟨⟨d, h⟩, rfl⟩
  | inr q => exact False.elim (hseparated c h)

noncomputable def ownerEquiv (c : Cell D) : D.below (D.cell c) ≃
    (scheme D Q k hk hA).below ((scheme D Q k hk hA).cell (toCell D Q k hk hA (.inl c))) :=
  Equiv.ofBijective
    (fun d => ⟨toCell D Q k hk hA (.inl d.1), by
      simpa only [cell_toCell, index] using d.2⟩)
    ⟨by
      intro d e h
      exact Subtype.ext ((old_order D Q k hk hA).injective (congrArg Subtype.val h)), by
      intro e
      have he : GradedLe (index D Q k (toOcc D Q k hk hA e.1)) (D.cell c) := by
        simpa only [cell_eq, toOcc_toCell, index] using e.2
      obtain ⟨d, hd⟩ := below_old D Q k hseparated _ c he
      refine ⟨d, Subtype.ext ?_⟩
      change toCell D Q k hk hA (.inl d.1) = e.1
      rw [← hd, toCell_toOcc]⟩

theorem ownerEquiv_val (c : Cell D) (d : D.below (D.cell c)) :
    (ownerEquiv D Q k hk hA hseparated c d).1 = toCell D Q k hk hA (.inl d.1) := rfl

include hseparated in
theorem old_not_full (d : Cell D) :
    (scheme D Q k hk hA).cell (toCell D Q k hk hA (.inl d)) ≠ (A, k) := by
  rw [cell_toCell]
  exact fun he => hseparated d (he.symm ▸ GradedLe.refl (A, k))

theorem old_occurrence (d : Cell (scheme D Q k hk hA))
    (hd : (scheme D Q k hk hA).cell d ≠ (A, k)) :
    ∃ x : Cell D, d = toCell D Q k hk hA (.inl x) := by
  cases he : toOcc D Q k hk hA d with
  | inl x => exact ⟨x, by rw [← he, toCell_toOcc]⟩
  | inr q => exact False.elim (hd (by rw [cell_eq, he]; rfl))

noncomputable def controller (q : Q) :
    SourcePrefixLayer.Controller (scheme D Q k hk hA) k :=
  ⟨toCell D Q k hk hA (.inr q), cell_toCell D Q k hk hA (.inr q)⟩

noncomputable def controllerEquiv : Q ≃ SourcePrefixLayer.Controller (scheme D Q k hk hA) k :=
  Equiv.ofBijective (controller D Q k hk hA) ⟨by
    intro p q hpq
    exact Sum.inr.inj ((enumeration D Q k hk hA).injective (congrArg Subtype.val hpq)), by
    intro c
    have hc := c.2
    rw [cell_eq] at hc
    cases he : toOcc D Q k hk hA c.1 with
    | inl d =>
      rw [he] at hc
      exact False.elim (hseparated d (hc.symm ▸ GradedLe.refl (A, k)))
    | inr q =>
      refine ⟨q, Subtype.ext ?_⟩
      change toCell D Q k hk hA (.inr q) = c.1
      rw [← he, toCell_toOcc]⟩

variable (sem : Semantics D)

noncomputable def oldTable : (Cell D ⊕ Q) → (Cell D ⊕ Q) → ExtOrd
  | .inl c, .inl d => AmalgamatedBoundaryRows.total sem c d
  | _, _ => ⊥

omit [Fintype Q] in
include hseparated in
theorem oldTable_visible (c d : Cell D ⊕ Q) (h : GradedLe (index D Q k d) (index D Q k c)) :
    SelfVis (index D Q k d).2 (oldTable D Q sem c d) := by
  cases c with
  | inl c =>
    obtain ⟨e, rfl⟩ := below_old D Q k hseparated d c h
    change SelfVis (D.grade e.1) (AmalgamatedBoundaryRows.total sem c e.1)
    rw [AmalgamatedBoundaryRows.total_below]
    exact (sem.orderly c e).symm
  | inr q => cases d <;> exact selfVis_bot _

noncomputable def base : Semantics (scheme D Q k hk hA) where
  E c d := oldTable D Q sem (toOcc D Q k hk hA c) (toOcc D Q k hk hA d.1)
  orderly c d := by
    have h : GradedLe (index D Q k (toOcc D Q k hk hA d.1))
        (index D Q k (toOcc D Q k hk hA c)) := by
      simpa only [← cell_eq] using d.2
    have hv := oldTable_visible D Q k hseparated sem _ _ h
    change oldTable D Q sem (toOcc D Q k hk hA c) (toOcc D Q k hk hA d.1) =
      extVisibilityReplace (oldTable D Q sem (toOcc D Q k hk hA c) (toOcc D Q k hk hA d.1))
        ((scheme D Q k hk hA).cell d.1).2 ((scheme D Q k hk hA).cell d.1).2
    simpa only [cell_eq] using hv.symm

theorem base_old (c : Cell D) (d : D.below (D.cell c)) :
    (base D Q k hk hA hseparated sem).E (toCell D Q k hk hA (.inl c))
      (ownerEquiv D Q k hk hA hseparated c d) = sem.E c d := by
  change oldTable D Q sem (toOcc D Q k hk hA (toCell D Q k hk hA (.inl c)))
    (toOcc D Q k hk hA (ownerEquiv D Q k hk hA hseparated c d).1) = _
  rw [ownerEquiv_val, toOcc_toCell, toOcc_toCell]
  exact AmalgamatedBoundaryRows.total_below sem c d

theorem base_respects_iff (c : Cell D)
    (p : (scheme D Q k hk hA).below
      ((scheme D Q k hk hA).cell (toCell D Q k hk hA (.inl c))) → ExtOrd) :
    RespectsSemanticsBelow (base D Q k hk hA hseparated sem) _ p ↔
      RespectsSemanticsBelow sem (D.cell c) (p ∘ ownerEquiv D Q k hk hA hseparated c) := by
  have h := respects_iff_of_equiv (sem' := sem) (sem := base D Q k hk hA hseparated sem)
    (ownerEquiv D Q k hk hA hseparated c)
    (fun d => (congrArg Prod.snd (cell_toCell D Q k hk hA (.inl d.1))).symm)
    (fun d e => ?_) (fun b d hd => ?_) (p ∘ ownerEquiv D Q k hk hA hseparated c)
  · have he : (p ∘ ownerEquiv D Q k hk hA hseparated c) ∘
        (ownerEquiv D Q k hk hA hseparated c).symm = p := by
      funext d; simp only [Function.comp_apply, Equiv.apply_symm_apply]
    rw [he] at h
    exact h.symm
  · change D.scope d.1 ⊆ D.scope e.1 ↔
      ((scheme D Q k hk hA).cell (toCell D Q k hk hA (.inl d.1))).1 ⊆
      ((scheme D Q k hk hA).cell (toCell D Q k hk hA (.inl e.1))).1
    rw [cell_toCell, cell_toCell]
    rfl
  · exact (base_old D Q k hk hA hseparated sem b.1 d).symm
end VaughtConjecture.Knight.SeparatedSourceLayerCarrier

end

end _Consolidated_025

-- Source: VaughtConjecture.Knight.HighLayerBountiful
section _Consolidated_026

/-! # Bountifulness survives a strictly higher full-scope layer

Only literal old rows and old bountifulness are required. A proper prescription
has no new-grade occurrences: lift below the old grade ceiling, then paste the
new upper tail at the original permitted cap. This does not cover prescribed
proper owners of the new grade, nor force positive upper continuation.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.HighLayerBountiful
open Transform Value ExtOrd CoatomBoundaryExtension AmalgamationPlan SourceLayerCarrier
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
variable (D : CellScheme A) (Q : Type*) [Fintype Q] (l : ℕ) (hl : 0 < l) (hlA : l ≤ A.card)

abbrev old (d : Cell D) := toCell D Q l hl hlA (.inl d)

/-- Exact domains whenever the new index is absent: proper scopes and low
full-scope cuts are handled by the same equivalence. -/
def equiv (J : Finset ι × ℕ) (hJ : ¬ GradedLe (A, l) J) :
    D.below J ≃ (scheme D Q l hl hlA).below J :=
  Equiv.ofBijective (fun d => ⟨old D Q l hl hlA d.1, by
    simpa only [old, cell_toCell, index] using d.2⟩) ⟨by
      intro d e h
      exact Subtype.ext ((old_order D Q l hl hlA).injective (congrArg Subtype.val h)), by
      intro d
      cases he : toOcc D Q l hl hlA d.1 with
      | inl c =>
        have hc : GradedLe (D.cell c) J := by
          simpa only [cell_eq, he, index] using d.2
        refine ⟨⟨c, hc⟩, Subtype.ext ?_⟩
        change toCell D Q l hl hlA (.inl c) = d.1
        rw [← he, toCell_toOcc]
      | inr q => exact False.elim (hJ (by
          simpa only [cell_eq, he, index] using d.2))⟩

theorem equiv_cell (J : Finset ι × ℕ) (hJ : ¬ GradedLe (A, l) J) (d : D.below J) :
    (scheme D Q l hl hlA).cell (equiv D Q l hl hlA J hJ d).1 = D.cell d.1 :=
  cell_toCell _ _ _ _ _ (.inl d.1)

variable (K : ℕ) (hK : ∀ d : Cell D, D.grade d ≤ K) (hKl : K < l)

include hK hKl in
theorem separated (d : Cell D) : ¬ GradedLe (A, l) (D.cell d) :=
  fun h => (not_le_of_gt hKl) (h.2.trans (hK d))

variable (sem : Semantics D) (out : Semantics (scheme D Q l hl hlA))
variable (hrow : ∀ (c : Cell D) (d : D.below (D.cell c)),
  out.E (old D Q l hl hlA c)
    (SeparatedSourceLayerCarrier.ownerEquiv D Q l hl hlA (separated D l K hK hKl) c d) =
    sem.E c d)

include hrow in
theorem respects_iff (J : Finset ι × ℕ) (hJ : ¬ GradedLe (A, l) J)
    (p : D.below J → ExtOrd) :
    RespectsSemanticsBelow sem J p ↔
      RespectsSemanticsBelow out J (p ∘ (equiv D Q l hl hlA J hJ).symm) := by
  apply respects_iff_of_equiv (equiv D Q l hl hlA J hJ)
    (fun d => (congrArg Prod.snd (equiv_cell D Q l hl hlA J hJ d)).symm)
    (fun d e => ?_) (fun b d _ => ?_) p
  · simp only [CellScheme.scope, equiv_cell]
  · exact (hrow b.1 d).symm

include hrow in
theorem pullback_respects {J : Finset ι × ℕ} (hJ : ¬ GradedLe (A, l) J)
    {q : (scheme D Q l hl hlA).below J → ExtOrd}
    (hq : RespectsSemanticsBelow out J q) :
    RespectsSemanticsBelow sem J (q ∘ equiv D Q l hl hlA J hJ) := by
  apply (respects_iff D Q l hl hlA K hK hKl sem out hrow J hJ _).mpr
  simpa only [Function.comp_def, Equiv.apply_symm_apply] using hq

include hrow in
theorem transport_lift {I J : Finset ι × ℕ} (h : GradedLe I J)
    (hJ : ¬ GradedLe (A, l) J) (hb : CappedLift sem h) : CappedLift out h := by
  intro p q γ hp hq hγ hag
  have hI : ¬ GradedLe (A, l) I := fun hI => hJ (hI.trans h)
  let eI := equiv D Q l hl hlA I hI
  let eJ := equiv D Q l hl hlA J hJ
  have hm (d : D.below I) :
      eJ (CellScheme.below.mono h d) = CellScheme.below.mono h (eI d) := rfl
  obtain ⟨r, hr, hcap, hread⟩ := hb (p ∘ eI) (q ∘ eJ) γ
    (pullback_respects D Q l hl hlA K hK hKl sem out hrow hI hp)
    (pullback_respects D Q l hl hlA K hK hKl sem out hrow hJ hq) hγ
    (fun d => hag (eI d))
  refine ⟨r ∘ eJ.symm,
    (respects_iff D Q l hl hlA K hK hKl sem out hrow J hJ r).mp hr, fun d => ?_, fun d => ?_⟩
  · simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hcap (eJ.symm d)
  · have hd : eJ.symm (CellScheme.below.mono h d) =
        CellScheme.below.mono h (eI.symm d) := by
      apply eJ.injective
      rw [Equiv.apply_symm_apply, hm, Equiv.apply_symm_apply]
    rw [Function.comp_apply, hd, hread]
    exact congrArg p (eI.apply_symm_apply d)

end
end VaughtConjecture.Knight.HighLayerBountiful

namespace VaughtConjecture.Knight
open Transform Value ExtOrd CoatomBoundaryExtension

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {sem : Semantics D}

/-- Proper-to-full lifting above an effective prescribed grade ceiling.
The lower lift is an actual already-proved clause, not a new-output completion
assumption. Every old prescribed value, including top, remains literal. -/
theorem cappedLift_of_prescribed_grade_bound {C B : Finset ι} {i n : ℕ}
    (hCB : C ⊆ B) (hin : i ≤ n)
    (hbound : ∀ d : D.below (C, n), D.grade d.1 ≤ i)
    (hlower : CappedLift sem (show GradedLe (C, i) (B, i) from ⟨hCB, le_rfl⟩)) :
    CappedLift sem (show GradedLe (C, n) (B, n) from ⟨hCB, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  let hCi : GradedLe (C, i) (C, n) := ⟨Finset.Subset.refl _, hin⟩
  let hBi : GradedLe (B, i) (B, n) := ⟨Finset.Subset.refl _, hin⟩
  let hlow : GradedLe (C, i) (B, i) := ⟨hCB, le_rfl⟩
  obtain ⟨u, hu, hucap, huread⟩ := hlower
    (p ∘ CellScheme.below.mono hCi) (q ∘ CellScheme.below.mono hBi) γ
    (hp.mono hCi) (hq.mono hBi) (hγ.mono hin) (fun d => hag (CellScheme.below.mono hCi d))
  obtain ⟨r, hr, hcap, hread⟩ := bountiful_same_scope sem hBi u q γ hu hq hγ
    (fun d => (hucap d).symm)
  refine ⟨r, hr, hcap, fun d => ?_⟩
  let e : D.below (C, i) := ⟨d.1, d.2.1, hbound d⟩
  exact (hread (CellScheme.below.mono hlow e)).trans (huread e)

end VaughtConjecture.Knight

namespace VaughtConjecture.Knight.HighLayerBountiful
open Transform Value ExtOrd CoatomBoundaryExtension AmalgamationPlan SourceLayerCarrier
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
variable (D : CellScheme A) (Q : Type*) [Fintype Q] (l : ℕ) (hl : 0 < l) (hlA : l ≤ A.card)
variable (K : ℕ) (hK : ∀ d : Cell D, D.grade d ≤ K) (hKl : K < l)
variable (sem : Semantics D) (out : Semantics (scheme D Q l hl hlA))
variable (hrow : ∀ (c : Cell D) (d : D.below (D.cell c)),
  out.E (old D Q l hl hlA c)
    (SeparatedSourceLayerCarrier.ownerEquiv D Q l hl hlA (separated D l K hK hKl) c d) =
    sem.E c d)

include hrow in
/-- No condition on the new source profiles is needed for this lifting
reduction: their consistency is a separate construction theorem. -/
theorem bountiful (hpos : 0 < K) (hb : sem.IsBountiful) : out.IsBountiful := by
  have hmax (d : Cell (scheme D Q l hl hlA)) : (scheme D Q l hl hlA).grade d ≤ l := by
    rw [CellScheme.grade, cell_eq]
    cases toOcc D Q l hl hlA d with
    | inl x => exact (hK x).trans hKl.le
    | inr q => exact le_rfl
  apply EffectiveGradeLifting.bountiful_of_bounded_same_grade hmax hl
  intro C B n hC hB hn hCB
  change (C, n) ∈ Plan.gradedPlan D.plan at hC
  change (B, n) ∈ Plan.gradedPlan D.plan at hB
  by_cases hnew : GradedLe (A, l) (B, n)
  · have hBA : B = A := Finset.Subset.antisymm
      (D.isPlan.subset_of_mem (Plan.mem_gradedPlan.mp hB).1) hnew.1
    have hnl : n = l := le_antisymm hn hnew.2
    subst B; subst n
    by_cases hCA : C = A
    · subst C; exact lift_refl
    have hproper : ¬ A ⊆ C := fun hAC => hCA (Finset.Subset.antisymm hCB hAC)
    apply cappedLift_of_prescribed_grade_bound hCB hKl.le
    · intro d
      obtain ⟨c, hc⟩ := (equiv D Q l hl hlA (C, l) (fun h => hproper h.1)).surjective d
      rw [← hc]
      change ((scheme D Q l hl hlA).cell _).2 ≤ K
      rw [equiv_cell]
      exact hK c.1
    · apply transport_lift D Q l hl hlA K hK hKl sem out hrow
        (I := (C, K)) (J := (A, K)) ⟨hCB, le_rfl⟩
        (fun h => (not_le_of_gt hKl) h.2)
      apply lift_of_bountiful hb
      · exact Plan.mem_gradedPlan.mpr
          ⟨(Plan.mem_gradedPlan.mp hC).1, hpos, hKl.le.trans (Plan.mem_gradedPlan.mp hC).2.2⟩
      · exact Plan.mem_gradedPlan.mpr
          ⟨(Plan.mem_gradedPlan.mp hB).1, hpos, hKl.le.trans hlA⟩
  · exact transport_lift D Q l hl hlA K hK hKl sem out hrow
      (I := (C, n)) (J := (B, n)) ⟨hCB, le_rfl⟩ hnew
      (lift_of_bountiful hb hC hB ⟨hCB, le_rfl⟩)

end
end VaughtConjecture.Knight.HighLayerBountiful

end

end _Consolidated_026

-- Source: VaughtConjecture.Knight.HighLayerSections
section _Consolidated_027

/-! # Literal section supply with a zero high tail

This construction accepts arbitrary lawful old values, including literal top.
It requires neither positive continuation nor a supported canonical encoding.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.HighLayerBountiful
open Transform Value ExtOrd CoatomBoundaryExtension SourceLayerCarrier GradeTailRestoration
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
variable (D : CellScheme A) (Q : Type*) [Fintype Q] (l : ℕ) (hl : 0 < l) (hlA : l ≤ A.card)
variable (K : ℕ) (hK : ∀ d : Cell D, D.grade d ≤ K) (hKl : K < l)
variable (sem : Semantics D) (out : Semantics (scheme D Q l hl hlA))
variable (hrow : ∀ (c : Cell D) (d : D.below (D.cell c)),
  out.E (old D Q l hl hlA c)
    (SeparatedSourceLayerCarrier.ownerEquiv D Q l hl hlA (separated D l K hK hKl) c d) =
    sem.E c d)

include hrow in
theorem exists_zero_tail {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) :
    ∃ r : Cell (scheme D Q l hl hlA) → ExtOrd,
      RespectsSemantics out r ∧
      (∀ d, r (old D Q l hl hlA d) = p d) ∧
      ∀ q : Q, r (SourceLayerCarrier.controller D Q l hl hlA q).1 = ⊥ := by
  let e := equiv D Q l hl hlA (A, K) (fun h => (not_le_of_gt hKl) h.2)
  let v : (scheme D Q l hl hlA).below (A, K) → ExtOrd := fun d => p (e.symm d).1
  have hv : RespectsSemanticsBelow out (A, K) v :=
    (respects_iff D Q l hl hlA K hK hKl sem out hrow (A, K)
      (fun h => (not_le_of_gt hKl) h.2) _).mp (hp.toBelow _)
  let u : (scheme D Q l hl hlA).below (A, l) → ExtOrd := fun _ => ⊥
  have hu : RespectsSemanticsBelow out (A, l) u :=
    (bottomSection out (A, l) (A, l)).left_lawful
  have hs : RespectsSemanticsBelow out (A, l) (splice u v) :=
    splice_respects hKl.le hu hv (M := ⊥) (fun _ _ => le_rfl)
      (fun _ => by simp only [u, min_bot_right])
  have hall (d : Cell (scheme D Q l hl hlA)) :
      GradedLe ((scheme D Q l hl hlA).cell d) (A, l) := by
    refine ⟨(scheme D Q l hl hlA).isPlan.subset_of_mem
      ((scheme D Q l hl hlA).scope_mem_plan d), ?_⟩
    rw [cell_eq]
    cases toOcc D Q l hl hlA d with
    | inl x => exact (hK x).trans hKl.le
    | inr q => exact le_rfl
  refine ⟨fun d => splice u v ⟨d, hall d⟩, hs.toRespects hall, ?_, ?_⟩
  · intro d
    have hd : (scheme D Q l hl hlA).grade (old D Q l hl hlA d) ≤ K := by
      simpa only [CellScheme.grade, old, cell_toCell, index] using hK d
    apply (splice_low u v ⟨old D Q l hl hlA d, hall _⟩ hd).trans
    let d₀ : D.below (A, K) := ⟨d, D.isPlan.subset_of_mem (D.scope_mem_plan d), hK d⟩
    change p (e.symm (e d₀)).1 = p d
    rw [Equiv.symm_apply_apply]
  · intro q
    apply splice_high u v _
    change ¬ ((scheme D Q l hl hlA).cell
      (SourceLayerCarrier.controller D Q l hl hlA q).1).2 ≤ K
    rw [(SourceLayerCarrier.controller D Q l hl hlA q).2]
    exact not_le_of_gt hKl

end
end VaughtConjecture.Knight.HighLayerBountiful

end

end _Consolidated_027

-- Source: VaughtConjecture.Knight.ProperBoundarySourceLayer
section _Consolidated_028

/-! # Common-prefix rows over a genuinely mixed proper boundary

The old inventory may contain active owners at the new grade. Every old
occurrence is a boundary coordinate, so the lower section is constructed by
literal readback, not supplied as a future completion. This installs the
full-grade layer; it does not fill missing indices of the support plan.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.ProperBoundarySourceLayer

open Transform Value ExtOrd SourcePrefixRows
open SourceLayerCarrier

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
variable (D : CellScheme A) (sem : Semantics D)
variable (Q : Type*) [Fintype Q] (k : ℕ) (hk : 0 < k) (hA : k ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)
variable (hgrade : ∀ d : Cell D, D.grade d ≤ k)

noncomputable abbrev carrier := SourceLayerCarrier.scheme D Q k hk hA

noncomputable abbrev old (d : Cell D) : Cell (carrier D Q k hk hA) :=
  toCell D Q k hk hA (.inl d)

noncomputable abbrev ownerEquiv (c : Cell D) :=
  SeparatedSourceLayerCarrier.ownerEquiv D Q k hk hA
    (SeparatedSourceLayerCarrier.separated_of_proper D k hproper) c

noncomputable abbrev base : Semantics (carrier D Q k hk hA) :=
  SeparatedSourceLayerCarrier.base D Q k hk hA
    (SeparatedSourceLayerCarrier.separated_of_proper D k hproper) sem

noncomputable def member (c : SourcePrefixLayer.Controller (carrier D Q k hk hA) k) : Q :=
  (SeparatedSourceLayerCarrier.controllerEquiv D Q k hk hA
    (SeparatedSourceLayerCarrier.separated_of_proper D k hproper)).symm c

theorem member_controller (q : Q) :
    member D Q k hk hA hproper (controller D Q k hk hA q) = q :=
  (SeparatedSourceLayerCarrier.controllerEquiv D Q k hk hA
    (SeparatedSourceLayerCarrier.separated_of_proper D k hproper)).symm_apply_apply q

noncomputable def lower (p : Q → Cell D → ExtOrd) (q : Q)
    (d : Cell (carrier D Q k hk hA)) : ExtOrd :=
  match toOcc D Q k hk hA d with
  | .inl x => p q x
  | .inr _ => ⊥

theorem lower_old (p : Q → Cell D → ExtOrd) (q : Q) (d : Cell D) :
    lower D Q k hk hA p q (old D Q k hk hA d) = p q d := by
  simp only [lower, old, toOcc_toCell]

variable (G : Finset ExtOrd) (C : ExtOrd)
variable (hbot : ⊥ ∈ G) (hC : C ∈ G) (hG : ∀ h ∈ G, h ≤ C)
variable (hvis : ∀ h ∈ G, SelfVis k h)
variable (p : Q → Cell D → ExtOrd)
variable (hp : ∀ q, RespectsSemantics sem (p q))
variable (hb : ∀ q d, p q d ≤ C)

noncomputable def data : SourcePrefixLayer.Data (carrier D Q k hk hA) k (Cell D) where
  base := base D sem Q k hk hA hproper
  max_grade d := by
    rw [CellScheme.grade, cell_eq]
    cases toOcc D Q k hk hA d with
    | inl x => exact hgrade x
    | inr q => exact le_rfl
  grid := G
  bot_mem := hbot
  ceiling := C
  ceiling_mem := hC
  grid_bound := hG
  grid_visible := hvis
  boundary c := p (member D Q k hk hA hproper c)
  lower c := lower D Q k hk hA p (member D Q k hk hA hproper c)
  lower_bound c d hd := by
    obtain ⟨x, rfl⟩ := old_occurrence D Q k hk hA d hd
    rw [lower_old]
    exact hb _ x
  lower_lawful c d hd := by
    obtain ⟨x, rfl⟩ := old_occurrence D Q k hk hA d hd
    apply (SeparatedSourceLayerCarrier.base_respects_iff D Q k hk hA
      (SeparatedSourceLayerCarrier.separated_of_proper D k hproper) sem x _).mpr
    change RespectsSemanticsBelow sem (D.cell x)
      (fun d => lower D Q k hk hA p (member D Q k hk hA hproper c)
        (old D Q k hk hA d.1))
    simpa only [lower_old] using (hp (member D Q k hk hA hproper c)).toBelow (D.cell x)
  grid_agreement a b h _ hab d hd := by
    obtain ⟨x, rfl⟩ := old_occurrence D Q k hk hA d hd
    simpa only [lower_old] using hab x

noncomputable abbrev rows :=
  (data D sem Q k hk hA hproper hgrade G C hbot hC hG hvis p hp hb).rows

noncomputable def sectionOf (q : Q) : Cell (carrier D Q k hk hA) → ExtOrd :=
  (data D sem Q k hk hA hproper hgrade G C hbot hC hG hvis p hp hb).profile
    (controller D Q k hk hA q)

theorem section_old (q : Q) (d : Cell D) :
    sectionOf D sem Q k hk hA hproper hgrade G C hbot hC hG hvis p hp hb q
      (old D Q k hk hA d) = p q d := by
  rw [sectionOf, SourcePrefixLayer.Data.profile_old _ _ (SeparatedSourceLayerCarrier.old_not_full
    D Q k hk hA (SeparatedSourceLayerCarrier.separated_of_proper D k hproper) d)]
  change lower D Q k hk hA p
    (member D Q k hk hA hproper (controller D Q k hk hA q)) (old D Q k hk hA d) = _
  rw [member_controller, lower_old]

theorem section_lawful (q : Q) :
    RespectsSemantics (rows D sem Q k hk hA hproper hgrade G C hbot hC hG hvis p hp hb)
      (sectionOf D sem Q k hk hA hproper hgrade G C hbot hC hG hvis p hp hb q) :=
  SourcePrefixLayer.Data.profile_respects _ _

theorem inherited_row (c : Cell D) (d : D.below (D.cell c)) :
    (rows D sem Q k hk hA hproper hgrade G C hbot hC hG hvis p hp hb).E
      (old D Q k hk hA c) (ownerEquiv D Q k hk hA hproper c d) = sem.E c d := by
  rw [SourcePrefixLayer.Data.row_old _ (SeparatedSourceLayerCarrier.old_not_full
    D Q k hk hA (SeparatedSourceLayerCarrier.separated_of_proper D k hproper) c)]
  exact SeparatedSourceLayerCarrier.base_old D Q k hk hA
    (SeparatedSourceLayerCarrier.separated_of_proper D k hproper) sem c d

theorem consistent (hs : sem.IsConsistent) :
    (rows D sem Q k hk hA hproper hgrade G C hbot hC hG hvis p hp hb).IsConsistent := by
  apply SourcePrefixLayer.Data.consistent
  intro d hd
  obtain ⟨c, rfl⟩ := old_occurrence D Q k hk hA d hd
  apply (SeparatedSourceLayerCarrier.base_respects_iff D Q k hk hA
    (SeparatedSourceLayerCarrier.separated_of_proper D k hproper) sem c _).mpr
  have he : (base D sem Q k hk hA hproper).E (old D Q k hk hA c) ∘
      ownerEquiv D Q k hk hA hproper c = sem.E c := by
    funext d
    exact SeparatedSourceLayerCarrier.base_old D Q k hk hA
      (SeparatedSourceLayerCarrier.separated_of_proper D k hproper) sem c d
  change RespectsSemanticsBelow sem (D.cell c)
    ((base D sem Q k hk hA hproper).E (old D Q k hk hA c) ∘
      ownerEquiv D Q k hk hA hproper c)
  rw [he]
  exact hs c

theorem section_prefix (a b : Q) {h : ExtOrd} (hh : h ∈ G)
    (hab : Agree (p a) (p b) h) :
    Agree (sectionOf D sem Q k hk hA hproper hgrade G C hbot hC hG hvis p hp hb a)
      (sectionOf D sem Q k hk hA hproper hgrade G C hbot hC hG hvis p hp hb b) h := by
  apply SourcePrefixLayer.Data.profile_prefix _ hh
  change Agree (p (member D Q k hk hA hproper (controller D Q k hk hA a)))
    (p (member D Q k hk hA hproper (controller D Q k hk hA b))) h
  simpa only [member_controller] using hab

theorem section_supported (q : Q) (d : Cell (carrier D Q k hk hA)) :
    Supported G k (p q)
      (sectionOf D sem Q k hk hA hproper hgrade G C hbot hC hG hvis p hp hb q d) := by
  have hs := SourcePrefixLayer.Data.profile_supported
    (data D sem Q k hk hA hproper hgrade G C hbot hC hG hvis p hp hb)
    (fun c x hx => ?_) (controller D Q k hk hA q) d
  · change Supported G k (p (member D Q k hk hA hproper (controller D Q k hk hA q))) _ at hs
    simpa only [member_controller, sectionOf] using hs
  · obtain ⟨x, rfl⟩ := old_occurrence D Q k hk hA x hx
    exact Or.inr (Or.inr (Or.inl ⟨x, lower_old D Q k hk hA p _ x⟩))

end VaughtConjecture.Knight.ProperBoundarySourceLayer

end

end _Consolidated_028

-- Source: VaughtConjecture.Knight.PairedBoundarySections
section _Consolidated_029

/-! # Constructed paired-decoded sections of a proper boundary layer

The finite controller family, incoming normalization, rows, and selected decoded
sections are constructed from the actual boundary semantics. Retained owners may
have the new grade and arbitrary long source rows. The new rows alone are short.

This is one layer, with every old occurrence in its proper boundary. It supplies
the decoder-to-carrier step of Plan 29, not the induction adding all lower full
indices, arbitrary-ambient lifting, or coatom amalgamation.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.PairedBoundarySections

open Transform Value ExtOrd SourcePrefixRows SharpWitnessComposition
open PairedSlotEncoding PairedSlotComparison

noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ)

/-- All lawful short coded profiles, not a chosen list of displays. Including
non-normalized coded profiles avoids needing idempotence for family membership. -/
def Profile := {p : Cell D → ExtOrd // RespectsSemantics sem p ∧
  (∀ d, p d ∈ ExtOrd.codedAlphabet (2 * Fintype.card (Cell D)) j) ∧ ∀ d, Short j (p d)}

instance : Fintype (Profile sem j) :=
  by
    unfold Profile
    refine Set.Finite.fintype (s := {p : Cell D → ExtOrd | RespectsSemantics sem p ∧
        (∀ d, p d ∈ ExtOrd.codedAlphabet (2 * Fintype.card (Cell D)) j) ∧ ∀ d, Short j (p d)}) ?_
    apply (codedLabellings_finite (Cell D) (2 * Fintype.card (Cell D)) j).subset
    intro p h
    exact h.2.1

theorem normalize_lawful (hg : ∀ d : Cell D, D.grade d ≤ j)
    {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) :
    RespectsSemantics sem (PairedSlotEncoding.normalize j p) := by
  have hr := FiniteOrbitEmbedding.map_respects (hp.toBelow (A, j))
    (fun d => hg d.1) (PairedSlotIncoming.encoder_witness j (values p))
    (PairedSlotIncoming.encoder_reflects_bottom j (values p))
  have hw := hr.toRespects
    (fun d => ⟨D.isPlan.subset_of_mem (D.scope_mem_plan d), hg d⟩)
  change RespectsSemantics sem (fun d => PairedSlotIncoming.encoder j (values p) (p d)) at hw
  simpa only [PairedSlotIncoming.encoder_profile] using hw

def encode (hg : ∀ d : Cell D, D.grade d ≤ j)
    {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤) :
    Profile sem j :=
  ⟨PairedSlotEncoding.normalize j p, normalize_lawful sem j hg hp,
    fun d => normalize_mem j p d (ht d), PairedSlotProfiles.normalize_short j p⟩

def ceiling : ExtOrd :=
  ofOrd (Ordinal.omega0 * (2 * Fintype.card (Cell D) + 1 : ℕ) + j)

theorem grid_bound {h : ExtOrd} (hh : h ∈ sourceGrid j (Fintype.card (Cell D))) :
    h ≤ ceiling (D := D) j := by
  classical
  rcases Finset.mem_insert.mp hh with rfl | hh
  · exact bot_le
  · obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp hh
    have hb' : b ≤ 2 * Fintype.card (Cell D) + 1 := by
      have := Finset.mem_range.mp hb
      omega
    apply ofOrd_le_ofOrd.mpr
    gcongr

theorem grid_short {h : ExtOrd} (hh : h ∈ sourceGrid j (Fintype.card (Cell D))) :
    Short j h := by
  classical
  rcases Finset.mem_insert.mp hh with rfl | hh
  · exact Or.inl rfl
  · obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp hh
    exact Or.inr (Or.inr ⟨_, rfl, by rw [finitePart_mul_add]⟩)

theorem profile_bound (q : Profile sem j) (d : Cell D) : q.val d ≤ ceiling (D := D) j := by
  rcases ExtOrd.mem_codedAlphabet_iff.mp (q.property.2.1 d) with hb | ⟨b, i, hb, hi, he⟩
  · rw [hb]; exact bot_le
  · have hij : i ≤ j := by
      rcases q.property.2.2 d with hz | hz | ⟨a, ha, haj⟩
      · exact (ofOrd_ne_bot _ (he.symm.trans hz)).elim
      · exact (ofOrd_ne_top _ (he.symm.trans hz)).elim
      · have ha' := ofOrd_inj.mp (he.symm.trans ha)
        simpa only [← ha', finitePart_mul_add] using haj
    rw [he]
    apply ofOrd_le_ofOrd.mpr
    have hb' := hb.trans (Nat.le_succ (2 * Fintype.card (Cell D)))
    gcongr

variable (hj : 0 < j) (hA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)
variable (hg : ∀ d : Cell D, D.grade d ≤ j)

abbrev scheme := ProperBoundarySourceLayer.carrier D (Profile sem j) j hj hA

abbrev old (d : Cell D) : Cell (scheme sem j hj hA) :=
  ProperBoundarySourceLayer.old D (Profile sem j) j hj hA d

abbrev data := ProperBoundarySourceLayer.data D sem (Profile sem j) j hj hA hproper hg
  (sourceGrid j (Fintype.card (Cell D))) (ceiling (D := D) j)
  (sourceGrid_bot _ _) (sourceGrid_endpoint le_rfl) (fun _ hh => grid_bound j hh)
  (fun _ hh => sourceGrid_visible hh) (fun q => q.val) (fun q => q.property.1)
  (profile_bound sem j)

abbrev rows : Semantics (scheme sem j hj hA) := (data sem j hj hA hproper hg).rows

abbrev ownerEquiv (c : Cell D) :=
  ProperBoundarySourceLayer.ownerEquiv D (Profile sem j) j hj hA hproper c

abbrev controller (q : Profile sem j) :=
  SourceLayerCarrier.controller D (Profile sem j) j hj hA q

abbrev source (q : Profile sem j) : Cell (scheme sem j hj hA) → ExtOrd :=
  (data sem j hj hA hproper hg).profile (controller sem j hj hA q)

theorem source_old (q : Profile sem j) (d : Cell D) :
    source sem j hj hA hproper hg q (old sem j hj hA d) = q.val d :=
  ProperBoundarySourceLayer.section_old D sem (Profile sem j) j hj hA hproper hg
    _ _ _ _ _ _ _ _ _ q d

theorem inherited_row (c : Cell D) (d : D.below (D.cell c)) :
    (rows sem j hj hA hproper hg).E (old sem j hj hA c)
      (ownerEquiv sem j hj hA hproper c d) = sem.E c d :=
  ProperBoundarySourceLayer.inherited_row D sem (Profile sem j) j hj hA hproper hg
    _ _ _ _ _ _ _ _ _ c d

theorem consistent (hs : sem.IsConsistent) :
    (rows sem j hj hA hproper hg).IsConsistent :=
  ProperBoundarySourceLayer.consistent D sem (Profile sem j) j hj hA hproper hg
    _ _ _ _ _ _ _ _ _ hs

theorem source_agreement (p q : Profile sem j) :
    Agree (source sem j hj hA hproper hg p) (source sem j hj hA hproper hg q)
      (cut (sourceGrid j (Fintype.card (Cell D))) p.val q.val) := by
  apply ProperBoundarySourceLayer.section_prefix D sem (Profile sem j) j hj hA hproper hg
    _ _ _ _ _ _ _ _ _ p q
    (cut_mem (sourceGrid_bot _ _) _ _) (agree_cut (sourceGrid_bot _ _) _ _)

theorem full_source_short (c : Cell (scheme sem j hj hA))
    (hc : (scheme sem j hj hA).scope c = A)
    (d : (scheme sem j hj hA).below ((scheme sem j hj hA).cell c)) :
    Short ((scheme sem j hj hA).grade c) ((rows sem j hj hA hproper hg).E c d) := by
  apply (data sem j hj hA hproper hg).full_source_short
    (fun _ hh => grid_short j hh) _ _ c hc d
  · intro q x hx
    obtain ⟨y, rfl⟩ := SourceLayerCarrier.old_occurrence D (Profile sem j) j hj hA x hx
    change Short j (ProperBoundarySourceLayer.lower D (Profile sem j) j hj hA
      (fun q => q.val) _ (old sem j hj hA y))
    rw [ProperBoundarySourceLayer.lower_old]
    exact (ProperBoundarySourceLayer.member D (Profile sem j) j hj hA hproper q).property.2.2 y
  · intro x hs hx
    obtain ⟨y, rfl⟩ := SourceLayerCarrier.old_occurrence D (Profile sem j) j hj hA x hx
    exact (hproper y (by simpa only [CellScheme.scope, SourceLayerCarrier.cell_toCell,
      SourceLayerCarrier.index] using hs)).elim

variable {G : Finset ExtOrd} {C : ExtOrd}

/-- A selected whole section, with no whole-section or decoder-comparison input. -/
def sectionOf {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)
    (G : Finset ExtOrd) (C : ExtOrd) (d : Cell (scheme sem j hj hA)) : ExtOrd :=
  PairedSlotDecoder.decode j (values p) G C
    (source sem j hj hA hproper hg (encode sem j hg hp ht) d)

theorem section_old {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) (d : Cell D) :
    sectionOf sem j hj hA hproper hg hp ht G C (old sem j hj hA d) = p d := by
  rw [sectionOf, source_old]
  exact PairedSlotDecoder.decode_normalize hG hC ht d

theorem section_bound {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (hC : SelfVis j C) (hb : ∀ d, p d ≤ C)
    (d : Cell (scheme sem j hj hA)) :
    sectionOf sem j hj hA hproper hg hp ht G C d ≤ C := by
  apply PairedSlotDecoder.decode_le hC
  intro a ha
  obtain ⟨x, hx⟩ := mem_values.mp ha
  simpa only [hx] using hb x

/-- Proper owners use the literal input's locality, not composition through
their possibly long source rows. New owners use short-source composition. -/
theorem section_lawful {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) :
    RespectsSemantics (rows sem j hj hA hproper hg)
      (sectionOf sem j hj hA hproper hg hp ht G C) := by
  apply (data sem j hj hA hproper hg).decoded_respects
    (controller sem j hj hA (encode sem j hg hp ht)) le_rfl
    (PairedSlotDecoder.decode_witness hG hC) _ (full_source_short sem j hj hA hproper hg)
  intro c hc
  have hc' : (scheme sem j hj hA).cell c ≠ (A, j) :=
    fun he => hc (congrArg Prod.fst he)
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence D (Profile sem j) j hj hA c hc'
  apply (SeparatedSourceLayerCarrier.base_respects_iff D (Profile sem j) j hj hA
    (SeparatedSourceLayerCarrier.separated_of_proper D j hproper) sem x _).mpr
  change RespectsSemanticsBelow sem (D.cell x) (fun d =>
    PairedSlotDecoder.decode j (values p) G C
      (ProperBoundarySourceLayer.lower D (Profile sem j) j hj hA (fun q => q.val)
        (ProperBoundarySourceLayer.member D (Profile sem j) j hj hA hproper
          (controller sem j hj hA (encode sem j hg hp ht))) (old sem j hj hA d.1)))
  simp only [controller, ProperBoundarySourceLayer.member_controller,
    ProperBoundarySourceLayer.lower_old]
  change RespectsSemanticsBelow sem (D.cell x)
    (fun d => PairedSlotDecoder.decode j (values p) G C (PairedSlotEncoding.normalize j p d.1))
  simpa only [PairedSlotDecoder.decode_normalize hG hC ht] using hp.toBelow (D.cell x)

theorem section_diagonal {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (hC : SelfVis j C) (hb : ∀ d, p d ≤ C) :
    sectionOf sem j hj hA hproper hg hp ht G C
      (controller sem j hj hA (encode sem j hg hp ht)).1 = C := by
  unfold sectionOf source
  rw [SourcePrefixLayer.Data.profile_diagonal]
  exact decode_reserved_ceiling hC hb

theorem section_supported {K : ℕ} (hjK : j ≤ K) (hC : C ∈ G)
    {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)
    (d : Cell (scheme sem j hj hA)) :
    OrbitPrefixSupport.Supported K (G : Set ExtOrd) p
      (sectionOf sem j hj hA hproper hg hp ht G C d) :=
  PairedSlotDecoder.decode_supported hjK hC _

/-- The paired comparison includes unused gaps. It yields agreement of every
actual output coordinate, not only of the old boundary or selected diagonal. -/
theorem section_agreement {p q : Cell D → ExtOrd}
    (hp : RespectsSemantics sem p) (hq : RespectsSemantics sem q)
    (htp : ∀ d, p d ≠ ⊤) (htq : ∀ d, q d ≠ ⊤)
    {C' h : ExtOrd} (hG : ∀ z ∈ G, SelfVis j z)
    (hC : SelfVis j C) (hC' : SelfVis j C') (hh : h ∈ G)
    (hhC : h ≤ C) (hhC' : h ≤ C') (hag : Agree p q h) :
    Agree (sectionOf sem j hj hA hproper hg hp htp G C)
      (sectionOf sem j hj hA hproper hg hq htq G C') h := by
  obtain ⟨heG, _, heAgree, hpReach, hqReach, hcompare⟩ :=
    largestCommonCut_spec hG hC hC' hh hhC hhC' htp htq hag
  have hs : Agree (source sem j hj hA hproper hg (encode sem j hg hp htp))
      (source sem j hj hA hproper hg (encode sem j hg hq htq)) (largestCommonCut j p q) :=
    ProperBoundarySourceLayer.section_prefix D sem (Profile sem j) j hj hA
      hproper hg _ _ _ _ _ _ _ _ _ (encode sem j hg hp htp) (encode sem j hg hq htq)
      heG heAgree
  exact hs.decode (PairedSlotDecoder.decode_witness hG hC).mono
    (PairedSlotDecoder.decode_witness hG hC').mono hpReach hqReach
    (fun d _ => hcompare _)

/-- A producer with the full grade/ceiling parameters of the coupled operator.
Properness follows from the finite ceiling; no coded whole section is supplied.
This still adds only one full-scope layer to a proper boundary. -/
theorem exists_supported_section {K : ℕ} (hjK : j ≤ K)
    {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (hG : ∀ z ∈ G, SelfVis K z) (hCG : C ∈ G) (hCt : C ≠ ⊤)
    (hb : ∀ d, p d ≤ C) :
    ∃ r : Cell (scheme sem j hj hA) → ExtOrd,
      RespectsSemantics (rows sem j hj hA hproper hg) r ∧
      (∀ d, r (old sem j hj hA d) = p d) ∧
      (∀ d, r d ≤ C) ∧
      (∀ d, OrbitPrefixSupport.Supported K (G : Set ExtOrd) p (r d)) := by
  have ht : ∀ d, p d ≠ ⊤ := by
    intro d hd
    exact hCt (top_le_iff.mp (hd ▸ hb d))
  have hv : ∀ z ∈ G, SelfVis j z := fun z hz => selfVis_mono (hG z hz) hjK
  exact ⟨sectionOf sem j hj hA hproper hg hp ht G C,
    section_lawful sem j hj hA hproper hg hp ht hv (hv C hCG),
    section_old sem j hj hA hproper hg hp ht hv (hv C hCG),
    section_bound sem j hj hA hproper hg hp ht (hv C hCG) hb,
    section_supported sem j hj hA hproper hg hjK hCG hp ht⟩

/-- Relative supply for two *constructed* sections. The ambient here is produced
from a second lawful boundary input; it is not an arbitrary ambient on the new
carrier. A retained owner above `h` remains literal, and every auxiliary capped
reading agrees with the constructed ambient at the original `h`. -/
theorem exists_agreeing_sections {p q : Cell D → ExtOrd}
    (hp : RespectsSemantics sem p) (hq : RespectsSemantics sem q)
    (htp : ∀ d, p d ≠ ⊤) (htq : ∀ d, q d ≠ ⊤)
    {C' h : ExtOrd} (hG : ∀ z ∈ G, SelfVis j z)
    (hC : SelfVis j C) (hC' : SelfVis j C') (hh : h ∈ G)
    (hhC : h ≤ C) (hhC' : h ≤ C') (hag : Agree p q h) :
    ∃ r s : Cell (scheme sem j hj hA) → ExtOrd,
      RespectsSemantics (rows sem j hj hA hproper hg) r ∧
      RespectsSemantics (rows sem j hj hA hproper hg) s ∧
      (∀ d, r (old sem j hj hA d) = p d) ∧
      (∀ d, s (old sem j hj hA d) = q d) ∧ Agree r s h :=
  ⟨sectionOf sem j hj hA hproper hg hp htp G C,
    sectionOf sem j hj hA hproper hg hq htq G C',
    section_lawful sem j hj hA hproper hg hp htp hG hC,
    section_lawful sem j hj hA hproper hg hq htq hG hC',
    section_old sem j hj hA hproper hg hp htp hG hC,
    section_old sem j hj hA hproper hg hq htq hG hC',
    section_agreement sem j hj hA hproper hg hp hq htp htq hG hC hC' hh hhC hhC' hag⟩

/-- Join the actual two-face boundary, then construct its section on the new
layer. The whole boundary's lawfulness is proved by gluing, not assumed. -/
theorem exists_over_faces {U V : Finset ι × ℕ}
    (a : CoatomBoundaryExtension.Section sem U V)
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    {K : ℕ} (hjK : j ≤ K) (hG : ∀ z ∈ G, SelfVis K z)
    (hCG : C ∈ G) (hCt : C ≠ ⊤)
    (hbU : ∀ d, a.onLeft d ≤ C) (hbV : ∀ d, a.onRight d ≤ C) :
    ∃ r : Cell (scheme sem j hj hA) → ExtOrd,
      RespectsSemantics (rows sem j hj hA hproper hg) r ∧
      (∀ d : D.below U, r (old sem j hj hA d.1) = a.onLeft d) ∧
      (∀ d : D.below V, r (old sem j hj hA d.1) = a.onRight d) ∧
      (∀ d, r d ≤ C) ∧
      (∀ d, OrbitPrefixSupport.Supported K (G : Set ExtOrd) (a.whole hcover) (r d)) := by
  have hb : ∀ d, a.whole hcover d ≤ C := by
    intro d
    rcases hcover d with hd | hd
    · rw [a.whole_left hcover ⟨d, hd⟩]
      exact hbU ⟨d, hd⟩
    · rw [a.whole_right hcover ⟨d, hd⟩]
      exact hbV ⟨d, hd⟩
  obtain ⟨r, hr, hread, hbound, hsupp⟩ :=
    exists_supported_section sem j hj hA hproper hg hjK
      (a.whole_respects hcover) hG hCG hCt hb
  exact ⟨r, hr, fun d => (hread d.1).trans (a.whole_left hcover d),
    fun d => (hread d.1).trans (a.whole_right hcover d), hbound, hsupp⟩

end
end VaughtConjecture.Knight.PairedBoundarySections

end

end _Consolidated_029

-- Source: VaughtConjecture.Knight.GradeCutBoundary
section _Consolidated_030

/-! # Exact ordered grade cuts of the retained boundary

Grade restriction filters actual occurrences, not source values. Every lower
domain at a retained grade is unchanged, including all availability witnesses.
The point plan is retained; completeness at grades above the cut is not asserted.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.GradeCutBoundary

open Transform Value ExtOrd
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
variable (D : CellScheme A) (j : ℕ)

def inventory : Finset (Cell D) := Finset.univ.filter (fun d => D.grade d ≤ j)

def scheme : CellScheme A where
  plan := D.plan
  isPlan := D.isPlan
  card := (inventory D j).card
  cell c := D.cell ((inventory D j).orderEmbOfFin rfl c)
  cell_mem _c := D.cell_mem _

def toCell : Cell (scheme D j) ↪o Cell D := (inventory D j).orderEmbOfFin rfl

theorem cell_eq (d : Cell (scheme D j)) : (scheme D j).cell d = D.cell (toCell D j d) := rfl

theorem grade_bound (d : Cell (scheme D j)) : D.grade (toCell D j d) ≤ j :=
  (Finset.mem_filter.mp ((inventory D j).orderEmbOfFin_mem rfl d)).2

theorem exhaustive {d : Cell D} (hd : D.grade d ≤ j) : ∃ c, toCell D j c = d := by
  have hm : d ∈ Set.range ((inventory D j).orderEmbOfFin (k := (inventory D j).card) rfl) := by
    rw [Finset.range_orderEmbOfFin]
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd⟩
  exact hm

def fromCell (d : Cell D) (hd : D.grade d ≤ j) : Cell (scheme D j) :=
  (exhaustive D j hd).choose

theorem to_from (d : Cell D) (hd : D.grade d ≤ j) :
    toCell D j (fromCell D j d hd) = d := (exhaustive D j hd).choose_spec

theorem from_to (d : Cell (scheme D j)) :
    fromCell D j (toCell D j d) (grade_bound D j d) = d :=
  (toCell D j).injective (to_from D j _ _)

def belowEquiv (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ j) :
    (scheme D j).below BJ ≃ D.below BJ :=
  Equiv.ofBijective (fun d => ⟨toCell D j d.1, d.2⟩) ⟨by
    intro a b hab
    have he : toCell D j a.1 = toCell D j b.1 :=
      congrArg (fun z : D.below BJ => z.1) hab
    exact Subtype.ext ((toCell D j).injective he), by
    intro d
    obtain ⟨c, hc⟩ := exhaustive D j (d.2.2.trans hBJ)
    refine ⟨⟨c, ?_⟩, Subtype.ext hc⟩
    simpa only [cell_eq, hc] using d.2⟩

theorem belowEquiv_val (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ j)
    (d : (scheme D j).below BJ) : (belowEquiv D j BJ hBJ d).1 = toCell D j d.1 := rfl

variable (sem : Semantics D)

def rows : Semantics (scheme D j) where
  E c d := sem.E (toCell D j c) (belowEquiv D j ((scheme D j).cell c) (grade_bound D j c) d)
  orderly c _d := sem.orderly (toCell D j c) _

theorem row_read (c : Cell (scheme D j)) (d : (scheme D j).below ((scheme D j).cell c)) :
    (rows D j sem).E c d =
      sem.E (toCell D j c) (belowEquiv D j ((scheme D j).cell c) (grade_bound D j c) d) := rfl

theorem respects_iff (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ j)
    (p : (scheme D j).below BJ → ExtOrd) :
    RespectsSemanticsBelow (rows D j sem) BJ p ↔
      RespectsSemanticsBelow sem BJ (p ∘ (belowEquiv D j BJ hBJ).symm) :=
  respects_iff_of_equiv (belowEquiv D j BJ hBJ) (fun _ => rfl) (fun _ _ => Iff.rfl)
    (fun _ _ _ => rfl) p

theorem pullback_respects {BJ : Finset ι × ℕ} (hBJ : BJ.2 ≤ j)
    {p : D.below BJ → ExtOrd} (hp : RespectsSemanticsBelow sem BJ p) :
    RespectsSemanticsBelow (rows D j sem) BJ (p ∘ belowEquiv D j BJ hBJ) := by
  apply (respects_iff D j sem BJ hBJ _).mpr
  simpa only [Function.comp_def, Equiv.apply_symm_apply] using hp

theorem restrict_respects {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) :
    RespectsSemantics (rows D j sem) (fun d => p (toCell D j d)) := by
  have hr := pullback_respects D j sem le_rfl (hp.toBelow (A, j))
  exact hr.toRespects (fun d => ⟨D.isPlan.subset_of_mem (D.scope_mem_plan _), grade_bound D j d⟩)

theorem consistent (hs : sem.IsConsistent) : (rows D j sem).IsConsistent := by
  intro c
  exact pullback_respects D j sem (grade_bound D j c) (hs (toCell D j c))

theorem proper (hp : ∀ d : Cell D, D.scope d ≠ A) (d : Cell (scheme D j)) :
    (scheme D j).scope d ≠ A := hp (toCell D j d)

end
end VaughtConjecture.Knight.GradeCutBoundary

end

end _Consolidated_030

-- Source: VaughtConjecture.Knight.GradeCutLayerCarrier
section _Consolidated_031

/-! # Admitting higher proper owners alongside a constructed lower layer

The small carrier adds full-scope grade-j controllers to the grade-j boundary
cut. The enlarged carrier retains the entire original boundary and the very
same controller inventory. Its lower domains through j are exactly the small
carrier's, while every proper old owner's lower domain is exactly the old one.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.GradeCutLayerCarrier

open Transform Value ExtOrd
open SourceLayerCarrier
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
variable (D : CellScheme A) (Q : Type*) [Fintype Q] (j : ℕ)
variable (hj : 0 < j) (hA : j ≤ A.card)

abbrev small := scheme (GradeCutBoundary.scheme D j) Q j hj hA
abbrev enlarged := scheme D Q j hj hA

def embedOcc : Cell (GradeCutBoundary.scheme D j) ⊕ Q → Cell D ⊕ Q :=
  Sum.map (GradeCutBoundary.toCell D j) id

def embed (d : Cell (small D Q j hj hA)) : Cell (enlarged D Q j hj hA) :=
  toCell D Q j hj hA (embedOcc D Q j (toOcc (GradeCutBoundary.scheme D j) Q j hj hA d))

theorem embed_toCell (x : Cell (GradeCutBoundary.scheme D j) ⊕ Q) :
    embed D Q j hj hA (toCell (GradeCutBoundary.scheme D j) Q j hj hA x) =
      toCell D Q j hj hA (embedOcc D Q j x) := by
  simp only [embed, toOcc_toCell]

theorem embed_cell (d : Cell (small D Q j hj hA)) :
    (enlarged D Q j hj hA).cell (embed D Q j hj hA d) =
      (small D Q j hj hA).cell d := by
  rw [embed, cell_toCell, cell_eq]
  cases toOcc (GradeCutBoundary.scheme D j) Q j hj hA d <;> rfl

theorem embed_injective : Function.Injective (embed D Q j hj hA) := by
  intro d e h
  apply (enumeration (GradeCutBoundary.scheme D j) Q j hj hA).symm.injective
  have he := (enumeration D Q j hj hA).injective h
  change embedOcc D Q j _ = embedOcc D Q j _ at he
  exact (Sum.map_injective.mpr
    ⟨(GradeCutBoundary.toCell D j).injective, Function.injective_id⟩) he

theorem small_grade (d : Cell (small D Q j hj hA)) :
    (small D Q j hj hA).grade d ≤ j := by
  change ((small D Q j hj hA).cell d).2 ≤ j
  rw [cell_eq]
  cases toOcc (GradeCutBoundary.scheme D j) Q j hj hA d with
  | inl c => exact GradeCutBoundary.grade_bound D j c
  | inr q => exact le_rfl

theorem exhaustive (d : Cell (enlarged D Q j hj hA))
    (hd : (enlarged D Q j hj hA).grade d ≤ j) : ∃ c, embed D Q j hj hA c = d := by
  cases he : toOcc D Q j hj hA d with
  | inl c =>
    have hc : D.grade c ≤ j := by
      simpa only [CellScheme.grade, cell_eq, he, index] using hd
    obtain ⟨a, ha⟩ := GradeCutBoundary.exhaustive D j hc
    refine ⟨toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inl a), ?_⟩
    rw [embed_toCell]
    change toCell D Q j hj hA (.inl (GradeCutBoundary.toCell D j a)) = d
    rw [ha, ← he, toCell_toOcc]
  | inr q =>
    refine ⟨toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inr q), ?_⟩
    rw [embed_toCell]
    change toCell D Q j hj hA (.inr q) = d
    rw [← he, toCell_toOcc]

def belowEquiv (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ j) :
    (small D Q j hj hA).below BJ ≃ (enlarged D Q j hj hA).below BJ :=
  Equiv.ofBijective (fun d => ⟨embed D Q j hj hA d.1, by
    simpa only [embed_cell] using d.2⟩) ⟨by
      intro d e h
      exact Subtype.ext (embed_injective D Q j hj hA (congrArg Subtype.val h)), by
      intro d
      obtain ⟨c, hc⟩ := exhaustive D Q j hj hA d.1 (d.2.2.trans hBJ)
      refine ⟨⟨c, ?_⟩, Subtype.ext hc⟩
      simpa only [← embed_cell D Q j hj hA c, hc] using d.2⟩

theorem belowEquiv_val (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ j)
    (d : (small D Q j hj hA).below BJ) :
    (belowEquiv D Q j hj hA BJ hBJ d).1 = embed D Q j hj hA d.1 := rfl

def wholeEquiv : Cell (small D Q j hj hA) ≃ (enlarged D Q j hj hA).below (A, j) :=
  Equiv.ofBijective (fun d => ⟨embed D Q j hj hA d, by
    rw [embed_cell]
    exact ⟨D.isPlan.subset_of_mem ((small D Q j hj hA).scope_mem_plan d),
      small_grade D Q j hj hA d⟩⟩) ⟨by
      intro d e h
      exact embed_injective D Q j hj hA (congrArg Subtype.val h), by
      intro d
      obtain ⟨c, hc⟩ := exhaustive D Q j hj hA d.1 d.2.2
      exact ⟨c, Subtype.ext hc⟩⟩

theorem wholeEquiv_val (d : Cell (small D Q j hj hA)) :
    (wholeEquiv D Q j hj hA d).1 = embed D Q j hj hA d := rfl

abbrev ownerEquiv (hp : ∀ d : Cell D, D.scope d ≠ A) (c : Cell D) :=
  SeparatedSourceLayerCarrier.ownerEquiv D Q j hj hA
    (SeparatedSourceLayerCarrier.separated_of_proper D j hp) c

def properEquiv (BJ : Finset ι × ℕ) (hB : ¬ A ⊆ BJ.1) :
    D.below BJ ≃ (enlarged D Q j hj hA).below BJ :=
  Equiv.ofBijective (fun d => ⟨toCell D Q j hj hA (.inl d.1), by
    simpa only [cell_toCell, index] using d.2⟩) ⟨by
      intro d e h
      exact Subtype.ext ((old_order D Q j hj hA).injective (congrArg Subtype.val h)), by
      intro d
      cases he : toOcc D Q j hj hA d.1 with
      | inl c =>
        have hc : GradedLe (D.cell c) BJ := by
          simpa only [cell_eq, he, index] using d.2
        refine ⟨⟨c, hc⟩, Subtype.ext ?_⟩
        change toCell D Q j hj hA (.inl c) = d.1
        rw [← he, toCell_toOcc]
      | inr q =>
        have hc : A ⊆ BJ.1 := by
          simpa only [CellScheme.scope, cell_eq, he, index] using d.2.1
        exact False.elim (hB hc)⟩

end
end VaughtConjecture.Knight.GradeCutLayerCarrier

end

end _Consolidated_031

-- Source: VaughtConjecture.Knight.GradeCutLayerRows
section _Consolidated_032

/-! # Literal row splice at a grade cut

Retain all proper boundary rows, including higher-grade and long rows. The
full-scope rows already constructed on the smaller grade cut are transported
across their exact lower domains; their source values are not renormalized.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.GradeCutLayerRows

open Transform Value ExtOrd SourceLayerCarrier GradeCutLayerCarrier
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
variable (D : CellScheme A) (Q : Type*) [Fintype Q] (j : ℕ)
variable (hj : 0 < j) (hA : j ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
variable (sem : Semantics D) (low : Semantics (small D Q j hj hA))

include hp in
theorem proper_scope (c : Cell D) : ¬ A ⊆ D.scope c := by
  intro hc
  exact hp c (Finset.Subset.antisymm (D.isPlan.subset_of_mem (D.scope_mem_plan c)) hc)

def oldBelow (c : Cell D) := properEquiv D Q j hj hA (D.cell c) (proper_scope D hp c)

def rowAt (x : Cell D ⊕ Q) : (enlarged D Q j hj hA).below (index D Q j x) → ExtOrd :=
  match x with
  | .inl c => fun d => sem.E c ((oldBelow D Q j hj hA hp c).symm d)
  | .inr q => fun d => low.E (toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inr q))
      ⟨((belowEquiv D Q j hj hA (A, j) le_rfl).symm d).1, by
        simpa only [cell_toCell, index] using
          ((belowEquiv D Q j hj hA (A, j) le_rfl).symm d).2⟩

theorem oldBelow_cell (c : Cell D) (d : (enlarged D Q j hj hA).below (D.cell c)) :
    D.cell ((oldBelow D Q j hj hA hp c).symm d).1 =
      (enlarged D Q j hj hA).cell d.1 := by
  have he := congrArg Subtype.val ((oldBelow D Q j hj hA hp c).apply_symm_apply d)
  change toCell D Q j hj hA (.inl _) = d.1 at he
  rw [← he, cell_toCell]
  rfl

theorem lowBelow_cell (d : (enlarged D Q j hj hA).below (A, j)) :
    (small D Q j hj hA).cell ((belowEquiv D Q j hj hA (A, j) le_rfl).symm d).1 =
      (enlarged D Q j hj hA).cell d.1 := by
  have he := congrArg Subtype.val
    ((belowEquiv D Q j hj hA (A, j) le_rfl).apply_symm_apply d)
  change embed D Q j hj hA _ = d.1 at he
  rw [← he, embed_cell]

theorem rowAt_orderly (x : Cell D ⊕ Q)
    (d : (enlarged D Q j hj hA).below (index D Q j x)) :
    rowAt D Q j hj hA hp sem low x d =
      extVisibilityReplace (rowAt D Q j hj hA hp sem low x d)
        ((enlarged D Q j hj hA).grade d.1) ((enlarged D Q j hj hA).grade d.1) := by
  cases x with
  | inl a =>
    have hv := sem.orderly a ((oldBelow D Q j hj hA hp a).symm d)
    have hg := congrArg Prod.snd (oldBelow_cell D Q j hj hA hp a d)
    change D.grade _ = (enlarged D Q j hj hA).grade d.1 at hg
    exact hv.trans (congrArg (fun i => extVisibilityReplace _ i i) hg)
  | inr q =>
    have hv := low.orderly (toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inr q))
      ⟨((belowEquiv D Q j hj hA (A, j) le_rfl).symm d).1, by
        rw [cell_toCell]
        exact ((belowEquiv D Q j hj hA (A, j) le_rfl).symm d).2⟩
    have hg := congrArg Prod.snd (lowBelow_cell D Q j hj hA d)
    change (small D Q j hj hA).grade _ = (enlarged D Q j hj hA).grade d.1 at hg
    exact hv.trans (congrArg (fun i => extVisibilityReplace _ i i) hg)

def rows : Semantics (enlarged D Q j hj hA) where
  E c d := rowAt D Q j hj hA hp sem low (toOcc D Q j hj hA c)
    ⟨d.1, by simpa only [← cell_eq] using d.2⟩
  orderly c d := rowAt_orderly D Q j hj hA hp sem low _ _

theorem rowAt_congr {x y : Cell D ⊕ Q} (hxy : x = y)
    {d : (enlarged D Q j hj hA).below (index D Q j x)}
    {e : (enlarged D Q j hj hA).below (index D Q j y)} (hde : d.1 = e.1) :
    rowAt D Q j hj hA hp sem low x d = rowAt D Q j hj hA hp sem low y e := by
  subst y
  rw [Subtype.ext hde]

theorem rows_toCell (x : Cell D ⊕ Q)
    (d : (enlarged D Q j hj hA).below ((enlarged D Q j hj hA).cell
      (toCell D Q j hj hA x))) :
    (rows D Q j hj hA hp sem low).E (toCell D Q j hj hA x) d =
      rowAt D Q j hj hA hp sem low x
        ⟨d.1, by simpa only [cell_toCell] using d.2⟩ :=
  rowAt_congr D Q j hj hA hp sem low (toOcc_toCell D Q j hj hA x) rfl

theorem old_row (c : Cell D) (d : D.below (D.cell c)) :
    (rows D Q j hj hA hp sem low).E (toCell D Q j hj hA (.inl c))
      (ownerEquiv D Q j hj hA hp c d) = sem.E c d := by
  rw [rows_toCell]
  change sem.E c ((oldBelow D Q j hj hA hp c).symm ((oldBelow D Q j hj hA hp c) d)) = _
  rw [Equiv.symm_apply_apply]

theorem controller_row (q : Q)
    (d : (small D Q j hj hA).below (A, j)) :
    (rows D Q j hj hA hp sem low).E (toCell D Q j hj hA (.inr q))
      ⟨embed D Q j hj hA d.1, by
        rw [cell_toCell, embed_cell]; exact d.2⟩ =
    low.E (toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inr q))
      ⟨d.1, by rw [cell_toCell]; exact d.2⟩ := by
  refine (rows_toCell D Q j hj hA hp sem low (.inr q) _).trans ?_
  apply low.E_congr' rfl
  exact congrArg (fun z : (small D Q j hj hA).below (A, j) => z.1)
    ((belowEquiv D Q j hj hA (A, j) le_rfl).symm_apply_apply d)

theorem old_respects_iff (c : Cell D)
    (p : (enlarged D Q j hj hA).below
      ((enlarged D Q j hj hA).cell (toCell D Q j hj hA (.inl c))) → ExtOrd) :
    RespectsSemanticsBelow (rows D Q j hj hA hp sem low) _ p ↔
      RespectsSemanticsBelow sem (D.cell c) (p ∘ ownerEquiv D Q j hj hA hp c) := by
  have ht := respects_iff_of_equiv (sem' := sem) (sem := rows D Q j hj hA hp sem low)
    (ownerEquiv D Q j hj hA hp c)
    (fun d => (congrArg Prod.snd (cell_toCell D Q j hj hA (.inl d.1))).symm)
    (fun d e => by
      change D.scope d.1 ⊆ D.scope e.1 ↔
        ((enlarged D Q j hj hA).cell (toCell D Q j hj hA (.inl d.1))).1 ⊆
        ((enlarged D Q j hj hA).cell (toCell D Q j hj hA (.inl e.1))).1
      rw [cell_toCell, cell_toCell]; rfl)
    (fun b d _ => (old_row D Q j hj hA hp sem low b.1 d).symm)
    (p ∘ ownerEquiv D Q j hj hA hp c)
  have he : (p ∘ ownerEquiv D Q j hj hA hp c) ∘
      (ownerEquiv D Q j hj hA hp c).symm = p := by
    funext d; simp only [Function.comp_apply, Equiv.apply_symm_apply]
  rw [he] at ht
  exact ht.symm

variable (hmatch : ∀ (c : Cell (GradeCutBoundary.scheme D j))
  (d : (GradeCutBoundary.scheme D j).below ((GradeCutBoundary.scheme D j).cell c)),
  low.E (toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inl c))
    (ownerEquiv (GradeCutBoundary.scheme D j) Q j hj hA (GradeCutBoundary.proper D j hp) c d) =
  (GradeCutBoundary.rows D j sem).E c d)

include hmatch

theorem embedded_row (c : Cell (small D Q j hj hA))
    (d : (small D Q j hj hA).below ((small D Q j hj hA).cell c)) :
    (rows D Q j hj hA hp sem low).E (embed D Q j hj hA c)
      ⟨embed D Q j hj hA d.1, by simpa only [embed_cell] using d.2⟩ = low.E c d := by
  obtain ⟨x, rfl⟩ := (enumeration (GradeCutBoundary.scheme D j) Q j hj hA).surjective c
  cases x with
  | inl a =>
    obtain ⟨e, rfl⟩ := (ownerEquiv (GradeCutBoundary.scheme D j) Q j hj hA
      (GradeCutBoundary.proper D j hp) a).surjective d
    have he := old_row D Q j hj hA hp sem low (GradeCutBoundary.toCell D j a)
      (GradeCutBoundary.belowEquiv D j ((GradeCutBoundary.scheme D j).cell a)
        (GradeCutBoundary.grade_bound D j a) e)
    refine (Semantics.E_congr' _ (embed_toCell D Q j hj hA (.inl a)) ?_).trans
      (he.trans (hmatch a e).symm)
    exact embed_toCell D Q j hj hA (.inl e.1)
  | inr q =>
    let e : (small D Q j hj hA).below (A, j) :=
      ⟨d.1, by
        have hc := d.2
        change GradedLe ((small D Q j hj hA).cell d.1)
          ((small D Q j hj hA).cell
            (toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inr q))) at hc
        rwa [cell_toCell] at hc⟩
    exact (Semantics.E_congr' _ (embed_toCell D Q j hj hA (.inr q)) rfl).trans
      (controller_row D Q j hj hA hp sem low q e)

theorem lower_respects_iff (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ j)
    (p : (small D Q j hj hA).below BJ → ExtOrd) :
    RespectsSemanticsBelow low BJ p ↔
      RespectsSemanticsBelow (rows D Q j hj hA hp sem low) BJ
        (p ∘ (belowEquiv D Q j hj hA BJ hBJ).symm) :=
  respects_iff_of_equiv (belowEquiv D Q j hj hA BJ hBJ)
    (fun d => (congrArg Prod.snd (embed_cell D Q j hj hA d.1)).symm)
    (fun d e => by
      change ((small D Q j hj hA).cell d.1).1 ⊆ ((small D Q j hj hA).cell e.1).1 ↔
        ((enlarged D Q j hj hA).cell (embed D Q j hj hA d.1)).1 ⊆
        ((enlarged D Q j hj hA).cell (embed D Q j hj hA e.1)).1
      rw [embed_cell, embed_cell])
    (fun b d _ => (embedded_row D Q j hj hA hp sem low hmatch b.1 d).symm) p

omit hmatch in
theorem cast_respects {B C : Finset ι × ℕ} (h : B = C)
    {p : D.below B → ExtOrd} (hr : RespectsSemanticsBelow sem B p) :
    RespectsSemanticsBelow sem C (fun d => p ⟨d.1, h.symm ▸ d.2⟩) := by
  subst C
  exact hr

theorem consistent (hs : sem.IsConsistent) (hl : low.IsConsistent) :
    (rows D Q j hj hA hp sem low).IsConsistent := by
  intro c
  obtain ⟨x, rfl⟩ := (enumeration D Q j hj hA).surjective c
  cases x with
  | inl a =>
    apply (old_respects_iff D Q j hj hA hp sem low a _).mpr
    change RespectsSemanticsBelow sem (D.cell a) (fun d =>
      (rows D Q j hj hA hp sem low).E (toCell D Q j hj hA (.inl a))
        (ownerEquiv D Q j hj hA hp a d))
    simpa only [old_row] using hs a
  | inr q =>
    have hc := cast_respects (small D Q j hj hA) low
      (cell_toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inr q))
      (hl (toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inr q)))
    have ht := (lower_respects_iff D Q j hj hA hp sem low hmatch (A, j) le_rfl _).mp
      hc
    have hu := cast_respects (enlarged D Q j hj hA) (rows D Q j hj hA hp sem low)
      (cell_toCell D Q j hj hA (.inr q)).symm ht
    convert hu using 1 <;> try rfl
    apply heq_of_eq
    funext d
    exact rows_toCell D Q j hj hA hp sem low (.inr q) d

omit hmatch in
theorem respects_of_lower {p : Cell D → ExtOrd}
    (hr : ∀ c, RespectsSemanticsBelow sem (D.cell c) (fun d => p d.1)) :
    RespectsSemantics sem p where
  orderly c := (hr c).orderly ⟨c, GradedLe.refl _⟩
  locality c := (hr c).locality ⟨c, GradedLe.refl _⟩
  availability c t hs hg := by
    obtain ⟨w, hw, hb⟩ := (hr t).availability ⟨c, hs, hg.le⟩
      ⟨t, GradedLe.refl _⟩ hs hg
    exact ⟨w.1, hw, hb⟩

omit hmatch in
def glue (p : Cell D → ExtOrd) (r : Cell (small D Q j hj hA) → ExtOrd)
    (d : Cell (enlarged D Q j hj hA)) : ExtOrd :=
  match toOcc D Q j hj hA d with
  | .inl c => p c
  | .inr q => r (toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inr q))

omit hmatch in
theorem glue_old (p : Cell D → ExtOrd) (r : Cell (small D Q j hj hA) → ExtOrd)
    (c : Cell D) : glue D Q j hj hA p r (toCell D Q j hj hA (.inl c)) = p c := by
  simp only [glue, toOcc_toCell]

omit hmatch in
theorem glue_embed (p : Cell D → ExtOrd) (r : Cell (small D Q j hj hA) → ExtOrd)
    (hr : ∀ c, r (toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inl c)) =
      p (GradeCutBoundary.toCell D j c)) (c : Cell (small D Q j hj hA)) :
    glue D Q j hj hA p r (embed D Q j hj hA c) = r c := by
  obtain ⟨x, rfl⟩ := (enumeration (GradeCutBoundary.scheme D j) Q j hj hA).surjective c
  change glue D Q j hj hA p r (embed D Q j hj hA
    (toCell (GradeCutBoundary.scheme D j) Q j hj hA x)) = _
  rw [embed_toCell]
  cases x with
  | inl c => exact (glue_old D Q j hj hA p r _).trans (hr c).symm
  | inr q =>
    change glue D Q j hj hA p r (toCell D Q j hj hA (.inr q)) = _
    simp only [glue, toOcc_toCell]
    rfl

theorem glue_respects {p : Cell D → ExtOrd} {r : Cell (small D Q j hj hA) → ExtOrd}
    (hpr : RespectsSemantics sem p) (hr : RespectsSemantics low r)
    (hag : ∀ c, r (toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inl c)) =
      p (GradeCutBoundary.toCell D j c)) :
    RespectsSemantics (rows D Q j hj hA hp sem low) (glue D Q j hj hA p r) := by
  apply respects_of_lower
  intro c
  obtain ⟨x, rfl⟩ := (enumeration D Q j hj hA).surjective c
  cases x with
  | inl a =>
    apply (old_respects_iff D Q j hj hA hp sem low a _).mpr
    change RespectsSemanticsBelow sem (D.cell a)
      (fun d => glue D Q j hj hA p r (toCell D Q j hj hA (.inl d.1)))
    simpa only [glue_old] using hpr.toBelow (D.cell a)
  | inr q =>
    let BJ := (enlarged D Q j hj hA).cell (toCell D Q j hj hA (.inr q))
    have hBJ : BJ.2 ≤ j := by dsimp only [BJ]; rw [cell_toCell]; exact le_rfl
    have ht := (lower_respects_iff D Q j hj hA hp sem low hmatch BJ hBJ _).mp (hr.toBelow BJ)
    change RespectsSemanticsBelow (rows D Q j hj hA hp sem low) BJ _
    have heq : (fun d : (enlarged D Q j hj hA).below BJ => glue D Q j hj hA p r d.1) =
        (fun d : (small D Q j hj hA).below BJ => r d.1) ∘
          (belowEquiv D Q j hj hA BJ hBJ).symm := by
      funext d
      have he := congrArg (fun z : (enlarged D Q j hj hA).below BJ => z.1)
        ((belowEquiv D Q j hj hA BJ hBJ).apply_symm_apply d)
      exact (congrArg (glue D Q j hj hA p r) he).symm.trans
        (glue_embed D Q j hj hA p r hag _)
    exact heq.symm ▸ ht

end
end VaughtConjecture.Knight.GradeCutLayerRows

end

end _Consolidated_032

-- Source: VaughtConjecture.Knight.GradeCutLifting
section _Consolidated_033

/-! # Exact lifting transport across an actual grade cut

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GradeCutLifting
open Transform Value ExtOrd CoatomBoundaryExtension GradeCutBoundary
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (k : ℕ)

theorem lift_iff {I J : Finset ι × ℕ} (h : GradedLe I J) (hJ : J.2 ≤ k) :
    CappedLift (rows D k sem) h ↔ CappedLift sem h := by
  let eI := belowEquiv D k I (h.2.trans hJ)
  let eJ := belowEquiv D k J hJ
  have hm (d : (scheme D k).below I) :
      eJ (CellScheme.below.mono h d) = CellScheme.below.mono h (eI d) := rfl
  have hi (d : D.below I) :
      eJ.symm (CellScheme.below.mono h d) = CellScheme.below.mono h (eI.symm d) := by
    apply eJ.injective
    rw [Equiv.apply_symm_apply, hm, Equiv.apply_symm_apply]
  constructor
  · intro hl p q γ hp hq hγ hag
    obtain ⟨r, hr, hc, hread⟩ := hl (p ∘ eI) (q ∘ eJ) γ
      (pullback_respects D k sem (h.2.trans hJ) hp)
      (pullback_respects D k sem hJ hq) hγ (fun d => hag (eI d))
    refine ⟨r ∘ eJ.symm, (respects_iff D k sem J hJ r).mp hr, ?_, ?_⟩
    · intro d
      simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hc (eJ.symm d)
    · intro d
      rw [Function.comp_apply, hi, hread]
      exact congrArg p (eI.apply_symm_apply d)
  · intro hl p q γ hp hq hγ hag
    obtain ⟨r, hr, hc, hread⟩ := hl (p ∘ eI.symm) (q ∘ eJ.symm) γ
      ((respects_iff D k sem I (h.2.trans hJ) p).mp hp)
      ((respects_iff D k sem J hJ q).mp hq) hγ (fun d => by
        simpa only [Function.comp_apply, hi] using hag (eI.symm d))
    refine ⟨r ∘ eJ, pullback_respects D k sem hJ hr, ?_, ?_⟩
    · intro d
      simpa only [Function.comp_apply, Equiv.symm_apply_apply] using hc (eJ d)
    · intro d
      rw [Function.comp_apply, hm, hread]
      exact congrArg p (eI.symm_apply_apply d)

end VaughtConjecture.Knight.GradeCutLifting

end

end _Consolidated_033

-- Source: VaughtConjecture.Knight.GradeCutPairCarrier
section _Consolidated_034

/-! # Retaining higher proper owners around two constructed lower layers

The same two controller inventories are installed over the cut boundary and
over the entire boundary. Their lower domains through the cut are identical.
No higher proper owner, lower controller, or occurrence is discarded.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GradeCutPairCarrier
open Transform Value ExtOrd SourceLayerCarrier
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
variable (D : CellScheme A) (Q R : Type*) [Fintype Q] [Fintype R]
variable (j k : ℕ) (hj : 0 < j) (hjA : j ≤ A.card) (hk : 0 < k) (hkA : k ≤ A.card)

abbrev lower := SourceLayerCarrier.scheme D Q j hj hjA
abbrev enlarged := SourceLayerCarrier.scheme (lower D Q j hj hjA) R k hk hkA
abbrev small := enlarged (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA

def occEquiv : ((Cell D ⊕ Q) ⊕ R) ≃ Cell (enlarged D Q R j k hj hjA hk hkA) :=
  (Equiv.sumCongr (enumeration D Q j hj hjA) (Equiv.refl R)).trans
    (enumeration (lower D Q j hj hjA) R k hk hkA)

def cell (x : (Cell D ⊕ Q) ⊕ R) := occEquiv D Q R j k hj hjA hk hkA x

def idx : (Cell D ⊕ Q) ⊕ R → Finset ι × ℕ
  | .inl (.inl d) => D.cell d
  | .inl (.inr _) => (A, j)
  | .inr _ => (A, k)

theorem cell_idx (x : (Cell D ⊕ Q) ⊕ R) :
    (enlarged D Q R j k hj hjA hk hkA).cell (cell D Q R j k hj hjA hk hkA x) =
      idx D Q R j k x := by
  rcases x with (d | q) | r
  · change (enlarged D Q R j k hj hjA hk hkA).cell
      (toCell _ R k hk hkA (.inl (toCell D Q j hj hjA (.inl d)))) = D.cell d
    simp only [cell_toCell, index]
  · change (enlarged D Q R j k hj hjA hk hkA).cell
      (toCell _ R k hk hkA (.inl (toCell D Q j hj hjA (.inr q)))) = (A, j)
    simp only [cell_toCell, index]
  · exact cell_toCell _ R k hk hkA (.inr r)

abbrev old (d : Cell D) := cell D Q R j k hj hjA hk hkA (.inl (.inl d))

theorem old_order : StrictMono (old D Q R j k hj hjA hk hkA) :=
  (SourceLayerCarrier.old_order (lower D Q j hj hjA) R k hk hkA).comp
    (SourceLayerCarrier.old_order D Q j hj hjA)

def embed (d : Cell (small D Q R j k hj hjA hk hkA)) :=
  cell D Q R j k hj hjA hk hkA
    (Sum.map (Sum.map (GradeCutBoundary.toCell D k) id) id
      ((occEquiv (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA).symm d))

theorem embed_cell (x : (Cell (GradeCutBoundary.scheme D k) ⊕ Q) ⊕ R) :
    embed D Q R j k hj hjA hk hkA
      (cell (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA x) =
    cell D Q R j k hj hjA hk hkA (Sum.map (Sum.map (GradeCutBoundary.toCell D k) id) id x) := by
  simp only [embed, cell, Equiv.symm_apply_apply]

theorem embed_index (d : Cell (small D Q R j k hj hjA hk hkA)) :
    (enlarged D Q R j k hj hjA hk hkA).cell (embed D Q R j k hj hjA hk hkA d) =
      (small D Q R j k hj hjA hk hkA).cell d := by
  obtain ⟨x, rfl⟩ := (occEquiv (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA).surjective d
  change (enlarged D Q R j k hj hjA hk hkA).cell
    (embed D Q R j k hj hjA hk hkA (cell _ _ _ _ _ _ _ _ _ x)) =
      (small D Q R j k hj hjA hk hkA).cell (cell _ _ _ _ _ _ _ _ _ x)
  rw [embed_cell, cell_idx, cell_idx]
  rcases x with (d | q) | r <;> rfl

theorem embed_injective : Function.Injective (embed D Q R j k hj hjA hk hkA) := by
  intro d e h
  apply (occEquiv (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA).symm.injective
  exact (Sum.map_injective.mpr ⟨Sum.map_injective.mpr
    ⟨(GradeCutBoundary.toCell D k).injective, Function.injective_id⟩,
      Function.injective_id⟩) ((occEquiv D Q R j k hj hjA hk hkA).injective h)

theorem exhaustive (d : Cell (enlarged D Q R j k hj hjA hk hkA))
    (hd : (enlarged D Q R j k hj hjA hk hkA).grade d ≤ k) :
    ∃ c, embed D Q R j k hj hjA hk hkA c = d := by
  obtain ⟨x, rfl⟩ := (occEquiv D Q R j k hj hjA hk hkA).surjective d
  change (enlarged D Q R j k hj hjA hk hkA).grade (cell _ _ _ _ _ _ _ _ _ x) ≤ k at hd
  rw [CellScheme.grade, cell_idx] at hd
  rcases x with (d | q) | r
  · obtain ⟨c, hc⟩ := GradeCutBoundary.exhaustive D k hd
    refine ⟨cell (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA (.inl (.inl c)), ?_⟩
    rw [embed_cell]
    change cell _ _ _ _ _ _ _ _ _ (.inl (.inl (GradeCutBoundary.toCell D k c))) = _
    rw [hc]; rfl
  · exact ⟨cell (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA (.inl (.inr q)),
      embed_cell D Q R j k hj hjA hk hkA _⟩
  · exact ⟨cell (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA (.inr r),
      embed_cell D Q R j k hj hjA hk hkA _⟩

def belowEquiv (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ k) :
    (small D Q R j k hj hjA hk hkA).below BJ ≃
      (enlarged D Q R j k hj hjA hk hkA).below BJ :=
  Equiv.ofBijective (fun d => ⟨embed D Q R j k hj hjA hk hkA d.1, by
    simpa only [embed_index] using d.2⟩) ⟨by
      intro d e h
      exact Subtype.ext (embed_injective D Q R j k hj hjA hk hkA (congrArg Subtype.val h)), by
      intro d
      obtain ⟨c, hc⟩ := exhaustive D Q R j k hj hjA hk hkA d.1 (d.2.2.trans hBJ)
      refine ⟨⟨c, ?_⟩, Subtype.ext hc⟩
      simpa only [← embed_index D Q R j k hj hjA hk hkA c, hc] using d.2⟩

def properEquiv (BJ : Finset ι × ℕ) (hB : ¬ A ⊆ BJ.1) :
    D.below BJ ≃ (enlarged D Q R j k hj hjA hk hkA).below BJ :=
  (GradeCutLayerCarrier.properEquiv D Q j hj hjA BJ hB).trans
    (GradeCutLayerCarrier.properEquiv (lower D Q j hj hjA) R k hk hkA BJ hB)

theorem properEquiv_val (BJ : Finset ι × ℕ) (hB : ¬ A ⊆ BJ.1) (d : D.below BJ) :
    (properEquiv D Q R j k hj hjA hk hkA BJ hB d).1 = old D Q R j k hj hjA hk hkA d.1 := rfl

theorem small_grade (hjk : j ≤ k) (d : Cell (small D Q R j k hj hjA hk hkA)) :
    (small D Q R j k hj hjA hk hkA).grade d ≤ k := by
  obtain ⟨x, rfl⟩ := (occEquiv (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA).surjective d
  change (small D Q R j k hj hjA hk hkA).grade (cell _ _ _ _ _ _ _ _ _ x) ≤ k
  rw [CellScheme.grade, cell_idx]
  rcases x with (d | q) | r
  · exact GradeCutBoundary.grade_bound D k d
  · exact hjk
  · exact le_rfl

end
end VaughtConjecture.Knight.GradeCutPairCarrier

end

end _Consolidated_034
