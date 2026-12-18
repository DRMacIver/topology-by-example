/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer035
public import VaughtConjecture.Layer042
public import VaughtConjecture.Layer082

/-!
# `VaughtConjecture.Layer085`

DAG-level consolidated bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.FiniteProfileControllers
section _Consolidated_001

/-! # Joint controllers for different finite source profiles

Profiles may order the old occurrences differently. Their cross-reading is
the largest natural cut through which they agree literally. Its ultrametric
identity supplies all new/new localities, with separated grade-one source
codes and explicit witnesses. No common old order or transformation
composition is used. Scope geometry and extension supply are separate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.FiniteProfileControllers

open Transform Value ExtOrd SlotControllerFamily

variable {X Q : Type*}

def Agree (a b : X → ℕ) (k : ℕ) : Prop := ∀ d, min (a d) k = min (b d) k

theorem Agree.mono {a b : X → ℕ} {k l : ℕ} (h : Agree a b k) (hl : l ≤ k) : Agree a b l := by
  intro d
  have hh := congrArg (fun z => min z l) (h d)
  simpa only [min_assoc, min_eq_right hl] using hh

open Classical in
noncomputable def cut (H : ℕ) (a b : X → ℕ) : ℕ :=
  ((Finset.range (H + 1)).filter (Agree a b)).sup id

theorem cut_le (H : ℕ) (a b : X → ℕ) : cut H a b ≤ H := by
  classical
  apply Finset.sup_le
  intro k hk
  have hh := Finset.mem_range.mp (Finset.mem_filter.mp hk).1
  exact Nat.le_of_lt_succ hh

theorem le_cut {H k : ℕ} {a b : X → ℕ} (hk : k ≤ H) (h : Agree a b k) : k ≤ cut H a b := by
  classical
  exact Finset.le_sup (f := id)
    (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le hk), h⟩)

theorem agree_cut (H : ℕ) (a b : X → ℕ) : Agree a b (cut H a b) := by
  classical
  have hn : ((Finset.range (H + 1)).filter (Agree a b)).Nonempty :=
    ⟨0, by simp [Agree]⟩
  obtain ⟨k, hk, he⟩ := Finset.sup_mem_of_nonempty (f := id) hn
  have ha := (Finset.mem_filter.mp hk).2
  change k = cut H a b at he
  exact he ▸ ha

theorem cut_symm (H : ℕ) (a b : X → ℕ) : cut H a b = cut H b a := by
  apply le_antisymm
  · exact le_cut (cut_le H a b) (fun d => (agree_cut H a b d).symm)
  · exact le_cut (cut_le H b a) (fun d => (agree_cut H b a d).symm)

theorem cut_refl (H : ℕ) (a : X → ℕ) : cut H a a = H :=
  le_antisymm (cut_le H a a) (le_cut le_rfl (fun _ => rfl))

theorem cut_triangle (H : ℕ) (a b c : X → ℕ) :
    min (cut H a b) (cut H b c) ≤ cut H a c := by
  apply le_cut ((min_le_left _ _).trans (cut_le H a b))
  intro d
  exact ((agree_cut H a b).mono (min_le_left _ _) d).trans
    ((agree_cut H b c).mono (min_le_right _ _) d)

/-- The exact clipped cross-reading identity, not only a triangle inequality. -/
theorem cross_agreement (H : ℕ) (a b c : X → ℕ) :
    min (cut H a c) (cut H a b) = min (cut H b c) (cut H a b) := by
  have h1 := cut_triangle H a b c
  have h2 := cut_triangle H b a c
  rw [cut_symm H b a] at h2
  omega

noncomputable def index (H : ℕ) (profile : Q → X → ℕ) (q : Q) : X ⊕ Q → ℕ
  | .inl d => profile q d
  | .inr p => cut H (profile q) (profile p)

theorem diagonal (H : ℕ) (profile : Q → X → ℕ) (q : Q) :
    index H profile q (.inr q) = H := cut_refl H _

theorem index_bound {H : ℕ} {profile : Q → X → ℕ}
    (hb : ∀ q d, profile q d ≤ H) (q : Q) (d : X ⊕ Q) : index H profile q d ≤ H := by
  cases d with
  | inl d => exact hb q d
  | inr p => exact cut_le H _ _

/-- Every occurrence agrees below the actual cross-reading, including all
controller occurrences. This is independent of any shared old source order. -/
theorem index_agreement (H : ℕ) (profile : Q → X → ℕ) (p q : Q) (d : X ⊕ Q) :
    min (index H profile q d) (cut H (profile q) (profile p)) =
      min (index H profile p d) (cut H (profile q) (profile p)) := by
  cases d with
  | inl d => exact agree_cut H (profile q) (profile p) d
  | inr r => exact cross_agreement H (profile q) (profile p) (profile r)

noncomputable def row (H : ℕ) (profile : Q → X → ℕ) (q : Q) (d : X ⊕ Q) : ExtOrd :=
  value (index H profile q d)

def Joint (H : ℕ) (profile : Q → X → ℕ) (p : X ⊕ Q → ExtOrd) : Prop :=
  (∀ d, SelfVis 1 (p d)) ∧
  (∀ q, TransformsTo (fun _ : X ⊕ Q => 1) (row H profile q)
    (fun d => min (p d) (p (.inr q)))) ∧
  ∀ d, ∃ q, p d ≤ p (.inr q)

variable [Finite X] [Finite Q]

/-- Each monotone visible target of any one profile has every controller
locality at its actual cap, with one direct interpolation per controller. -/
theorem label_joint {H : ℕ} {profile : Q → X → ℕ}
    (hb : ∀ q d, profile q d ≤ H) (q : Q) (f : ℕ → ExtOrd)
    (hm : Monotone f) (h0 : f 0 = ⊥) (hv : ∀ k, SelfVis 1 (f k)) :
    Joint H profile (fun d => f (index H profile q d)) := by
  refine ⟨fun d => hv _, ?_, ?_⟩
  · intro p
    apply transforms_of_table
    · intro d
      exact selfVis_min (hv _) (hv _)
    · intro d hd
      have hh := index_agreement H profile p q d
      rw [hd, Nat.zero_min] at hh
      rw [← hm.map_min]
      exact hh ▸ h0
    · intro d e hde
      rw [← hm.map_min, ← hm.map_min]
      apply hm
      change min (index H profile q d) (cut H (profile q) (profile p)) ≤
        min (index H profile q e) (cut H (profile q) (profile p))
      rw [index_agreement H profile p q d, index_agreement H profile p q e]
      exact min_le_min_right _ hde
  · intro d
    refine ⟨q, ?_⟩
    change f (index H profile q d) ≤ f (index H profile q (.inr q))
    rw [diagonal]
    exact hm (index_bound hb q d)

/-- The whole new-controller family is jointly consistent, even when its
old profiles have different ties, bottom patterns, or orders. -/
theorem rows_joint {H : ℕ} {profile : Q → X → ℕ}
    (hb : ∀ q d, profile q d ≤ H) (q : Q) : Joint H profile (row H profile q) :=
  label_joint hb q value value_mono rfl value_visible

omit [Finite X] [Finite Q] in
theorem rows_coded (H : ℕ) (profile : Q → X → ℕ) (q : Q) (d : X ⊕ Q) :
    IsCodedLabel 1 (row H profile q d) := value_coded _

/-- An actual faithful target of a profile extends to a whole joint section.
The old occurrences are retained literally; there is no new witness search. -/
theorem section_of_transform {H : ℕ} {profile : Q → X → ℕ}
    (hb : ∀ q d, profile q d ≤ H) (q : Q) {p : X → ExtOrd}
    (hp : TransformsTo (fun _ : X => 1) (fun d => value (profile q d)) p) :
    ∃ r : X ⊕ Q → ExtOrd, Joint H profile r ∧ ∀ d, r (.inl d) = p d := by
  obtain ⟨f, hm, h0, hv, he⟩ := table_of_transform hp
  exact ⟨fun d => f (index H profile q d), label_joint hb q f hm h0 hv, he⟩

omit [Finite X] in
/-- An arbitrary lawful ambient is a monotone target of one actual controller.
This is derived from finite availability, not imposed on the ambient. -/
theorem Joint.exists_shape [Nonempty Q] {H : ℕ} {profile : Q → X → ℕ}
    {p : X ⊕ Q → ExtOrd} (hp : Joint H profile p) :
    ∃ q f, Monotone f ∧ f 0 = ⊥ ∧ (∀ i, SelfVis 1 (f i)) ∧
      ∀ d, p d = f (index H profile q d) := by
  obtain ⟨q, hq⟩ := Finite.exists_max (fun q : Q => p (.inr q))
  have hd : ∀ d, p d ≤ p (.inr q) := by
    intro d
    obtain ⟨r, hr⟩ := hp.2.2 d
    exact hr.trans (hq r)
  have ht := hp.2.1 q
  have he : (fun d => min (p d) (p (.inr q))) = p :=
    funext (fun d => min_eq_left (hd d))
  rw [he] at ht
  obtain ⟨f, hm, h0, hv, hf⟩ := table_of_transform ht
  exact ⟨q, f, hm, h0, hv, fun d => (hf d).symm⟩

/-- Exact normal form for the whole row layer. The converse retains every
controller, so it is stronger than merely covering the old occurrences. -/
theorem joint_iff_shape [Nonempty Q] {H : ℕ} {profile : Q → X → ℕ}
    (hb : ∀ q d, profile q d ≤ H) (p : X ⊕ Q → ExtOrd) :
    Joint H profile p ↔
      ∃ q f, Monotone f ∧ f 0 = ⊥ ∧ (∀ i, SelfVis 1 (f i)) ∧
        ∀ d, p d = f (index H profile q d) := by
  refine ⟨Joint.exists_shape, ?_⟩
  rintro ⟨q, f, hm, h0, hv, he⟩
  have hh : p = fun d => f (index H profile q d) := funext he
  rw [hh]
  exact label_joint hb q f hm h0 hv

omit [Finite X] [Finite Q] in
/-- A sufficient source-cut replacement test, preserving the ambient cap at
every occurrence, including every auxiliary controller. Neither the cut nor
the replacement profile is assumed to exist in a lifting problem. -/
theorem cap_agreement_of_cut {H a : ℕ} {profile : Q → X → ℕ} (p q : Q)
    (ha : a ≤ cut H (profile p) (profile q)) (f g : ℕ → ExtOrd)
    (hf : Monotone f) (hg : Monotone g) {γ : ExtOrd}
    (hγ : γ ≤ f a) (hfg : ∀ k, k ≤ a → f k = g k) (d : X ⊕ Q) :
    min (f (index H profile p d)) γ = min (g (index H profile q d)) γ := by
  have hs := index_agreement H profile q p d
  have he := congrArg (fun z => min z a) hs
  simp only [min_assoc, min_eq_right ha] at he
  by_cases hp : index H profile p d < a
  · have hq : index H profile q d = index H profile p d := by omega
    rw [hq, hfg _ hp.le]
  · have hpa : a ≤ index H profile p d := Nat.le_of_not_gt hp
    have hqa : a ≤ index H profile q d := by omega
    rw [min_eq_right (hγ.trans (hf hpa)),
      min_eq_right ((hγ.trans_eq (hfg a le_rfl)).trans (hg hqa))]

omit [Finite X] [Finite Q] in
/-- The maps may differ at the cut itself: both cut images need only reach
the external cap. This permits a prescribed value equal to the cap even when
the old map sends the cut strictly above it. -/
theorem cap_agreement_of_open_cut {H a : ℕ} {profile : Q → X → ℕ} (p q : Q)
    (ha : a ≤ cut H (profile p) (profile q)) (f g : ℕ → ExtOrd)
    (hf : Monotone f) (hg : Monotone g) {γ : ExtOrd}
    (hγf : γ ≤ f a) (hγg : γ ≤ g a) (hfg : ∀ k, k < a → f k = g k)
    (d : X ⊕ Q) :
    min (f (index H profile p d)) γ = min (g (index H profile q d)) γ := by
  have hs := index_agreement H profile q p d
  have he := congrArg (fun z => min z a) hs
  simp only [min_assoc, min_eq_right ha] at he
  by_cases hp : index H profile p d < a
  · have hq : index H profile q d = index H profile p d := by omega
    rw [hq, hfg _ hp]
  · have hpa : a ≤ index H profile p d := Nat.le_of_not_gt hp
    have hqa : a ≤ index H profile q d := by omega
    rw [min_eq_right (hγf.trans (hf hpa)), min_eq_right (hγg.trans (hg hqa))]

/-- Once the source-cut replacement data are supplied, the entire new
labelling is constructed, including all faithful localities and controller
caps. No new-controller respect premise is required. -/
theorem replace_at_cut {H a : ℕ} {profile : Q → X → ℕ}
    (hb : ∀ q d, profile q d ≤ H) (p q : Q)
    (ha : a ≤ cut H (profile p) (profile q)) (f g : ℕ → ExtOrd)
    (hf : Monotone f) (hg : Monotone g) (h0 : g 0 = ⊥)
    (hv : ∀ k, SelfVis 1 (g k)) {γ : ExtOrd}
    (hγf : γ ≤ f a) (hγg : γ ≤ g a) (hfg : ∀ k, k < a → f k = g k) :
    Joint H profile (fun d => g (index H profile q d)) ∧
      ∀ d, min (g (index H profile q d)) γ = min (f (index H profile p d)) γ :=
  ⟨label_joint hb q g hg h0 hv,
    fun d => (cap_agreement_of_open_cut p q ha f g hf hg hγf hγg hfg d).symm⟩

end VaughtConjecture.Knight.FiniteProfileControllers

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.LongGuardRows
section _Consolidated_002

/-! # Explicit grade-one long guards

At cut `i`, retain the separated short sources through rank `i` and collapse
all higher ranks to the long endpoint `ω * i + 2`. A monotone visible table
is a faithful target precisely when its two readings at this mixed source
block have the same bottom flag (provided both endpoints actually occur).

The sufficiency proof constructs a faithful witness at every threshold, not
just a bounded numerical map. This is the local guard used by the proposed
support compiler in `simplification-notes6/zero_implications.md`, Section 2.
It does not by itself install a support plan or prove lifting.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.LongGuardRows

open Transform Value ExtOrd SharpWitnessComposition FullRowLifting

/-- A finite visible table with the exact source-block zero condition has a
faithful witness. Repeated source occurrences remain literal. -/
theorem transforms_of_visible_table {Y : Type*} [Finite Y] {E t : Y → ExtOrd}
    (hE : ∀ d, SelfVis 1 (E d)) (ht : ∀ d, SelfVis 1 (t d))
    (hord : ∀ d e, E d ≤ E e → t d ≤ t e)
    (hbot : ∀ d, E d = ⊥ → t d = ⊥)
    (hblock : ∀ d e, blockFloor (E d) = blockFloor (E e) → t d = ⊥ → t e = ⊥) :
    TransformsTo (fun _ : Y => 1) E t := by
  classical
  let _ := Fintype.ofFinite Y
  let s := Finset.univ.image E
  have hf := orderInterpolate_bounded hE ht
  have hb : BlockBottom s (orderInterpolate E t) := by
    intro x hx y hy hxy hz
    obtain ⟨d, _, rfl⟩ := Finset.mem_image.mp hx
    obtain ⟨e, _, rfl⟩ := Finset.mem_image.mp hy
    rw [orderInterpolate_read hord hbot] at hz ⊢
    exact hblock d e hxy hz
  obtain ⟨τ, hτ, hread⟩ := (hf.interpolate_iff_source_blocks s).mpr hb
  apply hτ.transformsTo
  intro d
  rw [gTop_of_le le_rfl, min_top_right,
    hread _ (Finset.mem_image.mpr ⟨d, Finset.mem_univ _, rfl⟩),
    orderInterpolate_read hord hbot]

/-- Actual faithful locality, even with a nontrivial suppressor, prohibits
different bottom flags in one source block at a common grade. -/
theorem bottom_of_same_block {Y : Type*} {E t : Y → ExtOrd}
    (h : TransformsTo (fun _ : Y => 1) E t) {d e : Y}
    (hb : blockFloor (E d) = blockFloor (E e)) (hd : t d = ⊥) : t e = ⊥ := by
  obtain ⟨g, σ, hg, hgv, h0, hm, h5, hr⟩ := h
  have hz : min (σ (E d)) (g 1) = ⊥ := (hr d).symm.trans hd
  rcases min_eq_bot.mp hz with hz | hz
  · have he := witness_bot_of_same_block
      (show Witness g σ from ⟨hg, hgv, h0, hm, h5⟩) hb hz
    rw [hr e, he, min_bot_left]
  · rw [hr e, hz, min_bot_right]

noncomputable def endpoint (i : ℕ) : ExtOrd :=
  ofOrd (Ordinal.omega0 * i + (2 : ℕ))

noncomputable def source (i k : ℕ) : ExtOrd :=
  if k ≤ i then SlotControllerFamily.value k else endpoint i

theorem endpoint_visible (i : ℕ) : SelfVis 1 (endpoint i) := by
  rw [endpoint, selfVis_ofOrd_iff, finitePart_code]
  omega

theorem source_visible (i k : ℕ) : SelfVis 1 (source i k) := by
  unfold source
  split_ifs
  · exact SlotControllerFamily.value_visible k
  · exact endpoint_visible i

theorem source_coded (i k : ℕ) : IsCodedLabel 1 (source i k) := by
  unfold source
  split_ifs
  · exact SlotControllerFamily.value_coded k
  · exact Or.inr ⟨i, 2, le_rfl, rfl⟩

@[simp] theorem source_zero (i : ℕ) : source i 0 = ⊥ := by
  simp only [source, zero_le, ↓reduceIte, SlotControllerFamily.value]

theorem source_bot_iff (i k : ℕ) : source i k = ⊥ ↔ k = 0 := by
  by_cases hk : k ≤ i
  · simp only [source, hk, ↓reduceIte, SlotControllerFamily.value, SeparatedGradeOne.band,
      Nat.cast_one, ite_eq_left_iff, ofOrd_ne_bot, imp_false, Decidable.not_not]
  · simp only [source, hk, ↓reduceIte, endpoint, Nat.cast_ofNat, ofOrd_ne_bot, show k ≠ 0 by omega]

theorem value_lt_endpoint {i k : ℕ} (hk : k ≤ i) :
    SlotControllerFamily.value k < endpoint i := by
  by_cases h0 : k = 0
  · simp only [SlotControllerFamily.value, h0, ↓reduceIte, endpoint, Nat.cast_ofNat, bot_lt_ofOrd]
  · rw [SlotControllerFamily.value, ite_eq_right h0, SeparatedGradeOne.band, endpoint,
      ofOrd_lt_ofOrd]
    rcases lt_or_eq_of_le hk with hk | rfl
    · exact code_lt_code_of_lt (Nat.cast_lt.mpr hk) 1 2
    · exact add_lt_add_right (Nat.cast_lt.mpr (by omega : (1 : ℕ) < 2)) _

theorem source_le_iff (i k l : ℕ) :
    source i k ≤ source i l ↔ min k (i + 1) ≤ min l (i + 1) := by
  by_cases hk : k ≤ i <;> by_cases hl : l ≤ i
  · simp only [source, ite_eq_left hk, ite_eq_left hl,
      SlotControllerFamily.value_le_iff, min_eq_left (by omega : k ≤ i + 1),
      min_eq_left (by omega : l ≤ i + 1)]
  · have hv := (value_lt_endpoint hk).le
    simp only [source, ite_eq_left hk, ite_eq_right hl]
    constructor
    · intro _; omega
    · intro _; exact hv
  · have hv := not_le_of_gt (value_lt_endpoint hl)
    simp only [source, ite_eq_right hk, ite_eq_left hl]
    constructor
    · intro h; exact (hv h).elim
    · intro h; omega
  · simp only [source, ite_eq_right hk, ite_eq_right hl, le_refl,
      min_eq_right (by omega : i + 1 ≤ k), min_eq_right (by omega : i + 1 ≤ l)]

/-- Only the last short source shares a block with the long endpoint. -/
theorem value_floor_endpoint {i k : ℕ} (hk : k ≠ 0)
    (h : blockFloor (SlotControllerFamily.value k) = blockFloor (endpoint i)) : k = i := by
  rw [SlotControllerFamily.value, ite_eq_right hk, SeparatedGradeOne.band_floor,
    endpoint, blockFloor_ofOrd, limitPart_code, ofOrd_inj] at h
  exact Nat.cast_injective ((Ordinal.isNormal_mul_right Ordinal.omega0_pos).strictMono.injective h)

/-- The guard receives every visible monotone table with its sole residual
zero implication. No bottom-reflection is required at other blocks. -/
theorem transforms {Y : Type*} [Finite Y] (a : Y → ℕ) (i : ℕ)
    (f : ℕ → ExtOrd) (hm : Monotone f) (h0 : f 0 = ⊥)
    (hv : ∀ k, SelfVis 1 (f k)) (hz : f i = ⊥ → f (i + 1) = ⊥) :
    TransformsTo (fun _ : Y => 1) (fun d => source i (a d))
      (fun d => f (min (a d) (i + 1))) := by
  apply transforms_of_visible_table (fun _ => source_visible _ _) (fun _ => hv _)
  · intro d e hde
    exact hm ((source_le_iff _ _ _).mp hde)
  · intro d hd
    rw [(source_bot_iff _ _).mp hd, Nat.zero_min, h0]
  · intro d e hb hd
    by_cases hdz : a d = 0
    · have he : source i (a e) = ⊥ := by
        rw [hdz, source_zero, blockFloor_bot] at hb
        by_contra he
        unfold source at hb
        split_ifs at hb with hae
        · have hn : a e ≠ 0 := fun h => he ((source_bot_iff _ _).mpr h)
          simp only [SlotControllerFamily.value, ite_eq_right hn,
            SeparatedGradeOne.band_floor] at hb
          exact ofOrd_ne_bot _ hb.symm
        · simp only [endpoint, blockFloor_ofOrd] at hb
          exact ofOrd_ne_bot _ hb.symm
      rw [(source_bot_iff _ _).mp he, Nat.zero_min, h0]
    by_cases hez : a e = 0
    · rw [hez, Nat.zero_min, h0]
    by_cases hdi : a d ≤ i <;> by_cases hei : a e ≤ i
    · have heq : a d = a e := by
        simp only [source, ite_eq_left hdi, ite_eq_left hei, SlotControllerFamily.value,
          ite_eq_right hdz, ite_eq_right hez] at hb
        have hh := SeparatedGradeOne.band_separated hb
        exact le_antisymm ((FreshSourceSlots.band_le_iff _ _).mp hh.le)
          ((FreshSourceSlots.band_le_iff _ _).mp hh.ge)
      simpa only [heq] using hd
    · have heq : a d = i := value_floor_endpoint hdz (by
        simpa only [source, ite_eq_left hdi, ite_eq_right hei] using hb)
      rw [heq, min_eq_left (Nat.le_succ i)] at hd
      rw [min_eq_right (by omega : i + 1 ≤ a e)]
      exact hz hd
    · rw [min_eq_right (by omega : i + 1 ≤ a d)] at hd
      exact le_bot_iff.mp ((hm (min_le_right _ _)).trans_eq hd)
    · simpa only [min_eq_right (by omega : i + 1 ≤ a d),
        min_eq_right (by omega : i + 1 ≤ a e)] using hd

/-- If both endpoint ranks occur, faithful locality forces the guard's exact
zero implication; a forbidden erasure fails an actual row. -/
theorem residual_of_transform {Y : Type*} {a : Y → ℕ} {i : ℕ} (hi : i ≠ 0)
    {f : ℕ → ExtOrd} {d e : Y} (hd : a d = i) (he : i < a e)
    (h : TransformsTo (fun _ : Y => 1) (fun v => source i (a v))
      (fun v => f (min (a v) (i + 1)))) : f i = ⊥ → f (i + 1) = ⊥ := by
  intro hz
  have hb : blockFloor (source i (a d)) = blockFloor (source i (a e)) := by
    simp only [hd, source, le_refl, ite_eq_left, ite_eq_right (not_le.mpr he),
      SlotControllerFamily.value, ite_eq_right hi, SeparatedGradeOne.band_floor,
      endpoint, blockFloor_ofOrd, limitPart_code]
  have hzero : f (min (a d) (i + 1)) = ⊥ := by
    simpa only [hd, min_eq_left (Nat.le_succ i)] using hz
  have hresult := bottom_of_same_block h hb hzero
  simpa only [min_eq_right (by omega : i + 1 ≤ a e)] using hresult

/-- Exact finite guard test, including the long endpoint and every threshold. -/
theorem transforms_iff {Y : Type*} [Finite Y] (a : Y → ℕ) {i : ℕ} (hi : i ≠ 0)
    (f : ℕ → ExtOrd) (hm : Monotone f) (h0 : f 0 = ⊥)
    (hv : ∀ k, SelfVis 1 (f k)) {d e : Y} (hd : a d = i) (he : i < a e) :
    TransformsTo (fun _ : Y => 1) (fun v => source i (a v))
      (fun v => f (min (a v) (i + 1))) ↔ (f i = ⊥ → f (i + 1) = ⊥) :=
  ⟨residual_of_transform hi hd he, transforms a i f hm h0 hv⟩

/-- An allowed scalar profile cannot cross a forbidden support cut of an
agreeing profile. This constructs the residual implication from support data. -/
theorem residual_of_allowed_profile {X : Type*} {a b : X → ℕ} {i e : ℕ}
    {allowed : Set (Set X)} {f : ℕ → ExtOrd} (hm : Monotone f)
    (hag : ∀ d, min (a d) e = min (b d) e)
    (hbad : {d | i < a d} ∉ allowed) (hgood : {d | f (b d) ≠ ⊥} ∈ allowed) :
    f (min i e) = ⊥ → f (min (i + 1) e) = ⊥ := by
  intro hz
  by_cases he : e ≤ i
  · simpa only [min_eq_right he, min_eq_right (he.trans (Nat.le_succ i))] using hz
  have hi : i + 1 ≤ e := by omega
  rw [min_eq_left (by omega : i ≤ e)] at hz
  rw [min_eq_left hi]
  by_contra hn
  have heq : {d | i < a d} = {d | f (b d) ≠ ⊥} := by
    ext d
    change i < a d ↔ f (b d) ≠ ⊥
    have hd := hag d
    constructor
    · intro ha hf
      have hb : i + 1 ≤ b d := by omega
      exact hn (le_bot_iff.mp ((hm hb).trans_eq hf))
    · intro hf
      by_contra ha
      have hb : b d ≤ i := by omega
      exact hf (le_bot_iff.mp ((hm hb).trans_eq hz))
  exact hbad (heq.symm ▸ hgood)

/-- The whole guard locality of a common-prefix family. The target is capped
at its actual cross-reading `min e (i+1)`; support admissibility supplies the
otherwise missing long-source implication. -/
theorem transforms_from_allowed_profile {X Y : Type*} [Finite Y]
    (r : Y → ℕ) {a b : X → ℕ} (i e : ℕ) {allowed : Set (Set X)}
    (f : ℕ → ExtOrd) (hm : Monotone f) (h0 : f 0 = ⊥)
    (hv : ∀ k, SelfVis 1 (f k)) (hag : ∀ d, min (a d) e = min (b d) e)
    (hbad : {d | i < a d} ∉ allowed) (hgood : {d | f (b d) ≠ ⊥} ∈ allowed) :
    TransformsTo (fun _ : Y => 1) (fun v => source i (r v))
      (fun v => f (min (r v) (min e (i + 1)))) := by
  have h := transforms r i (fun k => f (min k e))
    (fun _ _ h => hm (min_le_min_right _ h)) (by simpa using h0) (fun _ => hv _)
    (residual_of_allowed_profile hm hag hbad hgood)
  simpa only [min_assoc, min_comm (i + 1) e] using h

namespace Regression

/-- Reference, cap, negative-test coordinate, selector, and an actual guard. -/
def ranks : Fin 5 → ℕ := ![2, 3, 1, 0, 2]

noncomputable def erased (k : ℕ) : ExtOrd := if k ≤ 1 then ⊥ else ofOrd 1

/-- Erasing the negative-test coordinate while keeping the reference, cap,
and guard positive is rejected by the guard's own faithful locality. -/
theorem forbidden_erasure : ¬ TransformsTo (fun _ : Fin 5 => 1)
    (fun d => source 1 (ranks d)) (fun d => erased (min (ranks d) 2)) := by
  intro h
  have hz := residual_of_transform (by decide : (1 : ℕ) ≠ 0)
    (d := (2 : Fin 5)) (e := (4 : Fin 5)) (by decide : ranks 2 = 1)
    (by decide : 1 < ranks 4) h
  exact ofOrd_ne_bot 1 (hz rfl)

/-- The same frozen row admits the unerased profile; the negative result is
not an inconsistent-row artifact. -/
theorem unerased_locality : TransformsTo (fun _ : Fin 5 => 1)
    (fun d => source 1 (ranks d))
      (fun d => SlotControllerFamily.value (min (ranks d) 2)) := by
  apply transforms ranks 1 SlotControllerFamily.value SlotControllerFamily.value_mono
    rfl SlotControllerFamily.value_visible
  intro hz
  exact (ofOrd_ne_bot _ hz).elim

end Regression

end VaughtConjecture.Knight.LongGuardRows

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.SupportLadderRows
section _Consolidated_003

/-! # Physical support ladders

The rung of height `t ≥ 2` puts ranks `t - 1` and `t` in the same
source block, at offsets one and two. Every rung is an actual row owner;
unused field ranks are not omitted. These are the ladder rows of
`newapproach4` / `newapproach5`, with their original odd-block encoding.

This module concerns the complete row table. Installation on mixed supports
and grade-two numerical receiving remain separate obligations.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.SupportLadderRows

open Transform Value ExtOrd FiniteProfileControllers

/-- The exact source code used by a rung, including its long diagonal. -/
noncomputable def source (t i : ℕ) : ExtOrd :=
  if t ≤ 1 then SlotControllerFamily.value (2 * min i t - 1)
  else LongGuardRows.source (2 * t - 3) (2 * min i t - 1)

theorem source_visible (t i : ℕ) : SelfVis 1 (source t i) := by
  unfold source
  split_ifs
  · exact SlotControllerFamily.value_visible _
  · exact LongGuardRows.source_visible _ _

theorem source_coded (t i : ℕ) : IsCodedLabel 1 (source t i) := by
  unfold source
  split_ifs
  · exact SlotControllerFamily.value_coded _
  · exact LongGuardRows.source_coded _ _

theorem source_le_iff (t i j : ℕ) :
    source t i ≤ source t j ↔ min i t ≤ min j t := by
  unfold source
  split_ifs with ht
  · rw [SlotControllerFamily.value_le_iff]
    omega
  · rw [LongGuardRows.source_le_iff]
    omega

theorem source_mono (t : ℕ) : Monotone (source t) :=
  fun _ _ h => (source_le_iff _ _ _).mpr (min_le_min_right _ h)

@[simp] theorem source_zero (t : ℕ) : source t 0 = ⊥ := by
  simp only [source, SlotControllerFamily.value, zero_le, inf_of_le_left, mul_zero, zero_tsub,
      ↓reduceIte, LongGuardRows.source_zero, ite_self]

theorem source_bot_iff (t i : ℕ) : source t i = ⊥ ↔ min i t = 0 := by
  have h := source_le_iff t i 0
  simpa only [source_zero, le_bot_iff, Nat.zero_min, Nat.le_zero] using h

theorem source_floor_bot_iff (t i : ℕ) :
    blockFloor (source t i) = ⊥ ↔ source t i = ⊥ := by
  unfold source LongGuardRows.source SlotControllerFamily.value
  split_ifs <;>
    simp [LongGuardRows.endpoint,
      blockFloor_ofOrd, SeparatedGradeOne.band]

/-- Adjacent actual rungs share the decisive short/long source block. -/
theorem predecessor_block {t : ℕ} (ht : 2 ≤ t) :
    blockFloor (source t (t - 1)) = blockFloor (source t t) := by
  have h1 : ¬t ≤ 1 := by omega
  have h2 : 2 * min (t - 1) t - 1 = 2 * t - 3 := by omega
  have h3 : ¬2 * min t t - 1 ≤ 2 * t - 3 := by omega
  have h4 : 2 * t - 3 ≠ 0 := by omega
  simp only [source, ite_eq_right h1, h2, LongGuardRows.source,
    le_refl, ite_true, ite_eq_right h3, SlotControllerFamily.value,
    ite_eq_right h4, SeparatedGradeOne.band_floor,
    LongGuardRows.endpoint, blockFloor_ofOrd, limitPart_code]

/-- Positive visible tables have faithful locality at every rung. The
source-block test includes the long diagonal, not just bounded commutation. -/
theorem transforms_positive {Y : Type*} [Finite Y] (a : Y → ℕ) (t : ℕ)
    (f : ℕ → ExtOrd) (hf : Monotone f) (h0 : f 0 = ⊥)
    (hv : ∀ i, SelfVis 1 (f i)) (hp : ∀ i, 0 < i → i ≤ t → f i ≠ ⊥) :
    TransformsTo (fun _ : Y => 1) (fun d => source t (a d))
      (fun d => f (min (a d) t)) := by
  apply LongGuardRows.transforms_of_visible_table
    (fun _ => source_visible _ _) (fun _ => hv _)
  · intro d e hde
    exact hf ((source_le_iff _ _ _).mp hde)
  · intro d hd
    rw [(source_bot_iff _ _).mp hd, h0]
  · intro d e hde hd
    have hz : min (a d) t = 0 := by
      by_contra hn
      exact hp _ (Nat.pos_of_ne_zero hn) (min_le_right _ _) hd
    have hs : source t (a d) = ⊥ := (source_bot_iff _ _).mpr hz
    rw [hs, blockFloor_bot] at hde
    have he := (source_floor_bot_iff _ _).mp hde.symm
    rw [(source_bot_iff _ _).mp he, h0]

theorem source_min (t i : ℕ) : source t (min i t) = source t i := by
  simp only [source, min_assoc, min_self]

/-- The short entries agree literally with the exported odd-block codes. -/
theorem source_short {t i : ℕ} (hi : i ≤ t) (hs : i < t ∨ t ≤ 1) :
    source t i = SlotControllerFamily.value (2 * i - 1) := by
  unfold source
  rw [min_eq_left hi]
  split_ifs with ht
  · rfl
  · unfold LongGuardRows.source
    rw [ite_eq_left (by omega : 2 * i - 1 ≤ 2 * t - 3)]

/-- The diagonal at height at least two is the preceding odd block's long
endpoint, not a short code in the next block. -/
theorem source_diagonal {t : ℕ} (ht : 2 ≤ t) :
    source t t = LongGuardRows.endpoint (2 * t - 3) := by
  simp only [source, ite_eq_right (by omega : ¬t ≤ 1), min_self,
    LongGuardRows.source, ite_eq_right (by omega : ¬2 * t - 1 ≤ 2 * t - 3)]

variable {X Q : Type*} {H : ℕ} {profile : Q → X → ℕ}

/-- Every rank has a separate rung, even when no original field uses it.
Shadows are separate occurrences, including rank-zero shadows. -/
abbrev Point (H : ℕ) (X Q : Type*) := Q × (Fin H ⊕ X)

def parent (v : Point H X Q) : Q := v.1

def ceiling (profile : Q → X → ℕ) (v : Point H X Q) : ℕ :=
  match v.2 with
  | .inl i => i.val + 1
  | .inr d => profile v.1 d

def rung (a : Q) (i : Fin H) : Point H X Q := (a, .inl i)
def shadow (a : Q) (d : X) : Point H X Q := (a, .inr d)
def leaf (hH : 0 < H) (a : Q) : Point H X Q := rung a ⟨H - 1, by omega⟩

noncomputable def index (profile : Q → X → ℕ) (a : Q) (v : Point H X Q) : ℕ :=
  min (cut H (profile a) (profile (parent v))) (ceiling profile v)

noncomputable def row (profile : Q → X → ℕ) (c v : Point H X Q) : ExtOrd :=
  source (ceiling profile c) (index profile (parent c) v)

noncomputable def image (profile : Q → X → ℕ) (a : Q) (f : ℕ → ExtOrd)
    (v : Point H X Q) : ExtOrd := f (index profile a v)

def Lawful (profile : Q → X → ℕ) (q : Point H X Q → ExtOrd) : Prop :=
  (∀ v, SelfVis 1 (q v)) ∧ ∀ c,
    TransformsTo (fun _ : Point H X Q => 1) (row profile c) (fun v => min (q v) (q c))

theorem ceiling_le (hbound : ∀ a d, profile a d ≤ H) (v : Point H X Q) :
    ceiling profile v ≤ H := by
  rcases v with ⟨a, i | d⟩
  · exact i.isLt
  · exact hbound a d

theorem index_le (a : Q) (v : Point H X Q) : index profile a v ≤ H :=
  (min_le_left _ _).trans (cut_le _ _ _)

@[simp] theorem index_rung (a : Q) (i : Fin H) :
    index profile a (rung a i) = i.val + 1 := by
  simp only [index, rung, parent, ceiling, cut_refl,
    min_eq_right (show i.val + 1 ≤ H from i.isLt)]

@[simp] theorem ceiling_leaf (hH : 0 < H) (a : Q) :
    ceiling profile (leaf (X := X) hH a) = H := by
  change H - 1 + 1 = H
  omega

@[simp] theorem index_leaf (hH : 0 < H) (a b : Q) :
    index profile a (leaf (X := X) hH b) = cut H (profile a) (profile b) := by
  rw [index, ceiling_leaf]
  exact min_eq_left (cut_le _ _ _)

theorem index_diagonal (hbound : ∀ a d, profile a d ≤ H) (c : Point H X Q) :
    index profile (parent c) c = ceiling profile c := by
  rw [index, cut_refl, min_eq_right (ceiling_le hbound c)]

/-- Whole-coordinate agreement includes every unused rung and every shadow. -/
theorem index_agreement (a b : Q) (v : Point H X Q) :
    min (index profile a v) (cut H (profile a) (profile b)) =
      min (index profile b v) (cut H (profile a) (profile b)) := by
  unfold index
  calc
    _ = min (min (cut H (profile a) (profile (parent v)))
        (cut H (profile a) (profile b))) (ceiling profile v) := by ac_rfl
    _ = min (min (cut H (profile b) (profile (parent v)))
        (cut H (profile a) (profile b))) (ceiling profile v) := by rw [cross_agreement]
    _ = _ := by ac_rfl

theorem image_cap_eq (a : Q) {f : ℕ → ExtOrd} (hf : Monotone f)
    (c v : Point H X Q) :
    min (image profile a f v) (image profile a f c) =
      f (min (index profile (parent c) v) (index profile a c)) := by
  rw [image, image, ← hf.map_min]
  change f (min (index profile a v) (min _ _)) = _
  rw [← min_assoc, index_agreement, min_assoc]
  rfl

theorem row_coded (c v : Point H X Q) : IsCodedLabel 1 (row profile c v) :=
  source_coded _ _

theorem row_visible (c v : Point H X Q) : SelfVis 1 (row profile c v) :=
  source_visible _ _

variable [Finite X] [Finite Q]

/-- A positive ordered scalar table receives every physical rung at its own
cap, including all long diagonals and all unused ranks. -/
theorem image_lawful (a : Q) (f : ℕ → ExtOrd) (hf : Monotone f) (h0 : f 0 = ⊥)
    (hv : ∀ i, SelfVis 1 (f i)) (hp : ∀ i, 0 < i → i ≤ H → f i ≠ ⊥) :
    Lawful (H := H) profile (image profile a f) := by
  refine ⟨fun _ => hv _, ?_⟩
  intro c
  have he := funext (image_cap_eq (profile := profile) a hf c)
  rw [he]
  let e := index profile a c
  have het : e ≤ ceiling profile c := min_le_right _ _
  by_cases hz : e = 0
  · have hzero : (fun v : Point H X Q => f (min (index profile (parent c) v) e)) =
        fun _ => ⊥ := by simp only [hz, zero_le, inf_of_le_right, h0]
    change TransformsTo _ _ (fun v => f (min (index profile (parent c) v) e))
    rw [hzero]
    exact TransformsTo.to_bot _
  · have ht := transforms_positive (index (H := H) profile (parent c)) (ceiling profile c)
        (fun i => f (min i e))
        (fun _ _ h => hf (min_le_min_right _ h)) (by simpa using h0)
        (fun _ => hv _) (fun i hi _ => hp _ (by omega) ((min_le_right _ _).trans (index_le a c)))
    change TransformsTo _ (fun v => source (ceiling profile c) (index profile (parent c) v))
      (fun v => f (min (index profile (parent c) v) e))
    simpa only [min_assoc, min_eq_right het] using ht

/-- Every row of the table is lawful on the entire table. No future
availability or locality is assumed. -/
theorem rows_lawful (c : Point H X Q) : Lawful profile (row profile c) := by
  by_cases ht : ceiling profile c = 0
  · have he : row profile c = fun _ => ⊥ := by
      funext v
      exact (source_bot_iff _ _).mpr (by simp [ht])
    rw [he]
    exact ⟨fun _ => selfVis_bot _, fun _ => by
      simp only [min_self]
      exact TransformsTo.to_bot _⟩
  · exact image_lawful (parent c) (source (ceiling profile c)) (source_mono _)
      (source_zero _) (source_visible _) (fun i hi _ hz => by
        have h := (source_bot_iff _ _).mp hz
        omega)

omit [Finite X] [Finite Q] in
theorem row_parent (hbound : ∀ a d, profile a d ≤ H) (hH : 0 < H)
    (c : Point H X Q) :
    row profile c (leaf hH (parent c)) = row profile c c := by
  rw [row, row, index_leaf, cut_refl, index_diagonal hbound]
  have h := source_min (ceiling profile c) H
  rw [min_eq_right (ceiling_le hbound c)] at h
  exact h.symm

omit [Finite X] [Finite Q] in
/-- Locality at the auxiliary itself bounds it by its actual parent leaf. -/
theorem Lawful.le_parent {q : Point H X Q → ExtOrd} (hq : Lawful profile q)
    (hbound : ∀ a d, profile a d ≤ H) (hH : 0 < H) (c : Point H X Q) :
    q c ≤ q (leaf hH (parent c)) := by
  obtain ⟨g, σ, _, _, _, _, _, hr⟩ := hq.2 c
  apply min_eq_right_iff.mp
  calc
    min (q (leaf hH (parent c))) (q c) =
        min (σ (row profile c (leaf hH (parent c)))) (g 1) := hr _
    _ = min (σ (row profile c c)) (g 1) := by rw [row_parent hbound hH]
    _ = q c := by simpa only [min_self] using (hr c).symm

omit [Finite X] [Finite Q] in
/-- An actual long rung forbids a zero predecessor and a positive diagonal.
No field need occupy either rank. -/
theorem Lawful.predecessor_bot {q : Point H X Q → ExtOrd} (hq : Lawful profile q)
    (a : Q) {i : ℕ} (hi : 0 < i) (hiH : i < H)
    (hz : q (rung a ⟨i - 1, by omega⟩) = ⊥) : q (rung a ⟨i, hiH⟩) = ⊥ := by
  let c : Point H X Q := rung a ⟨i, hiH⟩
  let d : Point H X Q := rung a ⟨i - 1, by omega⟩
  have hb : blockFloor (row profile c d) = blockFloor (row profile c c) := by
    change blockFloor (source (i + 1) (index profile a d)) =
      blockFloor (source (i + 1) (index profile a c))
    dsimp only [d, c]
    rw [index_rung, index_rung]
    have hi' : i - 1 + 1 = i := by omega
    rw [hi']
    simpa only [Nat.add_sub_cancel] using predecessor_block (t := i + 1) (by omega)
  have hd : min (q d) (q c) = ⊥ := by rw [show q d = ⊥ from hz, min_bot_left]
  have hh := LongGuardRows.bottom_of_same_block (hq.2 c) hb hd
  simpa only [min_self] using hh

omit [Finite X] in
/-- Extract a scalar chart from an actual maximal leaf of an arbitrary lawful
section. The leaf's faithful witness is used directly, including its long row. -/
theorem Lawful.exists_shape [Nonempty Q] {q : Point H X Q → ExtOrd}
    (hq : Lawful profile q) (hbound : ∀ a d, profile a d ≤ H) (hH : 0 < H) :
    ∃ a f, Monotone f ∧ f 0 = ⊥ ∧ (∀ i, SelfVis 1 (f i)) ∧
      ∀ v, q v = image profile a f v := by
  obtain ⟨a, ha⟩ := Finite.exists_max (fun a : Q => q (leaf hH a))
  have hdom (v : Point H X Q) : q v ≤ q (leaf hH a) :=
    (hq.le_parent hbound hH v).trans (ha (parent v))
  obtain ⟨g, σ, _, hg, h0, hm, h5, hr⟩ := hq.2 (leaf hH a)
  let f : ℕ → ExtOrd := fun i => min (σ (source H i)) (g 1)
  refine ⟨a, f, fun _ _ h => min_le_min_right _ (hm (source_mono H h)), ?_, ?_, ?_⟩
  · simp only [f, source_zero, h0, min_bot_left]
  · intro i
    change SelfVis 1 (min (σ (source H i)) (g 1))
    by_cases hi : σ (source H i) ≤ g 1
    · rw [min_eq_left hi]
      have he := h5 (source H i) 1 hi 1 le_rfl
      rw [source_visible H i] at he
      exact he.symm
    · rw [min_eq_right (not_le.mp hi).le]
      exact (hg 1).symm
  · intro v
    have h := hr v
    dsimp only at h
    rw [min_eq_left (hdom v)] at h
    rw [row, ceiling_leaf] at h
    exact h

/-- The full ladder excludes partial support erasure: every lawful section
is zero, or its serving chart is positive at every actual rung. -/
theorem lawful_iff_shape [Nonempty Q]
    (hbound : ∀ a d, profile a d ≤ H) (hH : 0 < H) (q : Point H X Q → ExtOrd) :
    Lawful profile q ↔ (∀ v, q v = ⊥) ∨
      ∃ a f, Monotone f ∧ f 0 = ⊥ ∧ (∀ i, SelfVis 1 (f i)) ∧
        (∀ i, 0 < i → i ≤ H → f i ≠ ⊥) ∧ ∀ v, q v = image profile a f v := by
  constructor
  · intro hq
    by_cases hzero : ∀ v, q v = ⊥
    · exact Or.inl hzero
    obtain ⟨a, f, hf, h0, hv, he⟩ := hq.exists_shape hbound hH
    have htop : f H ≠ ⊥ := by
      intro hz
      apply hzero
      intro v
      rw [he v]
      exact le_bot_iff.mp ((hf (index_le a v)).trans_eq hz)
    have hstep (i : ℕ) (hi : 0 < i) (hiH : i < H) (hz : f i = ⊥) : f (i + 1) = ⊥ := by
      have hz' : q (rung a ⟨i - 1, by omega⟩) = ⊥ := by
        rw [he, image, index_rung]
        simpa only [Nat.sub_add_cancel hi] using hz
      have hh := hq.predecessor_bot a hi hiH hz'
      simpa only [he, image, index_rung] using hh
    have hp (i : ℕ) (hi : 0 < i) (hiH : i ≤ H) : f i ≠ ⊥ := by
      intro hz
      have hall : ∀ j, i ≤ j → j ≤ H → f j = ⊥ := by
        intro j hij hjH
        induction j, hij using Nat.le_induction with
        | base => exact hz
        | succ j hij ih => exact hstep j (by omega) (by omega) (ih (by omega))
      exact htop (hall H hiH le_rfl)
    exact Or.inr ⟨a, f, hf, h0, hv, hp, he⟩
  · rintro (hz | ⟨a, f, hf, h0, hv, hp, he⟩)
    · have he : q = fun _ => ⊥ := funext hz
      rw [he]
      exact ⟨fun _ => selfVis_bot _, fun _ => by
        simp only [min_self]
        exact TransformsTo.to_bot _⟩
    · rw [funext he]
      exact image_lawful a f hf h0 hv hp

/-- Shadows remain distinct actual cells; the readout is their finite maximum. -/
noncomputable def readout (q : Point H X Q → ExtOrd) (d : X) : ExtOrd :=
  let _ := Fintype.ofFinite Q
  Finset.univ.sup (fun a : Q => q (shadow a d))

omit [Finite X] in
theorem readout_image (hbound : ∀ a d, profile a d ≤ H) (a : Q)
    {f : ℕ → ExtOrd} (hf : Monotone f) (d : X) :
    readout (image (H := H) profile a f) d = f (profile a d) := by
  classical
  let _ := Fintype.ofFinite Q
  apply le_antisymm
  · apply Finset.sup_le
    intro b _
    apply hf
    change min (cut H (profile a) (profile b)) (profile b d) ≤ profile a d
    have h := agree_cut H (profile a) (profile b) d
    omega
  · have h := Finset.le_sup (f := fun b : Q => image (H := H) profile a f (shadow b d))
        (Finset.mem_univ a)
    change f (profile a d) ≤
      Finset.univ.sup (fun b : Q => image (H := H) profile a f (shadow b d))
    simpa only [image, index, shadow, parent, ceiling, cut_refl,
      min_eq_right (hbound a d)] using h

omit [Finite X] in
/-- The numerical shadow identity holds in every physical owner's row,
including the long rungs, not only the full leaf. -/
theorem row_readout (hbound : ∀ a d, profile a d ≤ H)
    (c : Point H X Q) (d : X) :
    readout (row profile c) d = source (ceiling profile c) (profile (parent c) d) :=
  readout_image hbound (parent c) (source_mono _) d

omit [Finite X] [Finite Q] in
/-- Prefix repair preserves each real rung and shadow cap. Below the rank cut
only capped equality is required: a boundary half-orbit already above `γ`
need not keep its old uncapped reading. This theorem does not construct the
replacement profile or the scalar tables. -/
theorem cap_agreement (a b : Q) {k : ℕ}
    (hk : k ≤ cut H (profile a) (profile b)) (f g : ℕ → ExtOrd)
    (hf : Monotone f) (hg : Monotone g) {γ : ExtOrd}
    (hγf : γ ≤ f k) (hγg : γ ≤ g k)
    (hfg : ∀ i, i < k → min (f i) γ = min (g i) γ) (v : Point H X Q) :
    min (image profile a f v) γ = min (image profile b g v) γ := by
  have he := congrArg (fun z => min z k) (index_agreement (profile := profile) a b v)
  simp only [min_assoc, min_eq_right hk] at he
  change min (f (index profile a v)) γ = min (g (index profile b v)) γ
  by_cases ha : index profile a v < k
  · have hb : index profile b v = index profile a v := by omega
    rw [hb]
    exact hfg _ ha
  · have ha' : k ≤ index profile a v := by omega
    have hb' : k ≤ index profile b v := by omega
    rw [min_eq_right (hγf.trans (hf ha')), min_eq_right (hγg.trans (hg hb'))]

omit [Finite X] [Finite Q] in
/-- Capped numerical sections may be restored above their owner's height
without changing any smaller original cap, coordinate by coordinate. -/
theorem cap_agreement_of_restore {q r : Point H X Q → ExtOrd} {h γ : ExtOrd}
    (hγ : γ ≤ h) (hr : ∀ v, min (r v) h = min (q v) h) (v : Point H X Q) :
    min (r v) γ = min (q v) γ := by
  have he := congrArg (fun x => min x γ) (hr v)
  simpa only [min_assoc, min_eq_right hγ] using he

omit [Finite X] [Finite Q] in
/-- Two full rung vectors determine the capped readings of the entire
physical table. This justifies the finite prefix comparison used upstairs;
comparison on the named fields alone is not an input or a conclusion. -/
theorem cap_agreement_of_two_ladders (a b : Q) (f g : ℕ → ExtOrd)
    (hf : Monotone f) (hg : Monotone g) {γ : ExtOrd}
    (hab : ∀ i, i ≤ H → min (f i) γ =
      min (g (min i (cut H (profile a) (profile b)))) γ)
    (hba : ∀ i, i ≤ H → min (g i) γ =
      min (f (min i (cut H (profile a) (profile b)))) γ)
    (v : Point H X Q) :
    min (image profile a f v) γ = min (image profile b g v) γ := by
  have he := index_agreement (profile := profile) a b v
  change min (f (index profile a v)) γ = min (g (index profile b v)) γ
  apply le_antisymm
  · rw [hab _ (index_le a v), he]
    exact min_le_min_right _ (hg (min_le_left _ _))
  · rw [hba _ (index_le b v), ← he]
    exact min_le_min_right _ (hf (min_le_left _ _))

/-- Positivity at any actual shadow activates every rung of that shadow's
parent, even ranks unused by every named field. -/
theorem Lawful.rung_ne_bot_of_shadow [Nonempty Q] {q : Point H X Q → ExtOrd}
    (hq : Lawful profile q) (hbound : ∀ a d, profile a d ≤ H) (hH : 0 < H)
    (a : Q) (d : X) (hd : q (shadow a d) ≠ ⊥) (i : Fin H) :
    q (rung a i) ≠ ⊥ := by
  rcases (lawful_iff_shape hbound hH q).mp hq with hz | ⟨b, f, _, h0, _, hp, he⟩
  · exact (hd (hz _)).elim
  have hk : 0 < cut H (profile b) (profile a) := by
    by_contra hn
    have hz : cut H (profile b) (profile a) = 0 := by omega
    apply hd
    rw [he, image, index]
    change f (min (cut H (profile b) (profile a)) (profile a d)) = ⊥
    rw [hz, Nat.zero_min, h0]
  rw [he, image]
  apply hp
  · change 0 < min (cut H (profile b) (profile a)) (i.val + 1)
    omega
  · exact index_le _ _

end VaughtConjecture.Knight.SupportLadderRows

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.ReceivingLadderCarrier
section _Consolidated_004

/-! # The mixed-scope carrier for the fixed ladder receiver

Keep a two-point private scheme on `{0,1}` and add the request point `2`.
The mixed scopes are `{0,2}` and `{0,1,2}`. This is the new13--new15 geometry
with the private points ordered first. Every rung, shadow, upper leaf and
numerical node has its own occurrence at each mixed scope. The highest row
will be mute. This file constructs geometry, not bountifulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.ReceivingLadderCarrier

open AmalgamationPlan

def privatePlan : Finset (Finset (Fin 2)) := {∅, {0}, {1}, Finset.univ}

def plan : Finset (Finset (Fin 3)) :=
  {∅, {0}, {1}, {2}, {0, 1}, {0, 2}, Finset.univ}

theorem privatePlan_isPlan : Plan.IsPlan Finset.univ privatePlan := by
  rw [show (Finset.univ : Finset (Fin 2)) = {0, 1} by decide]
  refine Plan.IsPlan.step (a := 0) (b := 1) (Q := {∅, {1}}) (R := {∅, {0}})
    (by decide) (by decide) (by decide) ?_ ?_ (by decide) (by decide) (by decide)
  · rw [show ({0, 1} : Finset (Fin 2)).erase 0 = {1} by decide]
    exact Plan.IsPlan.singleton 1
  · rw [show ({0, 1} : Finset (Fin 2)).erase 1 = {0} by decide]
    exact Plan.IsPlan.singleton 0

theorem isPlan : Plan.IsPlan Finset.univ plan := by
  have he : plan = RoundedMeetCarrier.plan (1 : Fin 2) privatePlan := by decide
  rw [he]
  exact RoundedMeetCarrier.isPlan privatePlan_isPlan 1 (by decide)

def scope : Bool → Finset (Fin 3)
  | false => {0, 2}
  | true => Finset.univ

@[simp] theorem fresh_scope (b : Bool) : (2 : Fin 3) ∈ scope b := by cases b <;> decide

/-- No auxiliary is identified with its parent or with its other-scope copy. -/
inductive Added (L : ℕ) (X Q U : Type*)
  | request
  | ladder (full : Bool) (v : SupportLadderRows.Point L X Q)
  | upper (full : Bool) (a : U) (node : Bool)
  | apex
  deriving Fintype

variable {L : ℕ} {X Q U : Type*}

def newIndex : Added L X Q U → Finset (Fin 3) × ℕ
  | .request => ({2}, 1)
  | .ladder b _ => (scope b, 1)
  | .upper b _ _ => (scope b, 2)
  | .apex => (Finset.univ, 3)

theorem newIndex_mem (x : Added L X Q U) : newIndex x ∈ Plan.gradedPlan plan := by
  cases x with
  | request => dsimp only [newIndex]; decide
  | ladder b _ => cases b <;> dsimp only [newIndex] <;> decide
  | upper b _ _ => cases b <;> dsimp only [newIndex] <;> decide
  | apex => dsimp only [newIndex]; decide

theorem newIndex_fresh (x : Added L X Q U) : (2 : Fin 3) ∈ (newIndex x).1 := by
  cases x with
  | request => dsimp only [newIndex]; decide
  | ladder b _ => exact fresh_scope b
  | upper b _ _ => exact fresh_scope b
  | apex => exact Finset.mem_univ _

variable [Fintype X] [Fintype Q] [Fintype U]
  (C : CellScheme (ι := Fin 2) Finset.univ) (hC : C.plan = privatePlan)

include hC in
theorem old_face_iff (B : Finset (Fin 2)) :
    B.image Fin.castSuccEmb ∈ plan ↔ B ∈ C.plan := by
  rw [hC]
  exact (by decide : ∀ B : Finset (Fin 2),
    B.image Fin.castSuccEmb ∈ plan ↔ B ∈ privatePlan) B

noncomputable def scheme : CellScheme (ι := Fin 3) Finset.univ :=
  CellScheme.extendOneWith C plan isPlan (old_face_iff C hC)
    (newIndex (L := L) (X := X) (Q := Q) (U := U)) newIndex_mem

local notation "D" => scheme (L := L) (X := X) (Q := Q) (U := U) C hC

def old (c : Cell C) : Cell D := Fin.castAdd (Fintype.card (Added L X Q U)) c

noncomputable def added (x : Added L X Q U) : Cell D :=
  Fin.natAdd C.card ((Fintype.equivFin (Added L X Q U)) x)

@[simp] theorem old_index (c : Cell C) :
    (D).cell (old (L := L) (X := X) (Q := Q) (U := U) C hC c) =
      ((C.scope c).image Fin.castSuccEmb, C.grade c) :=
  CellScheme.extendOneWith_cell_castAdd c

@[simp] theorem added_index (x : Added L X Q U) :
    (D).cell (added C hC x) = newIndex x := by
  unfold added scheme
  rw [CellScheme.extendOneWith_cell_natAdd, Equiv.symm_apply_apply]

theorem old_injective : Function.Injective (old (L := L) (X := X) (Q := Q) (U := U) C hC) := by
  intro a b h
  have he := congrArg Fin.val h
  exact Fin.ext he

theorem added_injective : Function.Injective (added (L := L) (X := X) (Q := Q) (U := U) C hC) := by
  intro a b h
  apply (Fintype.equivFin (Added L X Q U)).injective
  apply Fin.ext
  exact Nat.add_left_cancel (congrArg Fin.val h)

theorem old_ne_added (c : Cell C) (x : Added L X Q U) : old C hC c ≠ added C hC x := by
  apply Fin.ne_of_val_ne
  simp only [old, added, Fin.val_castAdd, Fin.val_natAdd]
  have hc := c.isLt
  omega

theorem cell_cases (d : Cell D) :
    (∃ c, d = old C hC c) ∨ ∃ x, d = added C hC x := by
  induction d using Fin.addCases with
  | left c => exact Or.inl ⟨c, rfl⟩
  | right j =>
    exact Or.inr ⟨(Fintype.equivFin (Added L X Q U)).symm j,
      congrArg (Fin.natAdd C.card) ((Fintype.equivFin (Added L X Q U)).apply_symm_apply j).symm⟩

/-- Decode the occurrence tag without identifying either mixed-scope copy. -/
noncomputable def view : Cell D → Cell C ⊕ Added L X Q U :=
  Fin.addCases Sum.inl (fun j => Sum.inr ((Fintype.equivFin (Added L X Q U)).symm j))

@[simp] theorem view_old (c : Cell C) :
    view (L := L) (X := X) (Q := Q) (U := U) C hC (old C hC c) = Sum.inl c := by
  simp only [view, old, Fin.addCases_left]

@[simp] theorem view_added (x : Added L X Q U) :
    view C hC (added C hC x) = Sum.inr x := by
  simp only [view, added, Fin.addCases_right, Equiv.symm_apply_apply]

theorem old_visible : Finset.univ.image Fin.castSuccEmb ∈ (D).plan :=
  CellScheme.extendOneWith_visible

/-- The old ordered cell scheme is a literal face, not merely isomorphic. -/
theorem restrict_old : (D).restrictFace Fin.castSuccEmb (old_visible C hC) = C :=
  CellScheme.restrictFace_extendOneWith newIndex_fresh

def oldBelow (c : Cell C) (d : C.below (C.cell c)) :
    (D).below ((D).cell (old C hC c)) :=
  ⟨old C hC d.1, by
    rw [old_index, old_index]
    exact ⟨Finset.image_subset_image d.2.1, d.2.2⟩⟩

/-- Every argument below an inherited owner is inherited; none of the
new rung, shadow or upper occurrences enters an old row's domain. -/
theorem below_old (c : Cell C) (d : (D).below ((D).cell (old C hC c))) :
    ∃ a : C.below (C.cell c), oldBelow C hC c a = d := by
  rcases cell_cases C hC d.1 with ⟨a, ha⟩ | ⟨x, hx⟩
  · have hd := d.2
    rw [ha, old_index, old_index] at hd
    exact ⟨⟨a, (Finset.image_subset_image_iff Fin.castSuccEmb.injective).mp hd.1, hd.2⟩,
      Subtype.ext ha.symm⟩
  · have hd := d.2.1
    rw [hx, added_index, old_index] at hd
    obtain ⟨a, _, he⟩ := Finset.mem_image.mp (hd (newIndex_fresh x))
    have hh := congrArg Fin.val he
    have ha := a.isLt
    change a.val = 2 at hh
    omega

noncomputable def oldArg (c : Cell C) (d : (D).below ((D).cell (old C hC c))) :
    C.below (C.cell c) := Classical.choose (below_old C hC c d)

theorem oldArg_spec (c : Cell C) (d : (D).below ((D).cell (old C hC c))) :
    oldBelow C hC c (oldArg C hC c d) = d :=
  Classical.choose_spec (below_old C hC c d)

@[simp] theorem oldArg_oldBelow (c : Cell C) (d : C.below (C.cell c)) :
    oldArg (L := L) (X := X) (Q := Q) (U := U) C hC c (oldBelow C hC c d) = d := by
  apply Subtype.ext
  apply old_injective (L := L) (X := X) (Q := Q) (U := U) C hC
  exact congrArg Subtype.val (oldArg_spec C hC c (oldBelow C hC c d))

theorem oldArg_grade (c : Cell C) (d : (D).below ((D).cell (old C hC c))) :
    C.grade (oldArg C hC c d).1 = (D).grade d.1 := by
  have he := congrArg Subtype.val (oldArg_spec C hC c d)
  have hg := congrArg (fun z : Cell D => ((D).cell z).2) he
  simpa only [oldBelow, old_index, CellScheme.grade] using hg

/-- A same-scope copy contains the entire rung/shadow table. -/
noncomputable def ladderBelow (b : Bool) (c v : SupportLadderRows.Point L X Q) :
    (D).below ((D).cell (added C hC (.ladder b c))) :=
  ⟨added C hC (.ladder b v), by rw [added_index, added_index]; exact GradedLe.refl _⟩

@[simp] theorem ladder_grade (b : Bool) (v : SupportLadderRows.Point L X Q) :
    (D).grade (added C hC (.ladder b v)) = 1 :=
  congrArg Prod.snd (added_index C hC (.ladder b v))

theorem below_ladder_grade (b : Bool) (v : SupportLadderRows.Point L X Q)
    (d : (D).below ((D).cell (added C hC (.ladder b v)))) : (D).grade d.1 = 1 := by
  have hd := d.2.2
  change (D).grade d.1 ≤ (D).grade (added C hC (.ladder b v)) at hd
  rw [ladder_grade] at hd
  exact le_antisymm hd ((D).grade_pos d.1)

/-- Every possible grade-one availability witness at a mixed index is an
actual rung or shadow of that scope's table. -/
theorem at_ladder_index (b : Bool) (d : Cell D) (hd : (D).cell d = (scope b, 1)) :
    ∃ v : SupportLadderRows.Point L X Q, d = added C hC (.ladder b v) := by
  rcases cell_cases C hC d with ⟨a, rfl⟩ | ⟨x, rfl⟩
  · have he := congrArg Prod.fst hd
    rw [old_index] at he
    change (C.scope a).image Fin.castSuccEmb = scope b at he
    have hm : (2 : Fin 3) ∈ (C.scope a).image Fin.castSuccEmb :=
      he.symm ▸ fresh_scope b
    obtain ⟨i, _, hi⟩ := Finset.mem_image.mp hm
    have hv := congrArg Fin.val hi
    have hil := i.isLt
    change i.val = 2 at hv
    omega
  · rw [added_index] at hd
    cases x with
    | request =>
        have he := congrArg Prod.fst hd
        change ({2} : Finset (Fin 3)) = scope b at he
        have hz : (0 : Fin 3) ∈ scope b := by cases b <;> decide
        have hm : (0 : Fin 3) ∈ ({2} : Finset (Fin 3)) := he.symm ▸ hz
        exact (by decide : (0 : Fin 3) ∉ ({2} : Finset (Fin 3))) hm |>.elim
    | ladder b' v =>
        have he : b' = b := (by decide : ∀ x y : Bool, scope x = scope y → x = y)
          b' b (congrArg Prod.fst hd)
        subst b'
        exact ⟨v, rfl⟩
    | upper _ _ _ => exact (by decide : (2 : ℕ) ≠ 1) (congrArg Prod.snd hd) |>.elim
    | apex => exact (by decide : (3 : ℕ) ≠ 1) (congrArg Prod.snd hd) |>.elim

/-- Every required new graded index has an actual occurrence. Old
completeness is used only for the literal old face. -/
theorem complete [Nonempty Q] [Nonempty U] (hL : 0 < L) (hc : C.IsComplete) :
    (D).IsComplete := by
  apply CellScheme.IsComplete.extendOneWith hc
  rintro ⟨B, j⟩ hBJ hfresh
  obtain ⟨hB, hj, hcard⟩ := Plan.mem_gradedPlan.mp hBJ
  have hscope : B = {2} ∨ B = scope false ∨ B = Finset.univ :=
    (by decide : ∀ B : Finset (Fin 3), B ∈ plan → (2 : Fin 3) ∈ B →
      B = {2} ∨ B = scope false ∨ B = Finset.univ) B hB hfresh
  let a := Classical.choice ‹Nonempty Q›
  let u := Classical.choice ‹Nonempty U›
  rcases hscope with rfl | rfl | rfl
  · have hj' : j = 1 := by simpa only [Nat.reduceAdd, Fin.isValue,
      Finset.card_singleton] using le_antisymm hcard hj
    exact ⟨.request, by rw [hj']; rfl⟩
  · have hj' : j = 1 ∨ j = 2 := by
      have he : (scope false).card = 2 := by decide
      rw [he] at hcard
      omega
    rcases hj' with rfl | rfl
    · exact ⟨.ladder false (SupportLadderRows.leaf hL a), rfl⟩
    · exact ⟨.upper false u false, rfl⟩
  · have hj' : j = 1 ∨ j = 2 ∨ j = 3 := by
      simp only [Finset.card_univ, Fintype.card_fin] at hcard
      omega
    rcases hj' with rfl | rfl | rfl
    · exact ⟨.ladder true (SupportLadderRows.leaf hL a), rfl⟩
    · exact ⟨.upper true u false, rfl⟩
    · exact ⟨.apex, rfl⟩

end VaughtConjecture.Knight.ReceivingLadderCarrier

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.RungOnlyLadder
section _Consolidated_005

/-! # Removing duplicate shadows from the complete ladder table

The rung-only table keeps every rank of every anchor, including unused ranks
and the spare top rung. Its rows are literal restrictions of
`SupportLadderRows.row`. A positive-rank shadow is a duplicate of its rung;
a rank-zero shadow is forced bottom.

Restriction and the constructed extension are inverse on lawful sections and
commute with every numerical cap. This proves the base-table equivalence
needed by the new43 shadow-elimination audit. It does not construct a
mixed-scope carrier or prove its bountifulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.RungOnlyLadder

open Transform Value ExtOrd

abbrev Point (H : ℕ) (Q : Type*) := Q × Fin H

variable {X Q : Type*} {H : ℕ} {profile : Q → X → ℕ}

/-- The literal inclusion retains all rungs, not just represented fields. -/
def toFull (v : Point H Q) : SupportLadderRows.Point H X Q :=
  SupportLadderRows.rung v.1 v.2

noncomputable def row (profile : Q → X → ℕ) (c v : Point H Q) : ExtOrd :=
  SupportLadderRows.row profile (toFull c) (toFull v)

def Lawful (profile : Q → X → ℕ) (q : Point H Q → ExtOrd) : Prop :=
  (∀ v, SelfVis 1 (q v)) ∧ ∀ c,
    TransformsTo (fun _ : Point H Q => 1) (row profile c)
      (fun v => min (q v) (q c))

def restrict (q : SupportLadderRows.Point H X Q → ExtOrd) : Point H Q → ExtOrd :=
  fun v => q (toFull v)

/-- The rung with the same anchor and positive ceiling as a full-table point. -/
def representative (hbound : ∀ a d, profile a d ≤ H)
    (v : SupportLadderRows.Point H X Q) (hv : 0 < SupportLadderRows.ceiling profile v) :
    Point H Q :=
  (SupportLadderRows.parent v,
    ⟨SupportLadderRows.ceiling profile v - 1, by
      have := SupportLadderRows.ceiling_le hbound v
      omega⟩)

@[simp] theorem representative_parent (hbound : ∀ a d, profile a d ≤ H)
    (v : SupportLadderRows.Point H X Q) (hv : 0 < SupportLadderRows.ceiling profile v) :
    SupportLadderRows.parent (toFull (X := X) (representative hbound v hv)) =
      SupportLadderRows.parent v := rfl

@[simp] theorem representative_ceiling (hbound : ∀ a d, profile a d ≤ H)
    (v : SupportLadderRows.Point H X Q) (hv : 0 < SupportLadderRows.ceiling profile v) :
    SupportLadderRows.ceiling profile (toFull (representative hbound v hv)) =
      SupportLadderRows.ceiling profile v := by
  change SupportLadderRows.ceiling profile v - 1 + 1 = _
  omega

theorem row_congr {c c' v v' : SupportLadderRows.Point H X Q}
    (hc : SupportLadderRows.parent c = SupportLadderRows.parent c')
    (ht : SupportLadderRows.ceiling profile c = SupportLadderRows.ceiling profile c')
    (hv : SupportLadderRows.parent v = SupportLadderRows.parent v')
    (hs : SupportLadderRows.ceiling profile v = SupportLadderRows.ceiling profile v') :
    SupportLadderRows.row profile c v = SupportLadderRows.row profile c' v' := by
  simp only [SupportLadderRows.row, SupportLadderRows.index, hc, ht, hv, hs]

theorem column_zero (c v : SupportLadderRows.Point H X Q)
    (hv : SupportLadderRows.ceiling profile v = 0) :
    SupportLadderRows.row profile c v = ⊥ := by
  simp only [SupportLadderRows.row, SupportLadderRows.index, hv, zero_le, inf_of_le_right,
      SupportLadderRows.source_zero]

/-- Positive shadows copy their rung; zero shadows are filled with bottom. -/
noncomputable def extend (hbound : ∀ a d, profile a d ≤ H)
    (q : Point H Q → ExtOrd) (v : SupportLadderRows.Point H X Q) : ExtOrd :=
  if hv : 0 < SupportLadderRows.ceiling profile v then
    q (representative hbound v hv) else ⊥

@[simp] theorem extend_toFull (hbound : ∀ a d, profile a d ≤ H)
    (q : Point H Q → ExtOrd) (v : Point H Q) :
    extend hbound q (toFull v) = q v := by
  simp [extend, representative, toFull, SupportLadderRows.rung,
    SupportLadderRows.ceiling, SupportLadderRows.parent]

@[simp] theorem restrict_extend (hbound : ∀ a d, profile a d ≤ H)
    (q : Point H Q → ExtOrd) : restrict (extend hbound q) = q := by
  funext v
  exact extend_toFull hbound q v

theorem Lawful.restrict {q : SupportLadderRows.Point H X Q → ExtOrd}
    (hq : SupportLadderRows.Lawful profile q) : Lawful profile (restrict q) :=
  ⟨fun v => hq.1 (toFull v), fun c => (hq.2 (toFull c)).reindex toFull⟩

theorem extend_lawful (hbound : ∀ a d, profile a d ≤ H)
    {q : Point H Q → ExtOrd} (hq : Lawful profile q) :
    SupportLadderRows.Lawful profile (extend hbound q) := by
  refine ⟨?_, ?_⟩
  · intro v
    unfold extend
    split_ifs
    · exact hq.1 _
    · rfl
  · intro c
    by_cases hc : 0 < SupportLadderRows.ceiling profile c
    · obtain ⟨g, σ, hg, hgv, hb, hm, hv, hr⟩ :=
        hq.2 (representative hbound c hc)
      refine ⟨g, σ, hg, hgv, hb, hm, hv, ?_⟩
      intro v
      by_cases hp : 0 < SupportLadderRows.ceiling profile v
      · have hs := row_congr (profile := profile)
          (representative_parent hbound c hc) (representative_ceiling hbound c hc)
          (representative_parent hbound v hp) (representative_ceiling hbound v hp)
        simpa only [extend, dite_eq_left hc, dite_eq_left hp, row, hs] using
          hr (representative hbound v hp)
      · have hz : SupportLadderRows.ceiling profile v = 0 := by omega
        simp only [extend, dite_eq_right hp, min_bot_left, column_zero c v hz, hb]
    · have hz : extend hbound q c = ⊥ := dite_eq_right hc
      simpa only [hz, min_bot_right] using
        (TransformsTo.to_bot (grade := fun _ : SupportLadderRows.Point H X Q => 1)
          (SupportLadderRows.row profile c))

/-- Equal columns give equality of their labels, using locality at both owners. -/
theorem full_eq_of_same_parent_ceiling
    {q : SupportLadderRows.Point H X Q → ExtOrd}
    (hq : SupportLadderRows.Lawful profile q)
    {c v : SupportLadderRows.Point H X Q}
    (hp : SupportLadderRows.parent c = SupportLadderRows.parent v)
    (ht : SupportLadderRows.ceiling profile c = SupportLadderRows.ceiling profile v) :
    q c = q v := by
  have hle (a b : SupportLadderRows.Point H X Q)
      (hab : SupportLadderRows.row profile a a = SupportLadderRows.row profile a b) :
      q a ≤ q b := by
    obtain ⟨g, σ, _, _, _, _, _, hr⟩ := hq.2 a
    have he := (hr b).trans ((congrArg (fun z => min (σ z) (g 1)) hab.symm).trans
      (hr a).symm)
    exact min_eq_right_iff.mp (by simpa only [min_self] using he)
  exact le_antisymm
    (hle c v (row_congr rfl rfl hp ht))
    (hle v c (row_congr rfl rfl hp.symm ht.symm))

theorem full_bot_of_zero_ceiling
    {q : SupportLadderRows.Point H X Q → ExtOrd}
    (hq : SupportLadderRows.Lawful profile q)
    (c : SupportLadderRows.Point H X Q)
    (hc : SupportLadderRows.ceiling profile c = 0) : q c = ⊥ := by
  obtain ⟨g, σ, _, _, hb, _, _, hr⟩ := hq.2 c
  simpa only [min_self, column_zero c c hc, hb, min_bot_left] using hr c

/-- Lawfulness forces every deleted coordinate, including zero-rank shadows. -/
theorem extend_restrict (hbound : ∀ a d, profile a d ≤ H)
    {q : SupportLadderRows.Point H X Q → ExtOrd}
    (hq : SupportLadderRows.Lawful profile q) :
    extend hbound (restrict q) = q := by
  funext v
  unfold extend
  split_ifs with hv
  · exact full_eq_of_same_parent_ceiling hq
      (representative_parent hbound v hv) (representative_ceiling hbound v hv)
  · exact (full_bot_of_zero_ceiling hq v (by omega)).symm

theorem lawful_extend_iff (hbound : ∀ a d, profile a d ≤ H)
    (q : Point H Q → ExtOrd) :
    SupportLadderRows.Lawful profile (extend hbound q) ↔ Lawful profile q := by
  constructor
  · intro h
    simpa only [restrict_extend] using Lawful.restrict h
  · exact extend_lawful hbound

/-- The equivalence retains every cap, not only the field readout. -/
theorem extend_cap (hbound : ∀ a d, profile a d ≤ H)
    (q : Point H Q → ExtOrd) (γ : ExtOrd) :
    extend hbound (fun v => min (q v) γ) = fun v => min (extend hbound q v) γ := by
  funext v
  unfold extend
  split_ifs <;> simp

theorem restrict_cap (q : SupportLadderRows.Point H X Q → ExtOrd) (γ : ExtOrd) :
    restrict (fun v => min (q v) γ) = fun v => min (restrict q v) γ := rfl

theorem full_cap_eq_iff (hbound : ∀ a d, profile a d ≤ H)
    {p q : SupportLadderRows.Point H X Q → ExtOrd}
    (hp : SupportLadderRows.Lawful profile p) (hq : SupportLadderRows.Lawful profile q)
    (γ : ExtOrd) :
    (∀ v, min (p v) γ = min (q v) γ) ↔
      ∀ v, min (restrict p v) γ = min (restrict q v) γ := by
  refine ⟨fun h v => h (toFull v), ?_⟩
  intro h v
  have he := congrArg (fun f => extend hbound f v) (funext h)
  rw [extend_cap, extend_cap, extend_restrict hbound hp, extend_restrict hbound hq] at he
  exact he

theorem row_coded (c v : Point H Q) : IsCodedLabel 1 (row profile c v) :=
  SupportLadderRows.row_coded _ _

theorem rows_lawful [Finite X] [Finite Q] (c : Point H Q) :
    Lawful profile (row profile c) :=
  Lawful.restrict (SupportLadderRows.rows_lawful (toFull c))

/-- Row extension restores the original row literally, not just up to lawfulness. -/
theorem extend_row [Finite X] [Finite Q] (hbound : ∀ a d, profile a d ≤ H)
    (c : Point H Q) :
    extend hbound (row profile c) = SupportLadderRows.row profile (toFull c) :=
  extend_restrict hbound (SupportLadderRows.rows_lawful (toFull c))

/-- No shadows, unused rungs, or zero-height exceptions are hidden in this equivalence. -/
noncomputable def lawfulEquiv (hbound : ∀ a d, profile a d ≤ H) :
    {q : Point H Q → ExtOrd // Lawful profile q} ≃
      {q : SupportLadderRows.Point H X Q → ExtOrd // SupportLadderRows.Lawful profile q} where
  toFun q := ⟨extend hbound q.1, extend_lawful hbound q.2⟩
  invFun q := ⟨restrict q.1, Lawful.restrict q.2⟩
  left_inv q := Subtype.ext (restrict_extend hbound q.1)
  right_inv q := Subtype.ext (extend_restrict hbound q.2)

/-- A scalar table on the actual rung-only carrier. -/
noncomputable def image (profile : Q → X → ℕ) (a : Q) (f : ℕ → ExtOrd)
    (v : Point H Q) : ExtOrd :=
  SupportLadderRows.image profile a f (toFull v)

theorem image_lawful [Finite X] [Finite Q] (a : Q) (f : ℕ → ExtOrd)
    (hf : Monotone f) (h0 : f 0 = ⊥) (hv : ∀ i, SelfVis 1 (f i))
    (hp : ∀ i, 0 < i → i ≤ H → f i ≠ ⊥) :
    Lawful (H := H) profile (image profile a f) :=
  Lawful.restrict (SupportLadderRows.image_lawful a f hf h0 hv hp)

/-- The existing long-rung shape theorem applies to the smaller table without
assuming bottom reflection or omitting any unused rank. -/
theorem lawful_iff_shape [Finite X] [Finite Q] [Nonempty Q]
    (hbound : ∀ a d, profile a d ≤ H) (hH : 0 < H) (q : Point H Q → ExtOrd) :
    Lawful profile q ↔ (∀ v, q v = ⊥) ∨
      ∃ a f, Monotone f ∧ f 0 = ⊥ ∧ (∀ i, SelfVis 1 (f i)) ∧
        (∀ i, 0 < i → i ≤ H → f i ≠ ⊥) ∧ ∀ v, q v = image profile a f v := by
  constructor
  · intro hq
    rcases (SupportLadderRows.lawful_iff_shape hbound hH _).mp
        (extend_lawful hbound hq) with hz | ⟨a, f, hf, h0, hv, hp, he⟩
    · exact Or.inl (fun v => (extend_toFull hbound q v).symm.trans (hz (toFull v)))
    · exact Or.inr ⟨a, f, hf, h0, hv, hp,
        fun v => (extend_toFull hbound q v).symm.trans (he (toFull v))⟩
  · rintro (hz | ⟨a, f, hf, h0, hv, hp, he⟩)
    · rw [funext hz]
      exact ⟨fun _ => selfVis_bot _, fun c => by
        simpa only [min_self] using
          (TransformsTo.to_bot (grade := fun _ : Point H Q => 1) (row profile c))⟩
    · rw [funext he]
      exact image_lawful a f hf h0 hv hp

/-- Numerical field readout uses the reconstructed duplicates, not new cells. -/
noncomputable def readout [Finite Q] (hbound : ∀ a d, profile a d ≤ H)
    (q : Point H Q → ExtOrd) (d : X) : ExtOrd :=
  SupportLadderRows.readout (extend hbound q) d

theorem readout_image [Finite X] [Finite Q] (hbound : ∀ a d, profile a d ≤ H)
    (a : Q) (f : ℕ → ExtOrd) (hf : Monotone f) (h0 : f 0 = ⊥)
    (hv : ∀ i, SelfVis 1 (f i)) (hp : ∀ i, 0 < i → i ≤ H → f i ≠ ⊥) (d : X) :
    readout hbound (image profile a f) d = f (profile a d) := by
  unfold readout
  change SupportLadderRows.readout
    (extend hbound (restrict (SupportLadderRows.image profile a f))) d = _
  rw [extend_restrict hbound (SupportLadderRows.image_lawful a f hf h0 hv hp)]
  exact SupportLadderRows.readout_image hbound a hf d

theorem row_readout [Finite X] [Finite Q] (hbound : ∀ a d, profile a d ≤ H)
    (c : Point H Q) (d : X) :
    readout hbound (row profile c) d =
      SupportLadderRows.source (c.2.val + 1) (profile c.1 d) := by
  rw [readout, extend_row hbound]
  exact SupportLadderRows.row_readout hbound (toFull c) d

end VaughtConjecture.Knight.RungOnlyLadder

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.SupportLadderBottomReflection
section _Consolidated_006

/-! # Derived finite bottom reflection on the support ladder (newapproach7 new17 §5)

The bounded support theorem that the mixed-extension argument of new17 consumes, proved on the
actual support-ladder rows (`SupportLadderRows`, the reviewer's lane): finite bottom reflection of
an arbitrary ambient's chart on the tracked source values, **derived** from the ladder's exact
lawful shape (`lawful_iff_shape`) rather than assumed.

* **Components.**  The bottom-pattern component of an anchor `a` is the set of ladder points at
  which its image is positive: `index profile a v ≠ 0` (`Component`).  The rank cut is positive
  exactly when two profiles agree at rank one, i.e. have the same field bottom pattern
  (`cut_pos_iff`); so components of agreeing anchors coincide (`component_iff_of_agree`) and
  components of disagreeing anchors are disjoint (`component_disjoint`).
* **Every nonzero lawful ladder section occupies one complete component**
  (`Lawful.support_component`): by `lawful_iff_shape` it is the image of one anchor under a scalar
  table positive at every rank `1 … H`, so its support is exactly that anchor's component — unused
  ranks and rank-zero shadows included.
* **Same component from a positive chart** (`Lawful.support_eq_of_chart`): let `p` be an
  **arbitrary** lawful ladder section (not synchronized, no receiving gate) and `τ` a map fixing
  `⊥` that reads the ladder row of a point `c` as `p` capped at a positive height `h`, with the
  row's own diagonal read as `h`.  The actual spare rung — the parent's leaf, which reads the
  same source ceiling as the diagonal (`row_parent`) — is then positive in `p`, so `p` is nonzero
  and occupies one complete component; that component meets the row's component at the spare
  rung, hence equals it.  (`Agree` of the two anchors at rank one: `agree_of_chart`.)
* **Finite bottom reflection** (`bottom_reflection`): consequently, for every ladder point —
  every rung, used or unused, and every shadow, present or future —
  `τ (row profile c v) = ⊥ ↔ row profile c v = ⊥`.  This is bottom reflection of `τ` on the
  finitely many tracked source values only, not a global property of `τ`.  An all-bottom field
  vector is covered (its rungs are still positive sources).  Zero height is handled separately
  (`bottom_of_height_bot`: every read is `⊥`).
* **The locality corollary** (`SharpWitnessComposition.map_respects_of_bottom_reflection`): a
  bounded map with finite bottom reflection on the values of a lawful section transports its
  lawfulness — every source-block bottom implication, including those of long rows, transfers
  through the same-pattern criterion — with no positive cap and no global bottom reflection.

Nothing here constructs a physical probe or asserts that the installed rows have these charts;
the chart equations are hypotheses.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-! ## The locality corollary -/

namespace SharpWitnessComposition

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {sem : Semantics D}
  {BJ : Finset ι × ℕ}

/-- **Lawfulness transports along a bounded map with finite bottom reflection**: if `ν` reflects
bottom on the values of a lawful section `r`, then `ν ∘ r` is lawful — the source-block bottom
law of `r` (long rows included) transfers by the same-pattern criterion. -/
theorem map_respects_of_bottom_reflection {r : D.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) {K : ℕ} {ν : ExtOrd → ExtOrd}
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K) (hν : BoundedMap K ν)
    (hbot : ∀ d, ν (r d) = ⊥ ↔ r d = ⊥) :
    RespectsSemanticsBelow sem BJ (fun d => ν (r d)) :=
  (map_respects_iff_rowBlockBottom hr hK hν).mpr
    (rowBlockBottom_of_same_pattern (rowBlockBottom_of_respects hr) hbot)

end SharpWitnessComposition

namespace SupportLadderRows

open FiniteProfileControllers

variable {X Q : Type*} {H : ℕ} {profile : Q → X → ℕ}

/-! ## Components -/

/-- The rank cut of two profiles is positive iff they agree at rank one (the same field bottom
pattern). -/
theorem cut_pos_iff (hH : 0 < H) (a b : X → ℕ) : 0 < cut H a b ↔ Agree a b 1 :=
  ⟨fun h => (agree_cut H a b).mono h, fun h => le_cut hH h⟩

theorem agree_symm {a b : X → ℕ} {k : ℕ} (h : Agree a b k) : Agree b a k :=
  fun d => (h d).symm

theorem agree_trans {a b c : X → ℕ} {k : ℕ} (h₁ : Agree a b k) (h₂ : Agree b c k) :
    Agree a c k := fun d => (h₁ d).trans (h₂ d)

/-- The bottom-pattern component of an anchor: the ladder points at which its image is positive.
-/
def Component (profile : Q → X → ℕ) (a : Q) (v : Point H X Q) : Prop := index profile a v ≠ 0

theorem component_iff (hH : 0 < H) (a : Q) (v : Point H X Q) :
    Component profile a v ↔
      Agree (profile a) (profile (parent v)) 1 ∧ ceiling profile v ≠ 0 := by
  unfold Component index
  rw [Ne, Nat.min_eq_zero_iff, not_or]
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨(cut_pos_iff hH _ _).mp (Nat.pos_of_ne_zero h1), h2⟩
  · rintro ⟨h1, h2⟩
    exact ⟨Nat.pos_iff_ne_zero.mp ((cut_pos_iff hH _ _).mpr h1), h2⟩

/-- Agreeing anchors have the same component. -/
theorem component_iff_of_agree (hH : 0 < H) {a b : Q} (h : Agree (profile a) (profile b) 1)
    (v : Point H X Q) : Component profile a v ↔ Component profile b v := by
  rw [component_iff hH, component_iff hH]
  exact and_congr_left fun _ =>
    ⟨fun ha => agree_trans (agree_symm h) ha, fun hb => agree_trans h hb⟩

/-- Disagreeing anchors have disjoint components. -/
theorem component_disjoint (hH : 0 < H) {a b : Q} (h : ¬ Agree (profile a) (profile b) 1)
    (v : Point H X Q) : ¬ (Component profile a v ∧ Component profile b v) := by
  rintro ⟨ha, hb⟩
  rw [component_iff hH] at ha hb
  exact h (agree_trans ha.1 (agree_symm hb.1))

/-- The image of an anchor under a positive scalar table is positive exactly on its component. -/
theorem image_ne_bot_iff (a : Q) {f : ℕ → ExtOrd} (h0 : f 0 = ⊥)
    (hp : ∀ i, 0 < i → i ≤ H → f i ≠ ⊥) (v : Point H X Q) :
    image profile a f v ≠ ⊥ ↔ Component profile a v := by
  unfold image Component
  constructor
  · intro hne hz
    rw [hz, h0] at hne
    exact hne rfl
  · intro hne
    exact hp _ (Nat.pos_of_ne_zero hne) (index_le a v)

/-- The leaf of an anchor lies in its own component. -/
theorem component_leaf (hH : 0 < H) (a : Q) : Component profile a (leaf (X := X) hH a) := by
  unfold Component
  rw [index_leaf, cut_refl]
  exact Nat.pos_iff_ne_zero.mp hH

/-! ## Every nonzero lawful section occupies one complete component -/

variable [Finite X] [Finite Q]

/-- **Every nonzero lawful ladder section occupies one complete bottom-pattern component.** -/
theorem Lawful.support_component [Nonempty Q] {q : Point H X Q → ExtOrd}
    (hq : Lawful profile q) (hbound : ∀ a d, profile a d ≤ H) (hH : 0 < H) :
    (∀ v, q v = ⊥) ∨ ∃ a : Q, ∀ v, q v ≠ ⊥ ↔ Component profile a v := by
  rcases (lawful_iff_shape hbound hH q).mp hq with hz | ⟨a, f, -, h0, -, hp, he⟩
  · exact Or.inl hz
  · refine Or.inr ⟨a, fun v => ?_⟩
    rw [he v]
    exact image_ne_bot_iff a h0 hp v

/-! ## The same component from a positive chart -/

section Chart

variable [Nonempty Q] (hbound : ∀ a d, profile a d ≤ H) (hH : 0 < H)
  {p : Point H X Q → ExtOrd} (hp : Lawful profile p) (c : Point H X Q)
  {τ : ExtOrd → ExtOrd} (hτ : τ ⊥ = ⊥) {h : ExtOrd} (hh : h ≠ ⊥)
  (hread : ∀ v, τ (row profile c v) = min (p v) h) (hdiag : τ (row profile c c) = h)

include hbound hH hp hτ hh hread hdiag

omit [Finite X] [Finite Q] [Nonempty Q] hp hτ in
/-- The actual spare rung — the parent's leaf, reading the source ceiling — is positive in the
ambient. -/
theorem spare_ne_bot : p (leaf hH (parent c)) ≠ ⊥ := by
  have h1 := hread (leaf hH (parent c))
  rw [row_parent hbound hH, hdiag] at h1
  intro hz
  rw [hz, min_bot_left] at h1
  exact hh h1

omit [Finite X] [Finite Q] [Nonempty Q] hbound hH hp hdiag in
/-- Outside the row's component the ambient is bottom. -/
theorem ambient_bot_of_not_component (v : Point H X Q) (hv : ¬ Component profile (parent c) v) :
    p v = ⊥ := by
  have hz : index profile (parent c) v = 0 := not_not.mp hv
  have h1 := hread v
  rw [row, hz, source_zero, hτ] at h1
  rcases min_eq_bot.mp h1.symm with h2 | h2
  · exact h2
  · exact absurd h2 hh

omit hτ in
/-- **The ambient and the source occupy the same component**: the ambient's support is exactly
the component of the row's anchor. -/
theorem Lawful.support_eq_of_chart (v : Point H X Q) :
    p v ≠ ⊥ ↔ Component profile (parent c) v := by
  rcases hp.support_component hbound hH with hz | ⟨b, hb⟩
  · exact absurd (hz _) (spare_ne_bot hbound hH c hh hread hdiag)
  -- the ambient's anchor agrees with the row's anchor at rank one
  have hleaf : Component profile b (leaf hH (parent c)) :=
    (hb _).mp (spare_ne_bot hbound hH c hh hread hdiag)
  have hagree : Agree (profile b) (profile (parent c)) 1 := by
    rw [component_iff hH] at hleaf
    exact hleaf.1
  rw [hb v]
  exact component_iff_of_agree hH hagree v

omit hτ in
/-- The rank-one agreement of the ambient's anchor with the row's anchor. -/
theorem agree_of_chart : ∃ b : Q, (∀ v, p v ≠ ⊥ ↔ Component profile b v) ∧
    Agree (profile b) (profile (parent c)) 1 := by
  rcases hp.support_component hbound hH with hz | ⟨b, hb⟩
  · exact absurd (hz _) (spare_ne_bot hbound hH c hh hread hdiag)
  refine ⟨b, hb, ?_⟩
  have hleaf : Component profile b (leaf hH (parent c)) :=
    (hb _).mp (spare_ne_bot hbound hH c hh hread hdiag)
  rw [component_iff hH] at hleaf
  exact hleaf.1

omit [Finite X] [Finite Q] [Nonempty Q] hbound hH hp hread in
/-- The row's own ceiling is positive (its diagonal reads the positive height). -/
theorem ceiling_ne_zero : ceiling profile c ≠ 0 := by
  intro h0
  have h1 := hdiag
  rw [row, index, h0, Nat.min_zero, source_zero, hτ] at h1
  exact hh h1.symm

/-- **Finite bottom reflection on the tracked source values**: at every ladder point, the chart
reads bottom exactly at the bottom sources. -/
theorem bottom_reflection (v : Point H X Q) :
    τ (row profile c v) = ⊥ ↔ row profile c v = ⊥ := by
  have hc0 := ceiling_ne_zero c hτ hh hdiag
  rw [hread v, row, source_bot_iff, Nat.min_eq_zero_iff, or_iff_left hc0]
  constructor
  · intro h1
    by_contra hne
    have hv : Component profile (parent c) v := hne
    have hpv : p v ≠ ⊥ := (Lawful.support_eq_of_chart hbound hH hp c hh hread hdiag v).mpr hv
    rcases min_eq_bot.mp h1 with h2 | h2
    · exact hpv h2
    · exact hh h2
  · intro h1
    have hv : ¬ Component profile (parent c) v := fun hv => hv h1
    rw [ambient_bot_of_not_component c hτ hh hread v hv, min_bot_left]

end Chart

/-! ## The image form: any positive scalar table -/

section Image

variable [Nonempty Q] (hbound : ∀ a d, profile a d ≤ H) (hH : 0 < H)
  {p : Point H X Q → ExtOrd} (hp : Lawful profile p) (a₀ : Q) {f : ℕ → ExtOrd} (h0 : f 0 = ⊥)
  (hf : ∀ i, 0 < i → i ≤ H → f i ≠ ⊥) {τ : ExtOrd → ExtOrd} {h : ExtOrd} (hh : h ≠ ⊥)
  (hread : ∀ v, τ (image profile a₀ f v) = min (p v) h) (hspare : τ (f H) = h)

include hbound hH hp h0 hf hh hread hspare

omit [Finite X] [Finite Q] [Nonempty Q] hbound hp h0 hf in
/-- The spare rung: the anchor's leaf reads the table's ceiling `f H`, hence the height. -/
theorem spare_ne_bot_image : p (leaf hH a₀) ≠ ⊥ := by
  have h1 := hread (leaf hH a₀)
  rw [image, index_leaf, cut_refl, hspare] at h1
  intro hz
  rw [hz, min_bot_left] at h1
  exact hh h1

omit h0 hf in
/-- **Same component**: the ambient's support is the anchor's component. -/
theorem support_eq_of_image_chart (v : Point H X Q) :
    p v ≠ ⊥ ↔ Component profile a₀ v := by
  rcases hp.support_component hbound hH with hz | ⟨b, hb⟩
  · exact absurd (hz _) (spare_ne_bot_image hH a₀ hh hread hspare)
  have hleaf : Component profile b (leaf hH a₀) :=
    (hb _).mp (spare_ne_bot_image hH a₀ hh hread hspare)
  rw [component_iff hH] at hleaf
  rw [hb v]
  exact component_iff_of_agree hH hleaf.1 v

/-- **Finite bottom reflection on the tracked values of any positive table.** -/
theorem bottom_reflection_image (v : Point H X Q) :
    τ (image profile a₀ f v) = ⊥ ↔ image profile a₀ f v = ⊥ := by
  rw [hread v]
  have hsup := support_eq_of_image_chart hbound hH hp a₀ hh hread hspare v
  have himg := image_ne_bot_iff (profile := profile) a₀ h0 hf v
  constructor
  · intro h1
    by_contra hne
    have hpv : p v ≠ ⊥ := hsup.mpr (himg.mp hne)
    rcases min_eq_bot.mp h1 with h2 | h2
    · exact hpv h2
    · exact hh h2
  · intro h1
    have hpv : p v = ⊥ := not_not.mp fun hne => (himg.mpr (hsup.mp hne)) h1
    rw [hpv, min_bot_left]

end Image

omit [Finite X] [Finite Q] in
/-- **Zero height** is handled separately: a chart reading the ladder row capped at `⊥` reads
`⊥` everywhere, whatever the ambient. -/
theorem bottom_of_height_bot {p : Point H X Q → ExtOrd} (c : Point H X Q)
    {τ : ExtOrd → ExtOrd} (hread : ∀ v, τ (row profile c v) = min (p v) ⊥) (v : Point H X Q) :
    τ (row profile c v) = ⊥ := by
  rw [hread v, min_bot_right]

end SupportLadderRows

end VaughtConjecture.Knight

end

end _Consolidated_006
