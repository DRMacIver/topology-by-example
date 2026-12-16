/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Knight.Part03
public import VaughtConjecture.Knight.Part05
public import VaughtConjecture.Knight.Part06
public import VaughtConjecture.Knight.Part07
public import VaughtConjecture.Knight.Part08
public import VaughtConjecture.Knight.Part10
public import VaughtConjecture.Knight.Part11
public import VaughtConjecture.Knight.Part15
public import VaughtConjecture.Knight.Part16

/-!
# `VaughtConjecture.Knight.Part17`

Consolidated from 25 module(s) to reduce build overhead.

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
  simp [source, SlotControllerFamily.value]

theorem source_bot_iff (i k : ℕ) : source i k = ⊥ ↔ k = 0 := by
  by_cases hk : k ≤ i
  · simp [source, hk, SlotControllerFamily.value, SeparatedGradeOne.band]
  · simp [source, hk, endpoint, show k ≠ 0 by omega]

theorem value_lt_endpoint {i k : ℕ} (hk : k ≤ i) :
    SlotControllerFamily.value k < endpoint i := by
  by_cases h0 : k = 0
  · simp [h0, SlotControllerFamily.value, endpoint]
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

-- Source: VaughtConjecture.Knight.SlotActiveCoverage
section _Consolidated_003

/-! # An ambient-active slot covering the complete prescribed base

Among the slots fitting the new old/fresh prescription, choose one nearest
the ambient's actual branch. If it were inactive, moving one step toward that
branch would still fit: below the cap all prescribed readings are pinned.
Thus the whole-face coverage test succeeds for every row-layer ambient.

This is not yet capped lifting: inactive auxiliary controller readings must
also be retained by a whole section, and that is not asserted here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.SlotActiveCoverage

open Transform Value ExtOrd FreshSourceSlots DonorSlotAssembly

variable {X : Type*} [Fintype X]

def Fits (E p : X → ExtOrd) (v : ExtOrd) (j : Fin (Fintype.card X + 1)) : Prop :=
  ∀ d, E d ≠ ⊥ → (rank E d < j.val → p d ≤ v) ∧ (j.val ≤ rank E d → v ≤ p d)

theorem exists_fits (E p : X → ExtOrd) (v : ExtOrd)
    (horder : ∀ d e, E d ≤ E e → p d ≤ p e) : ∃ j, Fits E p v j := by
  refine ⟨⟨chooseSlot E p v, Nat.lt_succ_of_le (chooseSlot_le E p v)⟩, ?_⟩
  intro d hd
  exact ⟨fun h => before_slot horder h, fun h => after_slot hd h⟩

theorem old_index (E : X → ExtOrd) (q : Fin (Fintype.card X + 1)) (d : X)
    (hd : E d ≠ ⊥) :
    SlotControllerFamily.index q (position E (old d)) = 2 * rank E d + 2 := by
  simp only [position, old, ite_eq_right hd, SlotControllerFamily.old,
    SlotControllerFamily.index]

/-- A nearest fitting slot is ambient-active whenever the prescription reaches
the cap. Every old occurrence and the fresh occurrence participate in agreement. -/
theorem exists_active_fits {E p : X → ExtOrd} {v γ : ExtOrd} {a : Occ X → ExtOrd}
    (ha : Joint E a) (horder : ∀ d e, E d ≤ E e → p d ≤ p e)
    (hcap : ∀ d : Option X, min (a (.inl d)) γ = min (FreeDiagonal.append p v d) γ)
    (hreaches : ∃ d : Option X, γ ≤ FreeDiagonal.append p v d) :
    ∃ j, Fits E p v j ∧ γ ≤ a (controller j) := by
  classical
  obtain ⟨q, f, hm, _, _, hf⟩ := ha.exists_shape
  let S := Finset.univ.filter (Fits E p v)
  have hS : S.Nonempty := by
    obtain ⟨j, hj⟩ := exists_fits E p v horder
    exact ⟨j, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hj⟩⟩
  obtain ⟨j, hjS, hjmin⟩ := Finset.exists_min_image S
    (fun j => (j.val - q.val) + (q.val - j.val)) hS
  have hj : Fits E p v j := (Finset.mem_filter.mp hjS).2
  refine ⟨j, hj, ?_⟩
  by_contra hn
  have hlow : a (controller j) < γ := not_le.mp hn
  rcases lt_trichotomy j q with hjq | heq | hqj
  · let k : Fin (Fintype.card X + 1) := ⟨j.val + 1, by have hq := q.isLt; omega⟩
    have hk : Fits E p v k := by
      intro d hd
      refine ⟨?_, fun h => (hj d hd).2 (by dsimp [k] at h; omega)⟩
      intro hdk
      by_cases hdj : rank E d < j.val
      · exact (hj d hd).1 hdj
      have hdj : rank E d = j.val := by dsimp [k] at hdk; omega
      have he : a (old d) = a (controller j) := by
        rw [hf (old d), hf (controller j), old_index E q d hd]
        simp only [controller, position, SlotControllerFamily.controller,
          SlotControllerFamily.index, SlotControllerFamily.cross,
          ite_eq_right (ne_of_gt hjq), ite_eq_left hjq, hdj]
      have hdf : a (old d) ≤ a fresh := by
        rw [hf (old d), hf fresh, old_index E q d hd]
        apply hm
        change 2 * rank E d + 2 ≤ 2 * q.val + 1
        have hval : j.val < q.val := hjq
        omega
      have hpfix : p d = a (old d) :=
        ((FullRowLifting.cap_eq_iff_profile _ _ _).mp (hcap (some d)).symm).1
          (he.trans_lt hlow)
      rw [hpfix]
      calc
        a (old d) = min (a (old d)) γ := (min_eq_left (he.trans_lt hlow).le).symm
        _ ≤ min (a fresh) γ := min_le_min_right _ hdf
        _ = min v γ := hcap none
        _ ≤ v := min_le_left _ _
    have hcloser := hjmin k (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hk⟩)
    have hval : j.val < q.val := hjq
    dsimp [k] at hcloser
    omega
  · subst j
    obtain ⟨d, hd⟩ := hreaches
    have hact : γ ≤ a (.inl d) := by
      have he := hcap d
      rw [min_eq_right hd] at he
      exact min_eq_right_iff.mp he
    have hdom : a (.inl d) ≤ a (controller q) := by
      rw [hf (.inl d), hf (controller q)]
      change f (SlotControllerFamily.index q (position E (.inl d))) ≤
        f (SlotControllerFamily.index q (SlotControllerFamily.controller q))
      rw [SlotControllerFamily.index_diagonal]
      exact hm (SlotControllerFamily.index_le_height q _)
    exact (not_le_of_gt hlow) (hact.trans hdom)
  · let k : Fin (Fintype.card X + 1) := ⟨j.val - 1, by have hj' := j.isLt; omega⟩
    have hk : Fits E p v k := by
      intro d hd
      refine ⟨fun h => (hj d hd).1 (by dsimp [k] at h; omega), ?_⟩
      intro hkd
      by_cases hjd : j.val ≤ rank E d
      · exact (hj d hd).2 hjd
      have hdj : rank E d = j.val - 1 := by dsimp [k] at hkd; omega
      have he : a fresh = a (controller j) := by
        rw [hf fresh, hf (controller j)]
        simp only [fresh, controller, position, SlotControllerFamily.fresh,
          SlotControllerFamily.controller,
          SlotControllerFamily.index, SlotControllerFamily.cross,
          ite_eq_right (ne_of_lt hqj), ite_eq_right (not_lt_of_gt hqj)]
      have hfd : a fresh ≤ a (old d) := by
        rw [hf fresh, hf (old d), old_index E q d hd]
        apply hm
        change 2 * q.val + 1 ≤ 2 * rank E d + 2
        have hval : q.val < j.val := hqj
        omega
      have hvfix : v = a fresh :=
        ((FullRowLifting.cap_eq_iff_profile _ _ _).mp (hcap none).symm).1
          (he.trans_lt hlow)
      rw [hvfix]
      calc
        a fresh = min (a fresh) γ := (min_eq_left (he.trans_lt hlow).le).symm
        _ ≤ min (a (old d)) γ := min_le_min_right _ hfd
        _ = min (p d) γ := hcap (some d)
        _ ≤ p d := min_le_left _ _
    have hcloser := hjmin k (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hk⟩)
    have hval : q.val < j.val := hqj
    dsimp [k] at hcloser
    omega

/-- Fitting has the literal faithful whole-face consequence, not merely
pairwise separation. The old bottom pattern remains explicit. -/
theorem fits_transforms {E p : X → ExtOrd} {v : ExtOrd}
    (j : Fin (Fintype.card X + 1)) (hj : Fits E p v j)
    (hp : ∀ d, SelfVis 1 (p d)) (hv : SelfVis 1 v)
    (horder : ∀ d e, E d ≤ E e → p d ≤ p e) (hbot : ∀ d, E d = ⊥ → p d = ⊥) :
    TransformsTo (fun _ : Option X => 1) (fun d => DonorSlotAssembly.row E j (.inl d))
      (FreeDiagonal.append p v) := by
  classical
  have hvisible : ∀ d : Option X, SelfVis 1 (FreeDiagonal.append p v d) := by
    rintro (_ | d)
    · exact hv
    · exact hp d
  have hb : ∀ d : Option X, blocks E j.val d = none → FreeDiagonal.append p v d = ⊥ := by
    rintro (_ | d) h
    · cases h
    · by_cases hd : E d = ⊥
      · exact hbot d hd
      · simp only [blocks, oldBlock, ite_eq_right hd, Option.some_ne_none] at h
  have ho : ∀ d e : Option X, source (blocks E j.val d) ≤ source (blocks E j.val e) →
      FreeDiagonal.append p v d ≤ FreeDiagonal.append p v e := by
    intro d e h
    cases d with
    | none =>
      cases e with
      | none => exact le_rfl
      | some e =>
        by_cases he : E e = ⊥
        · have hh : SeparatedGradeOne.band (2 * j.val + 1) ≤ ⊥ := by
            simpa only [blocks, oldBlock, ite_eq_left he, source] using h
          exact False.elim ((not_ofOrd_le_bot _) hh)
        · have hh : 2 * j.val + 1 ≤ 2 * rank E e + 2 := by
            apply (band_le_iff _ _).mp
            simpa only [blocks, oldBlock, ite_eq_right he, source] using h
          exact (hj e he).2 (by omega)
    | some d =>
      cases e with
      | none =>
        by_cases hd : E d = ⊥
        · change p d ≤ v
          rw [hbot d hd]
          exact bot_le
        · have hh : 2 * rank E d + 2 ≤ 2 * j.val + 1 := by
            apply (band_le_iff _ _).mp
            simpa only [blocks, oldBlock, ite_eq_right hd, source] using h
          exact (hj d hd).1 (by omega)
      | some e => exact horder d e ((oldSource_le_iff E d e).mp h)
  apply (decoder_witness (blocks E j.val) (FreeDiagonal.append p v) hvisible).transformsTo
  intro d
  rw [base_reading, gTop_of_le le_rfl, min_top_right]
  exact (decoder_read _ _ ho hb d).symm

/-- The entire old/fresh prescription is covered by one ambient-active row.
This proves the coverage acceptance test, not preservation of auxiliary caps. -/
theorem active_whole_face_coverage {E p : X → ExtOrd} {v γ : ExtOrd}
    {a : Occ X → ExtOrd} (ha : Joint E a)
    (hp : ∀ d, SelfVis 1 (p d)) (hv : SelfVis 1 v)
    (horder : ∀ d e, E d ≤ E e → p d ≤ p e) (hbot : ∀ d, E d = ⊥ → p d = ⊥)
    (hcap : ∀ d : Option X, min (a (.inl d)) γ = min (FreeDiagonal.append p v d) γ)
    (hreaches : ∃ d : Option X, γ ≤ FreeDiagonal.append p v d) :
    ∃ j, γ ≤ a (controller j) ∧
      TransformsTo (fun _ : Option X => 1) (fun d => DonorSlotAssembly.row E j (.inl d))
        (FreeDiagonal.append p v) := by
  obtain ⟨j, hj, hact⟩ := exists_active_fits ha horder hcap hreaches
  exact ⟨j, hact, fits_transforms j hj hp hv horder hbot⟩

end VaughtConjecture.Knight.SlotActiveCoverage

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.SlotCappedLifting
section _Consolidated_004

/-! # Original-cap lifting across the whole slot row layer

A fitting ambient-active slot orders the ambient's capped trace. The proved
least-order completion extends the prescribed old/fresh labels and retains
every auxiliary controller's cap. Joint lawfulness follows from the explicit
cross-readings. Bottom and top caps are included; the cap is never raised.

The protected old/fresh inventory is a boundary, not asserted to be a lower
domain of an assembled scheme. Proper mixed scopes and their rows remain absent.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.SlotCappedLifting

open Transform Value ExtOrd DonorSlotAssembly SlotActiveCoverage FullRowLifting

variable {X : Type*} [Fintype X]

private theorem transform_order {Y : Type*} {s t : Y → ExtOrd}
    (h : TransformsTo (fun _ : Y => 1) s t) (d e : Y) (hde : s d ≤ s e) : t d ≤ t e := by
  obtain ⟨g, σ, _, _, _, hm, _, hr⟩ := h
  rw [hr d, hr e]
  exact min_le_min_right _ (hm hde)

private theorem transform_bottom {Y : Type*} {s t : Y → ExtOrd}
    (h : TransformsTo (fun _ : Y => 1) s t) (d : Y) (hd : s d = ⊥) : t d = ⊥ := by
  obtain ⟨g, σ, _, _, hb, _, _, hr⟩ := h
  rw [hr d, hd, hb, min_bot_left]

/-- All old and fresh outputs remain literal and every ambient auxiliary cap
is preserved, from an arbitrary jointly lawful ambient of the row layer. -/
theorem lift {E p : X → ExtOrd} {v γ : ExtOrd} {a : Occ X → ExtOrd}
    (ha : Joint E a) (hp : ∀ d, SelfVis 1 (p d)) (hv : SelfVis 1 v) (hγ : SelfVis 1 γ)
    (horder : ∀ d e, E d ≤ E e → p d ≤ p e) (hbot : ∀ d, E d = ⊥ → p d = ⊥)
    (hag : ∀ d : Option X, min (a (.inl d)) γ = min (FreeDiagonal.append p v d) γ) :
    ∃ r : Occ X → ExtOrd, Joint E r ∧ (∀ d, min (r d) γ = min (a d) γ) ∧
      ∀ d : Option X, r (.inl d) = FreeDiagonal.append p v d := by
  classical
  by_cases hreach : ∃ d : Option X, γ ≤ FreeDiagonal.append p v d
  swap
  · refine ⟨a, ha, fun _ => rfl, ?_⟩
    intro d
    have hd : FreeDiagonal.append p v d < γ := lt_of_not_ge (fun h => hreach ⟨d, h⟩)
    exact ((cap_eq_iff_profile _ _ _).mp (hag d)).1 hd
  obtain ⟨j, hact, hface⟩ := active_whole_face_coverage ha hp hv horder hbot hag hreach
  let q : Occ X → ExtOrd := fun d => min (a d) γ
  have htrace : TransformsTo (fun _ : Occ X => 1) (row E j) q := by
    have ht := (ha.2.1 j).cap (fun _ => le_rfl) hγ
    have he : ∀ d, min (min (a d) (a (controller j))) γ = min (a d) γ := by
      intro d
      rw [min_assoc, min_eq_right hact]
    simpa only [he] using ht
  have hpvis : ∀ d : Option X, SelfVis 1 (FreeDiagonal.append p v d) := by
    rintro (_ | d)
    · exact hv
    · exact hp d
  have hqvis : ∀ d, SelfVis 1 (q d) := fun d => selfVis_min (ha.1 d) hγ
  have hcheck : Propagation.Check (row E j) Sum.inl (FreeDiagonal.append p v) q γ :=
    Propagation.check_of_compatible_order (transform_order hface) (transform_order htrace)
      (transform_bottom hface) (transform_bottom htrace)
      (fun d => by simpa only [q, min_assoc, min_self] using hag d)
  let r := Propagation.close (row E j) Sum.inl (FreeDiagonal.append p v) q γ
  have hrvis : ∀ d, SelfVis 1 (r d) :=
    Propagation.close_visible (row E j) Sum.inl hpvis hqvis hγ
  refine ⟨r, ordered_joint E j r hrvis hcheck.2.2
    (fun _ _ h => Propagation.close_order _ _ _ _ _ h), ?_, ?_⟩
  · intro d
    have hh : min (r d) γ = min (q d) γ := by
      apply (cap_eq_iff_profile _ _ _).mpr
      constructor
      · intro hd
        apply le_antisymm (hcheck.1 d hd)
        have hl := Propagation.cap_le_close (row E j) Sum.inl (FreeDiagonal.append p v) q γ d
        rwa [min_eq_left hd.le] at hl
      · intro hd
        have hl := Propagation.cap_le_close (row E j) Sum.inl (FreeDiagonal.append p v) q γ d
        rwa [min_eq_right hd] at hl
    simpa only [q, min_assoc, min_self] using hh
  · intro d
    exact le_antisymm (hcheck.2.1 d)
      (Propagation.prescribed_le_close (row E j) Sum.inl (FreeDiagonal.append p v) q γ d)

section ActualDonor

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {o : Cell D} [Fintype (D.below (D.cell o))]

/-- The source-order and bottom conditions come from actual old lawfulness
at a unique grade-one donor, not from a restriction on the prescribed labels. -/
theorem lawful_lift {p : D.below (D.cell o) → ExtOrd} {v γ : ExtOrd}
    {a : Occ (D.below (D.cell o)) → ExtOrd}
    (ha : Joint (sem.E o) a) (hp : RespectsSemanticsBelow sem (D.cell o) p)
    (hu : DonorSourceRefinement.UniqueAt o) (ho : D.grade o = 1)
    (hv : SelfVis 1 v) (hγ : SelfVis 1 γ)
    (hag : ∀ d : Option (D.below (D.cell o)),
      min (a (.inl d)) γ = min (FreeDiagonal.append p v d) γ) :
    ∃ r : Occ (D.below (D.cell o)) → ExtOrd, Joint (sem.E o) r ∧
      (∀ d, min (r d) γ = min (a d) γ) ∧
      ∀ d : Option (D.below (D.cell o)), r (.inl d) = FreeDiagonal.append p v d := by
  apply lift ha
  · intro d
    simpa only [DonorFreshSlots.grade_one ho d] using (hp.orderly d).symm
  · exact hv
  · exact hγ
  · exact DonorFreshSlots.lawful_order hp hu ho
  · exact DonorFreshSlots.lawful_bottom hp hu ho
  · exact hag

end ActualDonor

end VaughtConjecture.Knight.SlotCappedLifting

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.SourcePrefixAmbient
section _Consolidated_005

/-! # The actual capped ambient of a common-prefix layer

Extract one active source row from an arbitrary lawful full-target ambient.
The existing grade-chart theorem supplies its actual locality witness; clipping
that witness reads every occurrence at the original cap, not merely the top
grade or the original boundary. This is Plan 29's ambient receipt, not a
replacement-section or prescribed-owner alignment theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.SourcePrefixAmbient

open Transform Value ExtOrd SourcePrefixLayer
noncomputable section

variable {ι X : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {k : ℕ}
variable (F : Data D k X)

def occurrence (d : Cell D) : D.below (A, k) :=
  ⟨d, D.isPlan.subset_of_mem (D.scope_mem_plan d), F.max_grade d⟩

theorem exists_active_source (seed : Controller D k)
    {q : D.below (A, k) → ExtOrd} (hq : RespectsSemanticsBelow F.rows (A, k) q)
    (d : D.below (A, k)) (hd : D.grade d.1 = k)
    {γ : ExtOrd} (hγ : SelfVis k γ) (hactive : γ ≤ q d) :
    ∃ (a : Controller D k) (τ : ExtOrd → ExtOrd),
      γ ≤ q (occurrence F a.1) ∧ Witness (gTop k) τ ∧
      (∀ x, τ x ≤ γ) ∧ τ F.ceiling = γ ∧
      (∀ x : D.below (A, k), τ (F.profile a x.1) = min (q x) γ) := by
  obtain ⟨C⟩ := AmbientGradeCharts.exists_chart hq
    ⟨occurrence F seed.1, seed.2⟩
  have hc : γ ≤ q C.owner := hactive.trans (C.dominates d hd)
  let a : Controller D k := ⟨C.owner.1, C.index⟩
  let τ : ExtOrd → ExtOrd := fun x => min (C.shift x) γ
  have hread (x : D.below (A, k)) : τ (F.profile a x.1) = min (q x) γ := by
    have he := F.row_new a (C.occurrence x (F.max_grade x.1))
    change min (C.shift (F.profile a x.1)) γ = _
    exact (congrArg (fun z => min (C.shift z) γ) he.symm).trans
      (C.read_under_cap hc x (F.max_grade x.1))
  refine ⟨a, τ, hc, FreeDiagonal.clip_witness C.witness hγ,
    fun _ => min_le_right _ _, ?_, hread⟩
  have he := hread C.owner
  rw [F.profile_diagonal a] at he
  exact he.trans (min_eq_right hc)

/-- The first grid cut reaching the output cap is constructed from the finite
grid. Minimality is only among GRID cuts; unused points inside a strip need not
lie strictly below the output cap. -/
theorem exists_first_cut {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop k) τ)
    {γ : ExtOrd} (hb : γ ≠ ⊥) (hbound : ∀ x, τ x ≤ γ) (hC : τ F.ceiling = γ) :
    ∃ h : ExtOrd, h ∈ F.grid ∧ SelfVis k h ∧ ⊥ < h ∧ h ≤ F.ceiling ∧
      τ h = γ ∧ ∀ z ∈ F.grid, z < h → τ z < γ := by
  classical
  let S := F.grid.filter (fun h => γ ≤ τ h)
  have hne : S.Nonempty := ⟨F.ceiling, Finset.mem_filter.mpr
    ⟨F.ceiling_mem, hC.ge⟩⟩
  let h := S.min' hne
  have hm : h ∈ S := Finset.min'_mem S hne
  have hG : h ∈ F.grid := (Finset.mem_filter.mp hm).1
  have he : τ h = γ := le_antisymm (hbound h) (Finset.mem_filter.mp hm).2
  refine ⟨h, hG, F.grid_visible h hG, ?_, F.grid_bound h hG, he, ?_⟩
  · apply bot_lt_iff_ne_bot.mpr
    intro hz
    exact hb (he.symm.trans (hz ▸ hτ.bot))
  · intro z hz hzh
    by_contra hn
    have hzS : z ∈ S := Finset.mem_filter.mpr ⟨hz, le_of_not_gt hn⟩
    exact (not_le_of_gt hzh) (Finset.min'_le S z hzS)

end
end VaughtConjecture.Knight.SourcePrefixAmbient

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.StableAnchor
section _Consolidated_006

/-! # A finite stable top value is an anchor at infinity; hollow models have stable identity

The reviewer's notes4 (`same_stage_top.md` §7, 2026-09-18), formalized against the **literal**
definitions `IsInfinityAnchor` / `IsHollow` of `Knight/Terminal.lean`.

**Theorem** (`isInfinityAnchor_of_stable`).  An actual ordinary-`⊤` occurrence `Xi` of a
realized type with stable value `α + j` is an anchor at infinity at threshold `j + 1`; the
defining source inequality is **strict already at owner grade `j + 1`** (the definition asks
for strictness only above the threshold).  Proof: in any actual extension, at any `⊤`-labelled
owner `Θ` of grade `N ≥ j + 1` above `Xi`, the stable labelling is lawful on the unchanged
rows (`stableLiftRespects`), retains the value `α + j` at `Xi` (`stableValue_mapCell`), and
reads every `⊤`-labelled cell at least `α + grade`, so the stable owner cap `s(Θ) ≥ α + N` lies
**strictly above** `α + j` and the exact capped shifter of the stable locality at `Θ`
(`exists_exact_capped_shifter`) reads the source of `Xi` exactly as `α + j`; commutation with
replacement through `N` then pins that source to `ξ + j` for a block start `ξ` decoding to `α`
(`source_pinned`).  Every `⊤`-labelled `Σ` below `Θ` has stable capped reading above `α`, hence
source above `ξ`, hence replacement at `(j+1, j+1)` above `ξ + j` (`evr_succ_gt_of_gt_limit`).
Two independent stable localities on the original rows; no transformation from ordinary to
stable labels, and no assertion that the stable lift is a model.

**Corollary** (`stableValue_eq_label_of_hollow`).  In a hollow model every actual stable label
equals its ordinary label: non-`⊤` labels are already stable, and a `⊤` label with a finite
stable value `α + j` would supply an anchor.

**Caveats, kept literal.**  This is the repository's `IsHollow` — no anchor at *any* threshold
— not a repaired reading of the paper; the documented finite-characteristic vacuity of anchors
above a bounded characteristic arity is untouched.  Nothing here needs full-arity top covers.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower StageType KnightRealization Value ExtOrd Transform

/-! ## Scalar lemmas -/

/-- **Source pinning.**  A bottom-preserving map commuting with replacement through `N` that
sends `x` to `α + j` (`α` a limit, `j < N`) sees `x = ξ + j` for a block start `ξ` that it sends
to `α`. -/
theorem source_pinned {τ : ExtOrd → ExtOrd} (hbot : τ ⊥ = ⊥) {N j : ℕ} (hjN : j < N)
    (hcomm : ∀ x k i, k ≤ N → i ≤ k →
      τ (extVisibilityReplace x k i) = extVisibilityReplace (τ x) k i)
    {α : Ordinal.{0}} (hα : limitPart α = α) {x : ExtOrd} (hτx : τ x = ofOrd (α + j)) :
    ∃ ξ : Ordinal.{0}, limitPart ξ = ξ ∧ x = ofOrd (ξ + j) ∧ τ (ofOrd ξ) = ofOrd α := by
  have hevr : ∀ k, k ≤ N → extVisibilityReplace (ofOrd (α + j)) N k = ofOrd (α + k) := by
    intro k _
    rw [extVisibilityReplace_of_finitePart_lt (by
      rw [finitePart_limitPart_add_nat' hα]; exact hjN), limitPart_add_nat_of_limitPart_eq hα]
  rcases ExtOrd.cases x with rfl | rfl | ⟨ξ', rfl⟩
  · rw [hbot] at hτx; exact absurd hτx.symm (ofOrd_ne_bot _)
  · exfalso
    have h := hcomm ⊤ N N le_rfl le_rfl
    rw [extVisibilityReplace_top, hτx, hevr N le_rfl, ofOrd_inj] at h
    exact hjN.ne (Nat.cast_injective (add_left_cancel h))
  · by_cases hfp : N ≤ finitePart ξ'
    · exfalso
      have h := hcomm (ofOrd ξ') N N le_rfl le_rfl
      rw [extVisibilityReplace_of_le_finitePart hfp, hτx, hevr N le_rfl, ofOrd_inj] at h
      exact hjN.ne (Nat.cast_injective (add_left_cancel h))
    · have hfp' := not_le.mp hfp
      have hk : ∀ k, k ≤ N → τ (ofOrd (limitPart ξ' + k)) = ofOrd (α + k) := by
        intro k hk
        have h := hcomm (ofOrd ξ') N k le_rfl hk
        rwa [extVisibilityReplace_of_finitePart_lt hfp', hτx, hevr k hk] at h
      have hj : finitePart ξ' = j := by
        have h := hk (finitePart ξ') hfp'.le
        rw [limitPart_add_finitePart, hτx, ofOrd_inj] at h
        exact (Nat.cast_injective (add_left_cancel h)).symm
      refine ⟨limitPart ξ', limitPart_idem ξ', ?_, ?_⟩
      · rw [← hj, limitPart_add_finitePart]
      · have h := hk 0 (Nat.zero_le _)
        rwa [Nat.cast_zero, add_zero, add_zero] at h

/-- **Replacement above a block start**: for `y` strictly above the limit `ξ`, its replacement
at `(j+1, j+1)` is strictly above `ξ + j`. -/
theorem evr_succ_gt_of_gt_limit {ξ : Ordinal.{0}} (hξ : limitPart ξ = ξ) {y : ExtOrd}
    (hy : ofOrd ξ < y) (j : ℕ) :
    ofOrd (ξ + j) < extVisibilityReplace y (j + 1) (j + 1) := by
  have hstep : ξ + (j : Ordinal.{0}) < ξ + ((j + 1 : ℕ) : Ordinal.{0}) :=
    add_lt_add_right (Nat.cast_lt.mpr (Nat.lt_succ_self j)) _
  rcases ExtOrd.cases y with rfl | rfl | ⟨η, rfl⟩
  · exact absurd hy not_lt_bot
  · rw [extVisibilityReplace_top]; exact ofOrd_lt_top _
  · rw [ofOrd_lt_ofOrd] at hy
    have hl : ξ ≤ limitPart η := by
      have := limitPart_mono hy.le
      rwa [hξ] at this
    by_cases hfp : j + 1 ≤ finitePart η
    · rw [extVisibilityReplace_of_le_finitePart hfp]
      apply ofOrd_lt_ofOrd.mpr
      calc ξ + (j : Ordinal.{0}) < ξ + ((j + 1 : ℕ) : Ordinal.{0}) := hstep
        _ ≤ limitPart η + ((j + 1 : ℕ) : Ordinal.{0}) := add_le_add_left hl _
        _ ≤ limitPart η + (finitePart η : Ordinal.{0}) := add_le_add_right (Nat.cast_le.mpr hfp) _
        _ = η := limitPart_add_finitePart η
    · rw [extVisibilityReplace_of_finitePart_lt (not_le.mp hfp)]
      apply ofOrd_lt_ofOrd.mpr
      calc ξ + (j : Ordinal.{0}) < ξ + ((j + 1 : ℕ) : Ordinal.{0}) := hstep
        _ ≤ limitPart η + ((j + 1 : ℕ) : Ordinal.{0}) := add_le_add_left hl _

/-! ## The anchor -/

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M}

/-- **A finite stable top value is an anchor at infinity** at threshold `j + 1`, with the
source inequality strict already at owner grade `j + 1`. -/
theorem isInfinityAnchor_of_stable (hM : R.IsModel) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) {Xi : Cell p.scheme.scheme} (hXi : p.label Xi = ⊤) {j : ℕ}
    (hs : R.stableValue t p Xi = ofOrd (α.1 + j)) : R.IsInfinityAnchor t p Xi (j + 1) := by
  refine ⟨hXi, ?_⟩
  intro m s f q hfs hq hpq Θ hΘgr hΘtop Sig hSig hXi'
  suffices hlt : q.scheme.rows.E Θ ⟨mapCell hpq Xi, hXi'⟩ <
      extVisibilityReplace (q.scheme.rows.E Θ Sig) (j + 1) (j + 1) from ⟨hlt.le, fun _ => hlt⟩
  -- the stable labelling of the extension
  have hσr : RespectsSemantics q.scheme.rows (fun d => R.stableValue s q d) :=
    stableLiftRespects hM hq
  have hσa : R.stableValue s q (mapCell hpq Xi) = ofOrd (α.1 + j) := by
    rw [stableValue_mapCell hM.consistent hM.covering hpt hq hfs hpq Xi, hs]
  have hjN : j < q.scheme.scheme.grade Θ := hΘgr
  have hσΘ : ofOrd (α.1 + q.scheme.scheme.grade Θ) ≤ R.stableValue s q Θ :=
    stable_ge_of_top hM hq hΘtop
  have hσS : ofOrd (α.1 + q.scheme.scheme.grade Sig.1) ≤ R.stableValue s q Sig.1 :=
    stable_ge_of_top hM hq hSig
  have hαjΘ : ofOrd (α.1 + j) ≤ R.stableValue s q Θ := (stage_add_lt hjN).le.trans hσΘ
  -- the exact capped shifter of the stable locality at `Θ`
  have hvis : SelfVis (q.scheme.scheme.grade Θ) (R.stableValue s q Θ) := (hσr.orderly Θ).symm
  obtain ⟨τ, hbot, hmono, hread, hcomm, -⟩ := exists_exact_capped_shifter
    (D := q.scheme.scheme.below (q.scheme.scheme.cell Θ))
    (grade := fun d => q.scheme.scheme.grade d.1) (p := fun d => R.stableValue s q d.1)
    (c := ⟨Θ, GradedLe.refl _⟩) (fun d => d.2.2) hvis (hσr.locality Θ)
  have hτa : τ (q.scheme.rows.E Θ ⟨mapCell hpq Xi, hXi'⟩) = ofOrd (α.1 + j) := by
    have h := hread ⟨mapCell hpq Xi, hXi'⟩
    change τ _ = min (R.stableValue s q (mapCell hpq Xi)) (R.stableValue s q Θ) at h
    rwa [hσa, min_eq_left hαjΘ] at h
  have hτS : ofOrd (α.1 + ((1 : ℕ) : Ordinal.{0})) ≤ τ (q.scheme.rows.E Θ Sig) := by
    have h := hread Sig
    change τ _ = min (R.stableValue s q Sig.1) (R.stableValue s q Θ) at h
    rw [h]
    refine le_min ?_ ?_
    · exact (ofOrd_le_ofOrd.mpr (add_le_add_right
        (Nat.cast_le.mpr (q.scheme.scheme.grade_pos Sig.1)) _)).trans hσS
    · exact (ofOrd_le_ofOrd.mpr (add_le_add_right
        (Nat.cast_le.mpr (q.scheme.scheme.grade_pos Θ)) _)).trans hσΘ
  -- pin the source of `Xi`
  obtain ⟨ξ, hξ, hEa, hτξ⟩ := source_pinned hbot hjN hcomm limitPart_stage hτa
  -- the source of `Σ` lies strictly above `ξ`
  have hSξ : ofOrd ξ < q.scheme.rows.E Θ Sig := by
    by_contra hle
    have h := hmono (not_lt.mp hle)
    rw [hτξ] at h
    have h1 : ofOrd (α.1 + ((1 : ℕ) : Ordinal.{0})) ≤ ofOrd α.1 := hτS.trans h
    rw [ofOrd_le_ofOrd] at h1
    exact absurd h1 (not_le.mpr (lt_add_of_pos_right _ (by norm_num)))
  rw [hEa]
  exact evr_succ_gt_of_gt_limit hξ hSξ j

/-! ## Hollow models -/

/-- **Stable identity in hollow models**: every actual stable label equals its ordinary label.
The literal `IsHollow` (no anchor at any threshold) is used; the finite-characteristic vacuity
of anchors above a bounded characteristic arity is not repaired here. -/
theorem stableValue_eq_label_of_hollow (hM : R.IsModel) (hh : R.IsHollow) {n : ℕ}
    {t : Fin n ↪ M} {p : S α.1 n} (hpt : R.eval t = some p) (Xi : Cell p.scheme.scheme) :
    R.stableValue t p Xi = p.label Xi := by
  by_cases htop : p.label Xi = ⊤
  · rcases R.hasStableValue_stableValue t p Xi with ⟨hlt, -⟩ | ⟨heq, -⟩
    · exfalso
      have hge := le_stableValue_of_top (R := R) hpt htop
      obtain ⟨j, hj⟩ := exists_nat_of_band hge hlt
      exact hh ⟨n, t, p, hpt, Xi, j + 1, isInfinityAnchor_of_stable hM hpt htop hj⟩
    · rw [heq, htop]
  · exact stableValue_of_ne_top hM.consistent hM.covering hpt htop

end VaughtConjecture.Knight

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.AnchorStable
section _Consolidated_007

/-! # Anchors at infinity are exactly the finite stable top values

The reviewer's notes16 §2 (2026-09-19), completing `Knight/StableAnchor.lean`
(`isInfinityAnchor_of_stable`: a finite stable top value is an anchor at threshold `j + 1`)
with the converse and the resulting equivalences.

* **The band forced by an anchor** (`someProvisionalValue_lt_of_anchor`): in a cover whose top
  grade exceeds the threshold `K'`, the strict anchor clause at the cover's full-scope top owner,
  taken against the anchor itself as the top source, gives `E(Θ)(∞̃) < R_{K',K'}(E(Θ)(∞̃))`, so
  the source has finite part `j < K'`; the cap clause fails (the cap inequality at the top grade
  would contradict the strict clause, replacement at a larger grade being larger), and the band
  is at most `j`.  Hence the provisional value is `α + j` with `j < K'`
  (`someProvisionalValue_le_of_anchor` in every cover).
* **Stabilization from a uniform bound** (`exists_stabilizesTo_of_bounded`): if the provisional
  values of a top cell are bounded by `α + K` on every cover, the greatest attained offset
  stabilizes — the ratchet only allows a value to stay or to jump above `α + K^y`, and the
  greatest offset is attained at a cover `y` whose `α + K^y` dominates it.
* **Anchor ⇒ finite stable value** (`exists_stableValue_of_anchor`,
  `stableValue_le_of_anchor`), and the equivalences `hasInfinityAnchor_iff_exists_finite_stable`
  and `isHollow_iff_stable_identity` (hollowness is exactly stable-label fixedness; the forward
  direction is `stableValue_eq_label_of_hollow`).
* **The sharp threshold, under top-grade growth only** (`lt_of_anchor_of_growth`,
  `isLeast_anchor_threshold`): with `HasTopGradeGrowth`, an anchor at `K'` with stable value
  `α + j` has `j < K'`, so `j + 1` is the least threshold.  This is stated separately from the
  equivalence: at finite characteristic arity, thresholds above the characteristic are vacuous
  (`isInfinityAnchor_succ_of_label_top`), and the sharp calculation does not hold there.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower StageType KnightRealization Value ExtOrd Transform

/-! ## Replacement at a larger grade is larger -/

theorem evr_self_le_evr_self (x : ExtOrd) {k k' : ℕ} (h : k ≤ k') :
    extVisibilityReplace x k k ≤ extVisibilityReplace x k' k' := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rw [extVisibilityReplace_bot, extVisibilityReplace_bot]
  · rw [extVisibilityReplace_top, extVisibilityReplace_top]
  · by_cases h' : k' ≤ finitePart a
    · rw [extVisibilityReplace_of_le_finitePart h',
        extVisibilityReplace_of_le_finitePart (h.trans h')]
    · have h'' := not_le.mp h'
      rw [extVisibilityReplace_of_finitePart_lt h'']
      by_cases hk : k ≤ finitePart a
      · rw [extVisibilityReplace_of_le_finitePart hk, ofOrd_le_ofOrd]
        conv_lhs => rw [← limitPart_add_finitePart a]
        exact add_le_add_right (Nat.cast_le.mpr h''.le) _
      · rw [extVisibilityReplace_of_finitePart_lt (not_le.mp hk), ofOrd_le_ofOrd]
        exact add_le_add_right (Nat.cast_le.mpr h) _

/-- A value strictly below its own replacement is a proper value with finite part below the
grade. -/
theorem exists_finitePart_lt_of_lt_evr {x : ExtOrd} {k : ℕ}
    (h : x < extVisibilityReplace x k k) : ∃ a : Ordinal.{0}, x = ofOrd a ∧ finitePart a < k := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rw [extVisibilityReplace_bot] at h; exact absurd h (lt_irrefl _)
  · rw [extVisibilityReplace_top] at h; exact absurd h (lt_irrefl _)
  · refine ⟨a, rfl, ?_⟩
    by_contra hk
    rw [extVisibilityReplace_of_le_finitePart (not_lt.mp hk)] at h
    exact lt_irrefl _ h

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M}

/-! ## The band forced by an anchor -/

/-- **In a cover whose top grade exceeds the threshold, an anchor reads a band below the
threshold.** -/
theorem someProvisionalValue_lt_of_anchor {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    {Xi : Cell p.scheme.scheme} {K' : ℕ} (h : R.IsInfinityAnchor t p Xi K') {m : ℕ}
    {s : Fin m ↪ M} {f : Fin n ↪ Fin m} {q : S α.1 m} (hfs : f.trans s = t)
    (hq : R.eval s = some q) (hpq : typeMap f q = some p) (hN : K' < q.topGrade) :
    ∃ j < K', q.someProvisionalValue (mapCell hpq Xi) = ofOrd (α.1 + j) := by
  classical
  set Xi' := mapCell hpq Xi with hXi'def
  have htop' : q.label Xi' = ⊤ := by rw [hXi'def, label_mapCell]; exact h.1
  obtain ⟨Θ, hsc, hgr, hΘ⟩ := exists_topCell_of_topGrade_pos q (lt_of_le_of_lt (Nat.zero_le _) hN)
  have hXiΘ : GradedLe (q.scheme.scheme.cell Xi') (q.scheme.scheme.cell Θ) := by
    refine ⟨?_, ?_⟩
    · change q.scheme.scheme.scope Xi' ⊆ q.scheme.scheme.scope Θ
      rw [hsc]; exact Finset.subset_univ _
    · change q.scheme.scheme.grade Xi' ≤ q.scheme.scheme.grade Θ
      rw [hgr]
      exact le_csSup (topGrades_bddAbove q) (grade_mem_topGrades htop')
  -- the strict anchor clause against the anchor itself
  have hstrict := (h.2 s f q hfs hq hpq Θ (by rw [hgr]; exact hN.le) hΘ ⟨Xi', hXiΘ⟩ htop' hXiΘ).2
    (by rw [hgr]; exact hN)
  obtain ⟨a, ha, hfp⟩ := exists_finitePart_lt_of_lt_evr hstrict
  -- the cap clause fails
  have hcap : ¬ q.ProvisionalCap Xi' := by
    rintro ⟨Θ', hXi'', Sig', hsc', hgr', hΘ', hSig', hle⟩
    have hst := (h.2 s f q hfs hq hpq Θ' (by rw [hgr']; exact hN.le) hΘ' Sig' hSig' hXi'').2
      (by rw [hgr']; exact hN)
    have h1 := hst.trans_le (evr_self_le_evr_self _ hN.le)
    exact lt_irrefl _ (h1.trans_le hle)
  -- the band at the finite part
  have hband : q.ProvisionalBand Xi' (finitePart a) := by
    refine ⟨Θ, hXiΘ, hsc, hgr, hΘ, ?_⟩
    rw [ha, extVisibilityReplace_of_finitePart_lt (hfp.trans hN), limitPart_add_finitePart]
  have hex : ∃ i, q.ProvisionalBand Xi' i := ⟨_, hband⟩
  refine ⟨Nat.find hex, lt_of_le_of_lt (Nat.find_le hband) hfp, ?_⟩
  unfold someProvisionalValue
  rw [ite_eq_left htop', ite_eq_right hcap, dite_eq_left hex]

/-- **The provisional value of an anchor is at most `α + K'` in every cover.** -/
theorem someProvisionalValue_le_of_anchor {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    {Xi : Cell p.scheme.scheme} {K' : ℕ} (h : R.IsInfinityAnchor t p Xi K') {m : ℕ}
    {s : Fin m ↪ M} {f : Fin n ↪ Fin m} {q : S α.1 m} (hfs : f.trans s = t)
    (hq : R.eval s = some q) (hpq : typeMap f q = some p) :
    q.someProvisionalValue (mapCell hpq Xi) ≤ ofOrd (α.1 + K') := by
  by_cases hN : K' < q.topGrade
  · obtain ⟨j, hj, hval⟩ := someProvisionalValue_lt_of_anchor h hfs hq hpq hN
    rw [hval, ofOrd_le_ofOrd]
    exact add_le_add_right (Nat.cast_le.mpr hj.le) _
  · refine (someProvisionalValue_le q _).trans ?_
    rw [ofOrd_le_ofOrd]
    exact add_le_add_right (Nat.cast_le.mpr (not_lt.mp hN)) _

/-! ## Stabilization from a uniform bound -/

/-- **Bounded provisional values stabilize**: if the provisional values of a top cell are at
most `α + K` on every cover, the greatest attained offset stabilizes.  The offsets along the
rooted covers of `x` are a bounded monotone natural-valued observation
(`RootedCover.offset_mono`), so `RootedCover.exists_stabilizesTo_of_bddAbove` supplies the
stabilization; the bound `K` is inherited by the attained offset. -/
theorem exists_stabilizesTo_of_bounded (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (x : R.LabelledExt) {Xi : Cell x.type.scheme.scheme}
    (htop : x.type.label Xi = ⊤) (K : ℕ)
    (hB : ∀ (y : R.LabelledExt) (f : Fin x.arity ↪ Fin y.arity), f.trans y.tuple = x.tuple →
      ∀ hpq : typeMap f y.type = some x.type,
        y.type.someProvisionalValue (mapCell hpq Xi) ≤ ofOrd (α.1 + K)) :
    ∃ j ≤ K, R.StabilizesTo x.tuple x.type Xi (ofOrd (α.1 + j)) := by
  have hle (y : RootedCover x) : RootedCover.offset Xi htop y ≤ K :=
    RootedCover.offset_le_of_value_le Xi htop
      (hB y.1 (RootedCover.emb y) (RootedCover.emb_trans y) (RootedCover.emb_typeMap y))
  obtain ⟨i, hi⟩ := RootedCover.exists_stabilizesTo_of_bddAbove Xi htop hcons hcov
    ⟨K, by rintro _ ⟨y, rfl⟩; exact hle y⟩
  exact ⟨_, hle i, hi⟩

/-! ## Anchor ⇒ finite stable value -/

/-- **An anchor at threshold `K'` has stable value `α + j` for some `j ≤ K'`.** -/
theorem exists_stableValue_of_anchor (hM : R.IsModel) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) {Xi : Cell p.scheme.scheme} {K' : ℕ}
    (h : R.IsInfinityAnchor t p Xi K') :
    ∃ j ≤ K', R.stableValue t p Xi = ofOrd (α.1 + j) := by
  obtain ⟨j, hj, hs⟩ := exists_stabilizesTo_of_bounded hM.consistent hM.covering
    ⟨n, t, p, hpt⟩ h.1 K'
    (fun y f hf hpq => someProvisionalValue_le_of_anchor h hf y.eval_eq hpq)
  refine ⟨j, hj, stableValue_of_stabilizesTo hM.consistent hM.covering hpt ?_ hs⟩
  rw [ofOrd_lt_ofOrd]
  exact (add_lt_add_iff_left _).mpr (Ordinal.natCast_lt_omega0 j)

theorem stableValue_le_of_anchor (hM : R.IsModel) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) {Xi : Cell p.scheme.scheme} {K' : ℕ}
    (h : R.IsInfinityAnchor t p Xi K') : R.stableValue t p Xi ≤ ofOrd (α.1 + K') := by
  obtain ⟨j, hj, hs⟩ := exists_stableValue_of_anchor hM hpt h
  rw [hs, ofOrd_le_ofOrd]
  exact add_le_add_right (Nat.cast_le.mpr hj) _

/-! ## The equivalences -/

/-- **Anchors are exactly the finite stable top values.** -/
theorem hasInfinityAnchor_iff_exists_finite_stable (hM : R.IsModel) :
    R.HasInfinityAnchor ↔ ∃ (n : ℕ) (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p ∧
      ∃ (Xi : Cell p.scheme.scheme) (j : ℕ), p.label Xi = ⊤ ∧
        R.stableValue t p Xi = ofOrd (α.1 + j) := by
  constructor
  · rintro ⟨n, t, p, hpt, Xi, K', h⟩
    obtain ⟨j, -, hs⟩ := exists_stableValue_of_anchor hM hpt h
    exact ⟨n, t, p, hpt, Xi, j, h.1, hs⟩
  · rintro ⟨n, t, p, hpt, Xi, j, hXi, hs⟩
    exact ⟨n, t, p, hpt, Xi, j + 1, isInfinityAnchor_of_stable hM hpt hXi hs⟩

/-- **Hollowness is exactly stable-label fixedness.** -/
theorem isHollow_iff_stable_identity (hM : R.IsModel) :
    R.IsHollow ↔ ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
      ∀ Xi : Cell p.scheme.scheme, R.stableValue t p Xi = p.label Xi := by
  constructor
  · intro hh n t p hpt Xi
    exact stableValue_eq_label_of_hollow hM hh hpt Xi
  · rintro hid ⟨n, t, p, hpt, Xi, K', h⟩
    obtain ⟨j, -, hs⟩ := exists_stableValue_of_anchor hM hpt h
    rw [hid t p hpt Xi, h.1] at hs
    exact ofOrd_ne_top _ hs.symm

/-! ## The sharp threshold under top-grade growth -/

/-- **Under top-grade growth, an anchor at `K'` with stable value `α + j` has `j < K'`.** -/
theorem lt_of_anchor_of_growth (hM : R.IsModel) (hg : R.HasTopGradeGrowth) {n : ℕ}
    {t : Fin n ↪ M} {p : S α.1 n} (hpt : R.eval t = some p) {Xi : Cell p.scheme.scheme}
    {K' : ℕ} (h : R.IsInfinityAnchor t p Xi K') {j : ℕ}
    (hs : R.stableValue t p Xi = ofOrd (α.1 + j)) : j < K' := by
  set x : R.LabelledExt := ⟨n, t, p, hpt⟩ with hxdef
  obtain ⟨y, hy, hxy⟩ := hg K' x
  have hyK : K' < y.type.topGrade := hy
  -- the stable value stabilizes: a cover above `y` reads it
  have hst : R.StabilizesTo t p Xi (ofOrd (α.1 + j)) := by
    rcases R.hasStableValue_stableValue t p Xi with ⟨-, hs'⟩ | ⟨heq, -⟩
    · rwa [hs] at hs'
    · rw [heq] at hs; exact absurd hs (ofOrd_ne_top _).symm
  have hD := (stabilizesTo_iff_isDominating hM.consistent hM.covering x Xi _).mp hst
  obtain ⟨w, ⟨fw, hfw, hpw, hval⟩, hyw⟩ := hD y
  have hwK : K' < w.type.topGrade := hyK.trans_le (LabelledExt.topGrade_mono hyw)
  obtain ⟨j', hj', hval'⟩ := someProvisionalValue_lt_of_anchor h hfw w.eval_eq hpw hwK
  rw [isProvisionalValue_iff, hval', ofOrd_inj] at hval
  have := Nat.cast_injective (add_left_cancel hval)
  omega

/-- **The least anchor threshold is `j + 1`**, under top-grade growth. -/
theorem isLeast_anchor_threshold (hM : R.IsModel) (hg : R.HasTopGradeGrowth) {n : ℕ}
    {t : Fin n ↪ M} {p : S α.1 n} (hpt : R.eval t = some p) {Xi : Cell p.scheme.scheme}
    (hXi : p.label Xi = ⊤) {j : ℕ} (hs : R.stableValue t p Xi = ofOrd (α.1 + j)) :
    IsLeast {K' : ℕ | R.IsInfinityAnchor t p Xi K'} (j + 1) :=
  ⟨isInfinityAnchor_of_stable hM hpt hXi hs, fun _ hK' => lt_of_anchor_of_growth hM hg hpt hK' hs⟩

end VaughtConjecture.Knight

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.GrowthContextSynchronization
section _Consolidated_008

/-! # Synchronization after growth, on actual finite contexts

First acquire a cover of sufficiently high top grade, then synchronize its
finite stable labelling. The second operation cannot lose the high top grade.
All receipts concern actual contexts of the original model; no stable model
or physical receiving scheme is assumed.

For hollow models every root top is stable top. The resulting context has a
full-scope top owner above the requested grade and every root top has provisional
value above the requested new-band cutoff. This is the context-selection part
of the proposed hollow-growth receiver, not the receiver itself.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthContextSynchronization
open TypeTower StageType KnightRealization Value ExtOrd
noncomputable section
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}

/-- Finitely many proper stable values admit a common natural new-band bound,
which can be chosen above any prescribed floor. -/
theorem exists_stable_bound {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n) (L : ℕ) :
    ∃ K : ℕ, L ≤ K ∧ ∀ d : Cell p.scheme.scheme,
      W.stableValue t p d ≠ ⊤ → W.stableValue t p d ≤ ofOrd (α.1 + K) := by
  classical
  have hex : ∀ d : Cell p.scheme.scheme, ∃ k : ℕ,
      W.stableValue t p d ≠ ⊤ → W.stableValue t p d ≤ ofOrd (α.1 + k) := by
    intro d
    by_cases ht : W.stableValue t p d = ⊤
    · exact ⟨0, fun h => (h ht).elim⟩
    have hlt : W.stableValue t p d < ofOrd (α.1 + Ordinal.omega0) :=
      ((W.hasStableValue_stableValue t p d).resolve_right (fun h => ht h.1)).1
    by_cases hlo : ofOrd α.1 ≤ W.stableValue t p d
    · obtain ⟨k, hk⟩ := exists_nat_of_band hlo hlt
      exact ⟨k, fun _ => hk.le⟩
    · exact ⟨0, fun _ => by simpa using (not_le.mp hlo).le⟩
  choose b hb using hex
  refine ⟨max L (Finset.univ.sup b), le_max_left _ _, fun d hd => ?_⟩
  exact (hb d hd).trans (ofOrd_le_ofOrd.mpr (add_le_add_right
    (Nat.cast_le.mpr ((Finset.le_sup (f := b) (Finset.mem_univ d)).trans
      (le_max_right _ _))) _))

/-- Growth first, synchronization second: the final cover retains both the
high top grade and the synchronization receipts for the original exact root. -/
theorem exists_sync_growth (hM : W.IsModel) (hg : W.HasTopGradeGrowth)
    {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n) (hp : W.eval t = some p) (K L : ℕ) :
    ∃ (y : W.LabelledExt) (f : Fin n ↪ Fin y.arity) (_hf : f.trans y.tuple = t)
      (hpy : typeMap f y.type = some p), K < y.type.topGrade ∧
        ∀ d : Cell p.scheme.scheme,
          (W.stableValue t p d ≠ ⊤ →
            y.type.someProvisionalValue (mapCell hpy d) = W.stableValue t p d) ∧
          (p.label d = ⊤ → W.stableValue t p d = ⊤ →
            ofOrd (α.1 + L) < y.type.someProvisionalValue (mapCell hpy d)) := by
  obtain ⟨x, hxK, e, he, hpx⟩ := hg K ⟨n, t, p, hp⟩
  obtain ⟨y, f, hf, hxy, hsync⟩ :=
    exists_syncCover' hM.consistent hM.covering x.eval_eq L
  have hpy : typeMap (e.trans f) y.type = some p := by
    rw [← typeMap_trans e f y.type x.type hxy]
    exact hpx
  refine ⟨y, e.trans f, ?_, hpy,
    hxK.trans_le (topGrade_le_of_typeMap_eq_some hxy), fun d => ?_⟩
  · rw [Function.Embedding.trans_assoc, hf, he]
  · have hsv := stableValue_mapCell' hM.consistent x.eval_eq he hpx d
    obtain ⟨hproper, htop⟩ := hsync (mapCell hpx d)
    rw [mapCell_trans hxy hpx hpy d]
    constructor
    · intro hd
      rw [hproper (by rwa [hsv]), hsv]
    · intro hd hs
      exact htop (by rw [label_mapCell hpx, hd]) (hsv.trans hs)

/-- In a hollow-growth model the synchronized context has a full-scope
maximal-grade top owner, and every root top lies provisionally above the
requested cutoff. Proper root labels are retained literally. -/
theorem exists_hollow_context (hM : W.IsModel) (hg : W.HasTopGradeGrowth)
    (hh : W.IsHollow) {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n)
    (hp : W.eval t = some p) (K L : ℕ) :
    ∃ (y : W.LabelledExt) (f : Fin n ↪ Fin y.arity) (_hf : f.trans y.tuple = t)
      (hpy : typeMap f y.type = some p) (c : Cell y.type.scheme.scheme),
      K < y.type.topGrade ∧ y.type.scheme.scheme.scope c = Finset.univ ∧
      y.type.scheme.scheme.grade c = y.type.topGrade ∧ y.type.label c = ⊤ ∧
      (∀ d, p.label d ≠ ⊤ → y.type.someProvisionalValue (mapCell hpy d) = p.label d) ∧
      (∀ d, p.label d = ⊤ →
        ofOrd (α.1 + L) < y.type.someProvisionalValue (mapCell hpy d)) := by
  obtain ⟨y, f, hf, hpy, hK, hs⟩ := exists_sync_growth hM hg t p hp K L
  obtain ⟨c, hcsc, hcgr, hctop⟩ := exists_topCell_of_topGrade_pos y.type
    (lt_of_le_of_lt (Nat.zero_le K) hK)
  refine ⟨y, f, hf, hpy, c, hK, hcsc, hcgr, hctop, ?_, ?_⟩
  · intro d hd
    have hid := stableValue_eq_label_of_hollow hM hh hp d
    exact ((hs d).1 (by rwa [hid])).trans hid
  · intro d hd
    exact (hs d).2 hd ((stableValue_eq_label_of_hollow hM hh hp d).trans hd)

end
end VaughtConjecture.Knight.GrowthContextSynchronization

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.GrowthMarkerCalibration
section _Consolidated_009

/-! # A least top source supplies the hollow-growth marker inequality

At a full-scope maximal-grade top owner, choose a top argument with least
source value. Any top argument whose provisional value is at least `α + L`
lies above the marker's replacement at offset `L`. This is a weak source
inequality, not strict separation. The proof handles provisionally capped
and band-valued arguments separately on their actual rows.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthMarkerCalibration
open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan
noncomputable section

private theorem evr_offset_mono (x : ExtOrd) (N : ℕ) {i j : ℕ} (h : i ≤ j) :
    extVisibilityReplace x N i ≤ extVisibilityReplace x N j := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · simp
  · simp
  · by_cases ha : finitePart a < N
    · rw [extVisibilityReplace_of_finitePart_lt ha,
        extVisibilityReplace_of_finitePart_lt ha, ofOrd_le_ofOrd]
      exact add_le_add_right (Nat.cast_le.mpr h) _
    · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp ha),
        extVisibilityReplace_of_le_finitePart (not_lt.mp ha)]

variable {α : Ordinal.{0}} {n : ℕ} {p : S α n} {c : Cell p.scheme.scheme}

/-- The row inequality needed for a marker, from a least top source and a
provisional lower bound. No physical receiver is used. -/
theorem marker_le_of_provisional (hsc : p.scheme.scheme.scope c = Finset.univ)
    (hgr : p.scheme.scheme.grade c = p.topGrade) (hc : p.label c = ⊤)
    (r : p.scheme.scheme.below (p.scheme.scheme.cell c))
    (hmin : ∀ d : p.scheme.scheme.below (p.scheme.scheme.cell c), p.label d.1 = ⊤ →
      p.scheme.rows.E c r ≤ p.scheme.rows.E c d)
    (d : p.scheme.scheme.below (p.scheme.scheme.cell c)) (hd : p.label d.1 = ⊤)
    {L : ℕ} (hL : L ≤ p.topGrade) (hv : ofOrd (α + L) ≤ p.someProvisionalValue d.1) :
    extVisibilityReplace (p.scheme.rows.E c r) p.topGrade L ≤ p.scheme.rows.E c d := by
  by_cases hcap : p.ProvisionalCap d.1
  · obtain ⟨s, hs, hsd⟩ := hcap.transport d.2 hsc hgr hc
    exact ((evr_mono (hmin s hs) hL).trans
      (evr_offset_mono (p.scheme.rows.E c s) p.topGrade hL)).trans hsd
  · have hnotself : extVisibilityReplace (p.scheme.rows.E c d) p.topGrade p.topGrade ≠
        p.scheme.rows.E c d := fun h =>
      hcap ⟨c, d.2, d, hsc, hgr, hc, hd, h.le⟩
    obtain ⟨a, ha, hfp⟩ : ∃ a : Ordinal.{0}, p.scheme.rows.E c d = ofOrd a ∧
        finitePart a < p.topGrade := by
      rcases ExtOrd.cases (p.scheme.rows.E c d) with hb | ht | ⟨a, ha⟩
      · simp [hb] at hnotself
      · simp [ht] at hnotself
      · refine ⟨a, ha, ?_⟩
        by_contra hn
        exact hnotself (by rw [ha, extVisibilityReplace_of_le_finitePart (not_lt.mp hn)])
    have hband : p.ProvisionalBand d.1 (finitePart a) := by
      refine ⟨c, d.2, hsc, hgr, hc, ?_⟩
      change p.scheme.rows.E c d =
        extVisibilityReplace (p.scheme.rows.E c d) p.topGrade (finitePart a)
      rw [ha, extVisibilityReplace_of_finitePart_lt hfp, limitPart_add_finitePart]
    have hval : p.someProvisionalValue d.1 = ofOrd (α + finitePart a) :=
      (isProvisionalValue_iff.mp (Or.inr (Or.inr ⟨hd, hcap, finitePart a, hband, rfl⟩))).symm
    have hLf : L ≤ finitePart a := by
      rw [hval, ofOrd_le_ofOrd] at hv
      exact Nat.cast_le.mp (le_of_add_le_add_left hv)
    apply (evr_mono (hmin d hd) hL).trans
    rw [ha, extVisibilityReplace_of_finitePart_lt hfp, ofOrd_le_ofOrd]
    exact (add_le_add_right (Nat.cast_le.mpr hLf) _).trans_eq (limitPart_add_finitePart a)

/-- The marker is an actual top occurrence, chosen from a finite nonempty
set of arguments of the maximal top owner. -/
theorem exists_marker (hsc : p.scheme.scheme.scope c = Finset.univ)
    (hgr : p.scheme.scheme.grade c = p.topGrade) (hc : p.label c = ⊤) :
    ∃ r : p.scheme.scheme.below (p.scheme.scheme.cell c), p.label r.1 = ⊤ ∧
      ∀ (L : ℕ), L ≤ p.topGrade →
        ∀ d : p.scheme.scheme.below (p.scheme.scheme.cell c), p.label d.1 = ⊤ →
          ofOrd (α + L) ≤ p.someProvisionalValue d.1 →
            extVisibilityReplace (p.scheme.rows.E c r) p.topGrade L ≤ p.scheme.rows.E c d := by
  classical
  let : Fintype (p.scheme.scheme.below (p.scheme.scheme.cell c)) := Fintype.ofFinite _
  let T := Finset.univ.filter fun d : p.scheme.scheme.below (p.scheme.scheme.cell c) =>
    p.label d.1 = ⊤
  have hT : T.Nonempty := ⟨⟨c, GradedLe.refl _⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hc⟩⟩
  obtain ⟨r, hr, hmin⟩ := T.exists_min_image (p.scheme.rows.E c) hT
  refine ⟨r, (Finset.mem_filter.mp hr).2, fun L hL d hd hv => ?_⟩
  exact marker_le_of_provisional hsc hgr hc r
    (fun s hs => hmin s (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hs⟩)) d hd hL hv

/-- An actual hollow-growth context with its marker and root source inequalities.
The top grade exceeds both requested floors. This constructs calibration data,
not the physical receiving scheme which would consume it. -/
theorem exists_hollow_marker_context {M : Type*} {α : LimitStage}
    {W : KnightRealization α M} (hM : W.IsModel) (hg : W.HasTopGradeGrowth)
    (hh : W.IsHollow) {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n)
    (hp : W.eval t = some p) (K L : ℕ) :
    ∃ (y : W.LabelledExt) (f : Fin n ↪ Fin y.arity) (_hf : f.trans y.tuple = t)
      (hpy : typeMap f y.type = some p) (c : Cell y.type.scheme.scheme)
      (r : y.type.scheme.scheme.below (y.type.scheme.scheme.cell c)),
      max K L < y.type.topGrade ∧ y.type.scheme.scheme.scope c = Finset.univ ∧
      y.type.scheme.scheme.grade c = y.type.topGrade ∧ y.type.label c = ⊤ ∧
      y.type.label r.1 = ⊤ ∧
      (∀ d, p.label d ≠ ⊤ → y.type.someProvisionalValue (mapCell hpy d) = p.label d) ∧
      (∀ d, p.label d = ⊤ →
        ∃ hd : GradedLe (y.type.scheme.scheme.cell (mapCell hpy d))
            (y.type.scheme.scheme.cell c),
          extVisibilityReplace (y.type.scheme.rows.E c r) y.type.topGrade L ≤
            y.type.scheme.rows.E c ⟨mapCell hpy d, hd⟩) := by
  obtain ⟨y, f, hf, hpy, c, hN, hsc, hgr, hc, hproper, htop⟩ :=
    GrowthContextSynchronization.exists_hollow_context hM hg hh t p hp (max K L) L
  obtain ⟨r, hr, hm⟩ := exists_marker hsc hgr hc
  refine ⟨y, f, hf, hpy, c, r, hN, hsc, hgr, hc, hr, hproper, fun d hd => ?_⟩
  have hdtop : y.type.label (mapCell hpy d) = ⊤ := by rw [label_mapCell hpy, hd]
  have hbelow : GradedLe (y.type.scheme.scheme.cell (mapCell hpy d))
      (y.type.scheme.scheme.cell c) := by
    constructor
    · change y.type.scheme.scheme.scope (mapCell hpy d) ⊆ y.type.scheme.scheme.scope c
      rw [hsc]
      exact Finset.subset_univ _
    · change y.type.scheme.scheme.grade (mapCell hpy d) ≤ y.type.scheme.scheme.grade c
      rw [hgr]
      exact le_csSup y.type.topGrades_bddAbove (grade_mem_topGrades hdtop)
  exact ⟨hbelow, hm L ((le_max_right K L).trans hN.le)
    ⟨mapCell hpy d, hbelow⟩ hdtop (htop d hd).le⟩

end
end VaughtConjecture.Knight.GrowthMarkerCalibration

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.HollowGrowthReference
section _Consolidated_010

/-! # Actual references and a top marker in one hollow-growth context

Acquire proper block representatives first, then grow and synchronize above
their arity and offsets. The final top owner reads every reference and every
original root cell. Its least-top marker supplies the weak root inequality.
No receiving scheme or stable model is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.HollowGrowthReference
open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan
noncomputable section
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}

/-- All entries are occurrences of one actual labelled context. The threshold
is its maximal top grade, not its arity. -/
structure Data {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n)
    (reqs : List BlockRequest) (R Nmin : ℕ) where
  context : W.LabelledExt
  face : Fin n ↪ Fin context.arity
  face_tuple : face.trans context.tuple = t
  face_type : typeMap face context.type = some p
  cap : Cell context.type.scheme.scheme
  cap_scope : context.type.scheme.scheme.scope cap = Finset.univ
  cap_grade : context.type.scheme.scheme.grade cap = context.type.topGrade
  cap_top : context.type.label cap = ⊤
  large : max (max n R) Nmin < context.type.topGrade
  marker : context.type.scheme.scheme.below (context.type.scheme.scheme.cell cap)
  marker_top : context.type.label marker.1 = ⊤
  root_below : ∀ d : Cell p.scheme.scheme,
    GradedLe (context.type.scheme.scheme.cell (mapCell face_type d))
      (context.type.scheme.scheme.cell cap)
  ref : Ordinal.{0} → context.type.scheme.scheme.below (context.type.scheme.scheme.cell cap)
  off : Ordinal.{0} → ℕ
  ref_label : ∀ r ∈ reqs, context.type.label (ref r.block).1 = ofOrd (r.block + off r.block)
  ref_off_lt : ∀ r ∈ reqs, off r.block < context.type.topGrade
  request_off_lt : ∀ r ∈ reqs, r.offset < context.type.topGrade
  top_root : ∀ d : Cell p.scheme.scheme, p.label d = ⊤ →
    extVisibilityReplace (context.type.scheme.rows.E cap marker) context.type.topGrade R ≤
      context.type.scheme.rows.E cap ⟨mapCell face_type d, root_below d⟩

/-- The joint context is constructed, including empty roots and empty request
lists. The requested offset and threshold floor precede the final growth step. -/
theorem exists_data (hM : W.IsModel) (hg : W.HasTopGradeGrowth) (hh : W.IsHollow)
    {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n) (hp : W.eval t = some p)
    (reqs : List BlockRequest)
    (hreqs : ∀ r ∈ reqs, IsNonSuccessor r.block ∧ r.block < α.1) (R Nmin : ℕ) :
    Nonempty (Data (W := W) t p reqs R Nmin) := by
  obtain ⟨C, hCN, -, -⟩ := exists_referenceContext_margin hM p hp reqs hreqs
    (max (max n R) Nmin)
  have hpc : typeMap C.proj C.p₀ = some p := by
    have h := hM.consistent C.ctx C.p₀ C.proj C.eval_ctx
    rw [C.proj_ctx, hp, knightTower_pull] at h
    exact h.symm
  obtain ⟨y, f, hf, hcy, c, r, hN, hsc, hgr, hc, hr, -, hroot⟩ :=
    GrowthMarkerCalibration.exists_hollow_marker_context hM hg hh C.ctx C.p₀ C.eval_ctx
      (max C.m C.N) R
  have hNm : C.m < y.type.topGrade :=
    (le_max_left C.m C.N).trans_lt ((le_max_left _ R).trans_lt hN)
  have hNC : C.N < y.type.topGrade :=
    (le_max_right C.m C.N).trans_lt ((le_max_left _ R).trans_lt hN)
  have hpy : typeMap (C.proj.trans f) y.type = some p := by
    rw [← typeMap_trans C.proj f y.type C.p₀ hcy]
    exact hpc
  have below (d : Cell C.p₀.scheme.scheme) :
      GradedLe (y.type.scheme.scheme.cell (mapCell hcy d)) (y.type.scheme.scheme.cell c) := by
    constructor
    · change y.type.scheme.scheme.scope (mapCell hcy d) ⊆ y.type.scheme.scheme.scope c
      rw [hsc]
      exact Finset.subset_univ _
    · change y.type.scheme.scheme.grade (mapCell hcy d) ≤ y.type.scheme.scheme.grade c
      rw [hgr, grade_mapCell hcy]
      have h := C.p₀.scheme.scheme.grade_le_card_scope d
      have hcard := Finset.card_le_univ (C.p₀.scheme.scheme.scope d)
      simp only [Fintype.card_fin] at hcard
      exact h.trans (hcard.trans hNm.le)
  have rootBelow (d : Cell p.scheme.scheme) :
      GradedLe (y.type.scheme.scheme.cell (mapCell hpy d)) (y.type.scheme.scheme.cell c) := by
    rw [mapCell_trans hcy hpc hpy d]
    exact below (mapCell hpc d)
  refine ⟨{
    context := y
    face := C.proj.trans f
    face_tuple := by rw [Function.Embedding.trans_assoc, hf, C.proj_ctx]
    face_type := hpy
    cap := c
    cap_scope := hsc
    cap_grade := hgr
    cap_top := hc
    large := hCN.trans hNC
    marker := r
    marker_top := hr
    root_below := rootBelow
    ref := fun μ => ⟨mapCell hcy (C.repBase μ), below (C.repBase μ)⟩
    off := C.repOff
    ref_label := fun b hb => (label_mapCell hcy _).trans (C.rep_label b hb)
    ref_off_lt := fun b hb => (C.rep_off_lt b hb).trans hNC
    request_off_lt := fun b hb => (C.offset_lt b hb).trans hNC
    top_root := ?_
  }⟩
  intro d hd
  obtain ⟨hbelow, hle⟩ := hroot (mapCell hpc d) (by rw [label_mapCell hpc, hd])
  have heq : (⟨mapCell hpy d, rootBelow d⟩ :
      y.type.scheme.scheme.below (y.type.scheme.scheme.cell c)) =
      ⟨mapCell hcy (mapCell hpc d), hbelow⟩ :=
    Subtype.ext (mapCell_trans hcy hpc hpy d)
  rw [heq]
  exact hle

end
end VaughtConjecture.Knight.HollowGrowthReference

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.SupportLadderRows
section _Consolidated_011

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
  simp [source, SlotControllerFamily.value]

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
        fun _ => ⊥ := by simp [hz, h0]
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

end _Consolidated_011

-- Source: VaughtConjecture.Knight.ReceivingLadderCarrier
section _Consolidated_012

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
  · have hj' : j = 1 := by simpa using le_antisymm hcard hj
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

end _Consolidated_012

-- Source: VaughtConjecture.Knight.ReceivingLadderLowerRows
section _Consolidated_013

/-! # Physical lower rows and extraction on the mixed receiving carrier

The inherited rows are retained on their entire actual domains. Each new
grade-one rung or shadow reads every present original field, the request,
and both eligible ladder copies using the explicit long-rung formula.
These are coded orderly rows, not a supplied lawfulness interface.

On any semantics installing these rows, an arbitrary lawful section of an
actual lower set restricts to the full ladder table. Thus the faithful scalar
chart and the long-rung zero implications apply to physical occurrences.
Upper rows, consistency of the complete scheme, and lifting are separate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.ReceivingLadderCarrier

open Transform Value ExtOrd

variable {L : ℕ} {X Q U : Type*} [Fintype X] [Fintype Q] [Fintype U]
  (C : CellScheme (ι := Fin 2) Finset.univ) (hC : C.plan = privatePlan)

local notation "D" => scheme (L := L) (X := X) (Q := Q) (U := U) C hC
local notation "T" => SupportLadderRows.Point L X Q

/-- Literal old rows with no enlarged domain. -/
noncomputable def inheritedRow (sem : Semantics C) (c : Cell C)
    (d : (D).below ((D).cell (old C hC c))) : ExtOrd :=
  sem.E c (oldArg C hC c d)

theorem inheritedRow_old (sem : Semantics C) (c : Cell C) (d : C.below (C.cell c)) :
    inheritedRow (L := L) (X := X) (Q := Q) (U := U) C hC sem c
      (oldBelow C hC c d) = sem.E c d := by simp only [inheritedRow, oldArg_oldBelow]

theorem inheritedRow_orderly (sem : Semantics C) (c : Cell C) :
    IsOrderly (fun d : (D).below ((D).cell (old C hC c)) => (D).grade d.1)
      (inheritedRow C hC sem c) := by
  intro d
  dsimp only
  rw [← oldArg_grade C hC c d]
  exact sem.orderly c (oldArg C hC c d)

theorem inheritedRow_coded (sem : Semantics C) (hc : sem.IsCoded) (c : Cell C)
    (d : (D).below ((D).cell (old C hC c))) :
    IsCodedLabel ((D).grade (old C hC c)) (inheritedRow C hC sem c d) := by
  rw [show (D).grade (old C hC c) = C.grade c from
    congrArg Prod.snd (old_index C hC c)]
  exact hc c _

variable (field : Cell C → X) (request : X) (profile : Q → X → ℕ)

/-- A totalized index for row formulas. Upper occurrences never lie below
a grade-one owner, so their default zero is not a semantic constraint. -/
noncomputable def lowerIndex (a : Q) (d : Cell D) : ℕ :=
  match view C hC d with
  | .inl c => profile a (field c)
  | .inr .request => profile a request
  | .inr (.ladder _ v) => SupportLadderRows.index profile a v
  | .inr (.upper _ _ _) => 0
  | .inr .apex => 0

noncomputable def ladderRow (c : T) (d : Cell D) : ExtOrd :=
  SupportLadderRows.source (SupportLadderRows.ceiling profile c)
    (lowerIndex C hC field request profile (SupportLadderRows.parent c) d)

@[simp] theorem ladderRow_old (c : T) (d : Cell C) :
    ladderRow (U := U) C hC field request profile c (old C hC d) =
      SupportLadderRows.source (SupportLadderRows.ceiling profile c)
        (profile (SupportLadderRows.parent c) (field d)) := by
  simp only [ladderRow, lowerIndex, view_old]

@[simp] theorem ladderRow_request (c : T) :
    ladderRow (U := U) C hC field request profile c (added C hC .request) =
      SupportLadderRows.source (SupportLadderRows.ceiling profile c)
        (profile (SupportLadderRows.parent c) request) := by
  simp only [ladderRow, lowerIndex, view_added]

@[simp] theorem ladderRow_ladder (c v : T) (b : Bool) :
    ladderRow (U := U) C hC field request profile c (added C hC (.ladder b v)) =
      SupportLadderRows.row profile c v := by
  simp only [ladderRow, lowerIndex, view_added, SupportLadderRows.row]

theorem ladderRow_coded (c : T) (d : Cell D) :
    IsCodedLabel 1 (ladderRow C hC field request profile c d) :=
  SupportLadderRows.source_coded _ _

theorem ladderRow_orderly (b : Bool) (c : T) :
    IsOrderly (fun d : (D).below ((D).cell (added C hC (.ladder b c))) => (D).grade d.1)
      (fun d => ladderRow C hC field request profile c d.1) := by
  intro d
  dsimp only
  rw [below_ladder_grade C hC b c d]
  exact (SupportLadderRows.source_visible _ _).symm

/-- Every inherited field has an actual parent shadow with the same source,
for every serving owner, not just for a selected display. -/
theorem ladderRow_old_shadow (hb : ∀ a x, profile a x ≤ L) (c : T)
    (d : Cell C) (b : Bool) :
    ladderRow (U := U) C hC field request profile c (old C hC d) =
      ladderRow (U := U) C hC field request profile c
        (added C hC (.ladder b (SupportLadderRows.shadow (SupportLadderRows.parent c)
          (field d)))) := by
  rw [ladderRow_old, ladderRow_ladder]
  simp only [SupportLadderRows.row, SupportLadderRows.index, SupportLadderRows.shadow,
    SupportLadderRows.parent, SupportLadderRows.ceiling, FiniteProfileControllers.cut_refl]
  rw [min_eq_right (hb _ _)]

theorem ladderRow_request_shadow (hb : ∀ a x, profile a x ≤ L) (c : T) (b : Bool) :
    ladderRow (U := U) C hC field request profile c (added C hC .request) =
      ladderRow (U := U) C hC field request profile c
        (added C hC (.ladder b (SupportLadderRows.shadow (SupportLadderRows.parent c)
          request))) := by
  rw [ladderRow_request, ladderRow_ladder]
  simp only [SupportLadderRows.row, SupportLadderRows.index, SupportLadderRows.shadow,
    SupportLadderRows.parent, SupportLadderRows.ceiling, FiniteProfileControllers.cut_refl]
  rw [min_eq_right (hb _ _)]

/-- Prefix agreement reaches original fields and the request as well as
every separate rung/shadow occurrence at both scopes. -/
theorem lowerIndex_agreement (a a' : Q) (d : Cell D) :
    min (lowerIndex C hC field request profile a d)
        (FiniteProfileControllers.cut L (profile a) (profile a')) =
      min (lowerIndex C hC field request profile a' d)
        (FiniteProfileControllers.cut L (profile a) (profile a')) := by
  cases hv : view C hC d with
  | inl c =>
      simpa only [lowerIndex, hv] using
        FiniteProfileControllers.agree_cut L (profile a) (profile a') (field c)
  | inr x =>
      cases x with
      | request =>
          simpa only [lowerIndex, hv] using
            FiniteProfileControllers.agree_cut L (profile a) (profile a') request
      | ladder b v =>
          simpa only [lowerIndex, hv] using
            SupportLadderRows.index_agreement (profile := profile) a a' v
      | upper _ _ _ => simp only [lowerIndex, hv]
      | apex => simp only [lowerIndex, hv]

noncomputable def lowerImage (a : Q) (f : ℕ → ExtOrd) (d : Cell D) : ExtOrd :=
  f (lowerIndex C hC field request profile a d)

/-- Original-cap receipts for the complete lower vector, including unused
rungs, all shadows, both mixed copies, and original fields. Only capped
agreement is required below the rank cut. The zero defaults above grade one
are not claims about upper numerical labels. -/
theorem lowerImage_cap_agreement (a a' : Q) {k : ℕ}
    (hk : k ≤ FiniteProfileControllers.cut L (profile a) (profile a'))
    (f g : ℕ → ExtOrd) (hf : Monotone f) (hg : Monotone g) {γ : ExtOrd}
    (hγf : γ ≤ f k) (hγg : γ ≤ g k)
    (hfg : ∀ i, i < k → min (f i) γ = min (g i) γ) (d : Cell D) :
    min (lowerImage C hC field request profile a f d) γ =
      min (lowerImage C hC field request profile a' g d) γ := by
  have he := congrArg (fun z => min z k)
    (lowerIndex_agreement C hC field request profile a a' d)
  simp only [min_assoc, min_eq_right hk] at he
  change min (f (lowerIndex C hC field request profile a d)) γ =
    min (g (lowerIndex C hC field request profile a' d)) γ
  by_cases ha : lowerIndex C hC field request profile a d < k
  · have heq : lowerIndex C hC field request profile a' d =
        lowerIndex C hC field request profile a d := by omega
    rw [heq]
    exact hfg _ ha
  · have ha' : k ≤ lowerIndex C hC field request profile a d := by omega
    have hb' : k ≤ lowerIndex C hC field request profile a' d := by omega
    rw [min_eq_right (hγf.trans (hf ha')), min_eq_right (hγg.trans (hg hb'))]

/-- The exact installed-row equation; it imposes no assumption about lawful
sections, availability, lifting, or any upper source catalogue. -/
def HasLadderRows (sem : Semantics D) : Prop :=
  ∀ (b : Bool) (c : T) (d : (D).below ((D).cell (added C hC (.ladder b c)))),
    sem.E (added C hC (.ladder b c)) d = ladderRow C hC field request profile c d.1

variable {BJ : Finset (Fin 3) × ℕ} (b : Bool) (hb : GradedLe (scope b, 1) BJ)

/-- Include every rung and shadow at a present mixed index. -/
noncomputable def tableAt (v : T) : (D).below BJ :=
  ⟨added C hC (.ladder b v), by rw [added_index]; exact hb⟩

/-- Arbitrary target-local lawful inputs recover the faithful table law.
No whole ambient extension or normalization assumption is used. -/
theorem lawful_tableBelow (sem : Semantics D) (hrows : HasLadderRows C hC field request profile sem)
    (p : (D).below BJ → ExtOrd) (hp : RespectsSemanticsBelow sem BJ p) :
    SupportLadderRows.Lawful profile (fun v => p (tableAt C hC b hb v)) := by
  constructor
  · intro v
    have hv := hp.orderly (tableAt C hC b hb v)
    dsimp only at hv
    rw [show (D).grade (tableAt C hC b hb v).1 = 1 from ladder_grade C hC b v] at hv
    exact hv.symm
  · intro c
    have ht := (hp.locality (tableAt C hC b hb c)).reindex (ladderBelow C hC b c)
    dsimp only [HasLadderRows] at hrows
    have hr : sem.E (tableAt C hC b hb c).1 ∘ ladderBelow C hC b c =
        SupportLadderRows.row profile c := by
      funext v
      exact (hrows b c (ladderBelow C hC b c v)).trans
        (ladderRow_ladder C hC field request profile c v b)
    rw [hr] at ht
    simpa only [Function.comp_def, ladderBelow, tableAt, CellScheme.below.incl,
      ladder_grade] using ht

/-- Recover a maximal serving leaf and its scalar chart from all actual
rung and shadow values, at either mixed scope. -/
theorem exists_shapeBelow [Nonempty Q] (hL : 0 < L) (hbound : ∀ a x, profile a x ≤ L)
    (sem : Semantics D) (hrows : HasLadderRows C hC field request profile sem)
    (p : (D).below BJ → ExtOrd) (hp : RespectsSemanticsBelow sem BJ p) :
    ∃ a f, Monotone f ∧ f 0 = ⊥ ∧ (∀ i, SelfVis 1 (f i)) ∧
      ∀ v, p (tableAt C hC b hb v) = SupportLadderRows.image profile a f v :=
  (lawful_tableBelow C hC field request profile b hb sem hrows p hp).exists_shape hbound hL

/-- Physical long rungs prohibit partial erasure even at unused ranks. -/
theorem predecessor_botBelow (sem : Semantics D)
    (hrows : HasLadderRows C hC field request profile sem)
    (p : (D).below BJ → ExtOrd) (hp : RespectsSemanticsBelow sem BJ p)
    (a : Q) {i : ℕ} (hi : 0 < i) (hiL : i < L)
    (hz : p (tableAt C hC b hb (SupportLadderRows.rung a ⟨i - 1, by omega⟩)) = ⊥) :
    p (tableAt C hC b hb (SupportLadderRows.rung a ⟨i, hiL⟩)) = ⊥ :=
  (lawful_tableBelow C hC field request profile b hb sem hrows p hp).predecessor_bot a hi hiL hz

/-- A present inherited field and its actual parent shadow have the same
reading below this owner's cap in every lawful local section. This is derived
from that owner's faithful witness, not from a decoded maximum. -/
theorem old_shadow_receiptBelow (hbound : ∀ a x, profile a x ≤ L)
    (sem : Semantics D) (hrows : HasLadderRows C hC field request profile sem)
    (p : (D).below BJ → ExtOrd) (hp : RespectsSemanticsBelow sem BJ p)
    (c : T) (d : Cell C)
    (hd : GradedLe ((D).cell (old C hC d)) ((D).cell (added C hC (.ladder b c)))) :
    min (p ⟨old C hC d, hd.trans (tableAt C hC b hb c).2⟩)
        (p (tableAt C hC b hb c)) =
      min (p (tableAt C hC b hb
        (SupportLadderRows.shadow (SupportLadderRows.parent c) (field d))))
        (p (tableAt C hC b hb c)) := by
  let x : (D).below ((D).cell (added C hC (.ladder b c))) := ⟨old C hC d, hd⟩
  let y := ladderBelow (U := U) C hC b c
    (SupportLadderRows.shadow (SupportLadderRows.parent c) (field d))
  have he : sem.E (added C hC (.ladder b c)) x =
      sem.E (added C hC (.ladder b c)) y :=
    (hrows b c x).trans ((ladderRow_old_shadow C hC field request profile hbound c d b).trans
      (hrows b c y).symm)
  obtain ⟨g, σ, _, _, _, _, _, hr⟩ := hp.locality (tableAt C hC b hb c)
  have hx := hr x
  have hy := hr y
  change min (p _) (p _) = min (σ (sem.E _ x)) (g ((D).grade x.1)) at hx
  change min (p _) (p _) = min (σ (sem.E _ y)) (g ((D).grade y.1)) at hy
  rw [below_ladder_grade C hC b c x, he] at hx
  rw [below_ladder_grade C hC b c y] at hy
  exact hx.trans hy.symm

end VaughtConjecture.Knight.ReceivingLadderCarrier

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.LadderScalarRendering
section _Consolidated_014

/-! # Ceiling-filled scalar rendering for the support ladder

The distinct positive field values determine their ranks and all occupied
rung values. Every unused positive rung reads the supplied ceiling. The
common rank cut is constructed from the values strictly below the external
cap; it is not an extra receipt assumed of the physical source.

This is the grade-one base of new16's renderer. It does not construct the
higher semantic rows or claim bountifulness of a receiving scheme.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.LadderScalarRendering

open Transform Value ExtOrd
noncomputable section

open Classical in
/-- One-based rank on a finite set of positive values. -/
def rank (S : Finset ExtOrd) (x : ExtOrd) : ℕ := (S.filter (· ≤ x)).card

open Classical in
/-- The occupied initial segment followed by the constant ceiling tail. -/
def level (S : Finset ExtOrd) (C : ExtOrd) (i : ℕ) : ExtOrd :=
  if S.card < i then C else (S.filter (fun x => rank S x ≤ i)).sup id

theorem rank_le_card (S : Finset ExtOrd) (x : ExtOrd) : rank S x ≤ S.card := by
  classical
  exact Finset.card_le_card (Finset.filter_subset _ _)

theorem rank_mono (S : Finset ExtOrd) : Monotone (rank S) := by
  classical
  intro x y hxy
  apply Finset.card_le_card
  intro z hz
  exact Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hz).1,
    (Finset.mem_filter.mp hz).2.trans hxy⟩

theorem rank_strict {S : Finset ExtOrd} {x y : ExtOrd} (hy : y ∈ S) (hxy : x < y) :
    rank S x < rank S y := by
  classical
  apply Finset.card_lt_card
  apply Finset.ssubset_iff_subset_ne.mpr
  refine ⟨?_, ?_⟩
  · intro z hz
    exact Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hz).1,
      (Finset.mem_filter.mp hz).2.trans hxy.le⟩
  · intro he
    have hm : y ∈ S.filter (· ≤ y) := Finset.mem_filter.mpr ⟨hy, le_rfl⟩
    rw [← he] at hm
    exact (not_le_of_gt hxy) (Finset.mem_filter.mp hm).2

theorem rank_pos {S : Finset ExtOrd} {x : ExtOrd} (hx : x ∈ S) : 0 < rank S x := by
  classical
  exact Finset.card_pos.mpr ⟨x, Finset.mem_filter.mpr ⟨hx, le_rfl⟩⟩

theorem rank_bot {S : Finset ExtOrd} (hS : ⊥ ∉ S) : rank S ⊥ = 0 := by
  classical
  apply Finset.card_eq_zero.mpr
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨hxS, hx⟩ := Finset.mem_filter.mp hx
  exact hS ((le_bot_iff.mp hx) ▸ hxS)

theorem level_zero (S : Finset ExtOrd) (C : ExtOrd) : level S C 0 = ⊥ := by
  classical
  rw [level, ite_eq_right (by omega)]
  have he : S.filter (fun x => rank S x ≤ 0) = ∅ := by
    apply Finset.eq_empty_iff_forall_notMem.mpr
    intro x hx
    have hp := rank_pos (Finset.mem_filter.mp hx).1
    have := (Finset.mem_filter.mp hx).2
    omega
  rw [he, Finset.sup_empty]

theorem level_rank {S : Finset ExtOrd} {x : ExtOrd} (hx : x ∈ S) (C : ExtOrd) :
    level S C (rank S x) = x := by
  classical
  rw [level, ite_eq_right (not_lt.mpr (rank_le_card S x))]
  apply le_antisymm
  · apply Finset.sup_le
    intro y hy
    by_contra hn
    have hs := rank_strict (Finset.mem_filter.mp hy).1 (not_le.mp hn)
    exact not_le_of_gt hs (Finset.mem_filter.mp hy).2
  · exact Finset.le_sup (f := id) (Finset.mem_filter.mpr ⟨hx, le_rfl⟩)

theorem level_le {S : Finset ExtOrd} {C : ExtOrd} (hC : ∀ x ∈ S, x ≤ C) (i : ℕ) :
    level S C i ≤ C := by
  classical
  unfold level
  split_ifs
  · exact le_rfl
  · exact Finset.sup_le (fun x hx => hC x (Finset.mem_filter.mp hx).1)

theorem level_mono {S : Finset ExtOrd} {C : ExtOrd} (hC : ∀ x ∈ S, x ≤ C) :
    Monotone (level S C) := by
  classical
  intro i k hik
  by_cases hk : S.card < k
  · rw [show level S C k = C from ite_eq_left hk]
    exact level_le hC i
  · have hi : ¬S.card < i := by omega
    rw [level, ite_eq_right hi, level, ite_eq_right hk]
    apply Finset.sup_le
    intro x hx
    exact Finset.le_sup (f := id) (Finset.mem_filter.mpr
      ⟨(Finset.mem_filter.mp hx).1, (Finset.mem_filter.mp hx).2.trans hik⟩)

theorem level_supported (S : Finset ExtOrd) (C : ExtOrd) (i : ℕ) :
    level S C i = ⊥ ∨ level S C i ∈ S ∨ level S C i = C := by
  classical
  unfold level
  split_ifs
  · exact Or.inr (Or.inr rfl)
  · by_cases hn : (S.filter (fun x => rank S x ≤ i)).Nonempty
    · obtain ⟨x, hx, he⟩ := Finset.sup_mem_of_nonempty (f := id) hn
      exact Or.inr (Or.inl (he ▸ (Finset.mem_filter.mp hx).1))
    · rw [Finset.not_nonempty_iff_eq_empty.mp hn, Finset.sup_empty]
      exact Or.inl rfl

theorem rank_min' {S : Finset ExtOrd} (hS : S.Nonempty) : rank S (S.min' hS) = 1 := by
  classical
  have he : S.filter (· ≤ S.min' hS) = {S.min' hS} := by
    ext x
    constructor
    · intro hx
      exact Finset.mem_singleton.mpr (le_antisymm (Finset.mem_filter.mp hx).2
        (Finset.min'_le S x (Finset.mem_filter.mp hx).1))
    · intro hx
      rw [Finset.mem_singleton.mp hx]
      exact Finset.mem_filter.mpr ⟨Finset.min'_mem S hS, le_rfl⟩
  rw [rank, he, Finset.card_singleton]

theorem level_pos {S : Finset ExtOrd} {C : ExtOrd} (hS : ⊥ ∉ S)
    (hC : ∀ x ∈ S, x ≤ C) (hpos : C ≠ ⊥) {i : ℕ} (hi : 0 < i) :
    level S C i ≠ ⊥ := by
  classical
  by_cases hn : S.Nonempty
  · have hm := Finset.min'_mem S hn
    have hle : S.min' hn ≤ level S C i := by
      rw [← level_rank hm C, rank_min' hn]
      exact level_mono hC hi
    intro hz
    exact hS ((le_bot_iff.mp (hle.trans_eq hz)) ▸ hm)
  · rw [Finset.not_nonempty_iff_eq_empty.mp hn, level, Finset.card_empty, ite_eq_left hi]
    exact hpos

open Classical in
/-- One more than the number of occupied values strictly below a cap. -/
def next (S : Finset ExtOrd) (h : ExtOrd) : ℕ := (S.filter (· < h)).card + 1

theorem next_le (S : Finset ExtOrd) (h : ExtOrd) : next S h ≤ S.card + 1 := by
  classical
  exact Nat.add_le_add_right (Finset.card_le_card (Finset.filter_subset _ _)) 1

theorem rank_lt_next {S : Finset ExtOrd} {x h : ExtOrd} (hx : x ∈ S) :
    rank S x < next S h ↔ x < h := by
  classical
  constructor
  · intro hr
    by_contra hn
    have hsub : S.filter (· < h) ⊂ S.filter (· ≤ x) := by
      apply Finset.ssubset_iff_subset_ne.mpr
      refine ⟨?_, ?_⟩
      · intro y hy
        exact Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hy).1,
          (Finset.mem_filter.mp hy).2.le.trans (not_lt.mp hn)⟩
      · intro he
        have hm : x ∈ S.filter (· ≤ x) := Finset.mem_filter.mpr ⟨hx, le_rfl⟩
        rw [← he] at hm
        exact hn (Finset.mem_filter.mp hm).2
    have hc := Finset.card_lt_card hsub
    dsimp only [rank, next] at hr
    omega
  · intro hxh
    have hc : (S.filter (· ≤ x)).card ≤ (S.filter (· < h)).card := by
      apply Finset.card_le_card
      intro y hy
      exact Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hy).1,
        (Finset.mem_filter.mp hy).2.trans_lt hxh⟩
    exact Nat.lt_succ_of_le hc

theorem rank_congr_below {S T : Finset ExtOrd} {h x : ExtOrd}
    (hst : ∀ y, y < h → (y ∈ S ↔ y ∈ T)) (hx : x < h) : rank S x = rank T x := by
  classical
  unfold rank
  congr 1
  ext y
  simp only [Finset.mem_filter]
  exact and_congr_left (fun hy => hst y (hy.trans_lt hx))

open Classical in
theorem below_eq {S T : Finset ExtOrd} {h : ExtOrd}
    (hst : ∀ y, y < h → (y ∈ S ↔ y ∈ T)) : S.filter (· < h) = T.filter (· < h) := by
  ext y
  simp only [Finset.mem_filter]
  exact and_congr_left (hst y)

theorem level_agree_below {S T : Finset ExtOrd} {C h : ExtOrd}
    (hst : ∀ y, y < h → (y ∈ S ↔ y ∈ T)) {i : ℕ} (hi : i < next S h) :
    level S C i = level T C i := by
  classical
  have he := below_eq hst
  have hn : next S h = next T h := congrArg (fun s : Finset ExtOrd => s.card + 1) he
  have hiS : ¬S.card < i := by have := next_le S h; omega
  have hiT : ¬T.card < i := by have := next_le T h; omega
  rw [level, ite_eq_right hiS, level, ite_eq_right hiT]
  congr 1
  ext x
  constructor
  · intro hx
    obtain ⟨hxS, hr⟩ := Finset.mem_filter.mp hx
    have hxh := (rank_lt_next hxS).mp (hr.trans_lt hi)
    exact Finset.mem_filter.mpr ⟨(hst x hxh).mp hxS,
      (rank_congr_below hst hxh) ▸ hr⟩
  · intro hx
    obtain ⟨hxT, hr⟩ := Finset.mem_filter.mp hx
    have hxh := (rank_lt_next hxT).mp (hr.trans_lt (hn ▸ hi))
    exact Finset.mem_filter.mpr ⟨(hst x hxh).mpr hxT,
      (rank_congr_below hst hxh).symm ▸ hr⟩

theorem level_reaches (S : Finset ExtOrd) {C h : ExtOrd} (hh : h ≤ C) :
    h ≤ level S C (next S h) := by
  classical
  by_cases hc : S.card < next S h
  · rw [level, ite_eq_left hc]
    exact hh
  · have hn : (S.filter (h ≤ ·)).Nonempty := by
      by_contra hn
      have he : S.filter (· < h) = S := by
        apply Finset.filter_eq_self.mpr
        intro x hx
        by_contra hnx
        exact hn ⟨x, Finset.mem_filter.mpr ⟨hx, not_lt.mp hnx⟩⟩
      apply hc
      simp only [next, he]
      omega
    let x := (S.filter (h ≤ ·)).min' hn
    have hxm := Finset.min'_mem (S.filter (h ≤ ·)) hn
    have hxS : x ∈ S := (Finset.mem_filter.mp hxm).1
    have hxh : h ≤ x := (Finset.mem_filter.mp hxm).2
    have he : S.filter (· ≤ x) = insert x (S.filter (· < h)) := by
      ext y
      constructor
      · intro hy
        obtain ⟨hyS, hyx⟩ := Finset.mem_filter.mp hy
        by_cases hyh : y < h
        · exact Finset.mem_insert_of_mem (Finset.mem_filter.mpr ⟨hyS, hyh⟩)
        · exact Finset.mem_insert.mpr (Or.inl (le_antisymm hyx
            (Finset.min'_le _ y (Finset.mem_filter.mpr ⟨hyS, not_lt.mp hyh⟩))))
      · intro hy
        rcases Finset.mem_insert.mp hy with rfl | hy
        · exact Finset.mem_filter.mpr ⟨hxS, le_rfl⟩
        · exact Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hy).1,
            (Finset.mem_filter.mp hy).2.le.trans hxh⟩
    have hr : rank S x = next S h := by
      rw [rank, he, Finset.card_insert_of_notMem]
      · rfl
      · intro hx
        exact (not_lt_of_ge hxh) (Finset.mem_filter.mp hx).2
    rw [← hr, level_rank hxS]
    exact hxh

variable {X : Type*} [Fintype X]

open Classical in
def values (p : X → ExtOrd) : Finset ExtOrd := (Finset.univ.image p).erase ⊥

theorem mem_values {p : X → ExtOrd} {x : ExtOrd} :
    x ∈ values p ↔ x ≠ ⊥ ∧ ∃ d, p d = x := by
  classical
  simp only [values, Finset.mem_erase, Finset.mem_image, Finset.mem_univ, true_and]

theorem bot_not_values (p : X → ExtOrd) : ⊥ ∉ values p := by
  rw [mem_values]
  simp only [ne_eq, not_true_eq_false, false_and, not_false_eq_true]

theorem values_card_le (p : X → ExtOrd) : (values p).card ≤ Fintype.card X := by
  classical
  exact (Finset.card_le_card (Finset.erase_subset _ _)).trans
    ((Finset.card_image_le).trans_eq (Finset.card_univ))

def fieldRank (p : X → ExtOrd) (d : X) : ℕ := rank (values p) (p d)

theorem fieldRank_le (p : X → ExtOrd) (d : X) : fieldRank p d ≤ Fintype.card X :=
  (rank_le_card _ _).trans (values_card_le p)

theorem field_readback (p : X → ExtOrd) (C : ExtOrd) (d : X) :
    level (values p) C (fieldRank p d) = p d := by
  by_cases hz : p d = ⊥
  · simp only [fieldRank, hz, rank_bot (bot_not_values p), level_zero]
  · exact level_rank (mem_values.mpr ⟨hz, d, rfl⟩) C

theorem values_bound {p : X → ExtOrd} {C : ExtOrd} (hC : ∀ d, p d ≤ C) :
    ∀ x ∈ values p, x ≤ C := by
  intro x hx
  obtain ⟨_, d, rfl⟩ := mem_values.mp hx
  exact hC d

theorem level_visible {p : X → ExtOrd} {C : ExtOrd} (hp : ∀ d, SelfVis 1 (p d))
    (hC : SelfVis 1 C) (i : ℕ) : SelfVis 1 (level (values p) C i) := by
  rcases level_supported (values p) C i with hz | hv | hc
  · rw [hz]; exact selfVis_bot 1
  · obtain ⟨_, d, hd⟩ := mem_values.mp hv
    rw [← hd]; exact hp d
  · rw [hc]; exact hC

private theorem eq_of_capped_lt {x y h : ExtOrd} (he : min x h = min y h) (hx : x < h) :
    x = y := by
  rw [min_eq_left hx.le] at he
  by_cases hy : y ≤ h
  · simpa only [min_eq_left hy] using he
  · rw [min_eq_right (not_le.mp hy).le] at he
    exact (ne_of_lt hx he).elim

theorem values_agree_below {p q : X → ExtOrd} {h : ExtOrd}
    (hag : ∀ d, min (p d) h = min (q d) h) :
    ∀ x, x < h → (x ∈ values p ↔ x ∈ values q) := by
  intro x hx
  rw [mem_values, mem_values]
  constructor
  · rintro ⟨hz, d, hd⟩
    refine ⟨hz, d, ?_⟩
    exact (eq_of_capped_lt (hag d) (hd ▸ hx)).symm.trans hd
  · rintro ⟨hz, d, hd⟩
    refine ⟨hz, d, ?_⟩
    exact (eq_of_capped_lt (hag d).symm (hd ▸ hx)).symm.trans hd

/-- Capped scalar agreement constructs the common rank prefix. -/
theorem fieldRank_agreement {p q : X → ExtOrd} {h : ExtOrd} (hh : ⊥ < h)
    (hag : ∀ d, min (p d) h = min (q d) h) :
    FiniteProfileControllers.Agree (fieldRank p) (fieldRank q) (next (values p) h) := by
  have hs := values_agree_below hag
  have hn : next (values p) h = next (values q) h :=
    congrArg (fun s : Finset ExtOrd => s.card + 1) (below_eq hs)
  intro d
  by_cases hd : p d < h
  · have he := eq_of_capped_lt (hag d) hd
    exact congrArg (fun n => min n (next (values p) h))
      ((rank_congr_below hs hd).trans (congrArg (rank (values q)) he))
  · have hph : h ≤ p d := not_lt.mp hd
    have hqh : h ≤ q d := by
      have he := hag d
      rw [min_eq_right hph] at he
      exact he.le.trans (min_le_left _ _)
    have hpv : p d ∈ values p := mem_values.mpr ⟨ne_of_gt (hh.trans_le hph), d, rfl⟩
    have hqv : q d ∈ values q := mem_values.mpr ⟨ne_of_gt (hh.trans_le hqh), d, rfl⟩
    have hpr : next (values p) h ≤ fieldRank p d :=
      not_lt.mp (fun hr => hd ((rank_lt_next hpv).mp hr))
    have hqr : next (values p) h ≤ fieldRank q d := by
      rw [hn]
      exact not_lt.mp (fun hr => (not_lt_of_ge hqh) ((rank_lt_next hqv).mp hr))
    rw [min_eq_right hpr, min_eq_right hqr]

/-- Both ladders reach the cap at a constructed common rank and agree
literally at all preceding rungs. No rank-cut hypothesis is supplied. -/
theorem common_rank_cut {p q : X → ExtOrd} {C h : ExtOrd}
    (hh : ⊥ < h) (hC : h ≤ C) (hag : ∀ d, min (p d) h = min (q d) h) :
    ∃ k, 0 < k ∧ k ≤ Fintype.card X + 1 ∧
      FiniteProfileControllers.Agree (fieldRank p) (fieldRank q) k ∧
      h ≤ level (values p) C k ∧ h ≤ level (values q) C k ∧
      ∀ i, i < k → level (values p) C i = level (values q) C i := by
  have hs := values_agree_below hag
  have hn : next (values p) h = next (values q) h :=
    congrArg (fun s : Finset ExtOrd => s.card + 1) (below_eq hs)
  refine ⟨next (values p) h, by unfold next; omega,
    (next_le _ _).trans (Nat.add_le_add_right (values_card_le p) 1),
    fieldRank_agreement hh hag, level_reaches _ hC, ?_, ?_⟩
  · rw [hn]
    exact level_reaches _ hC
  · exact fun _ hi => level_agree_below hs hi

variable {L : ℕ} {Q : Type*} [Finite Q] (profile : Q → X → ℕ)

/-- A selected table section. The anchor's ranks will be identified with
the ranks of the scalar input in the readback and prefix theorems. -/
def render (a : Q) (p : X → ExtOrd) (C : ExtOrd) :
    SupportLadderRows.Point L X Q → ExtOrd :=
  SupportLadderRows.image profile a (level (values p) C)

theorem render_lawful (a : Q) {p : X → ExtOrd} {C : ExtOrd}
    (hp : ∀ d, SelfVis 1 (p d)) (hvis : SelfVis 1 C) (hC : ∀ d, p d ≤ C) :
    SupportLadderRows.Lawful profile (render (L := L) profile a p C) := by
  have hb := values_bound hC
  by_cases hz : C = ⊥
  · have he : render (L := L) profile a p C = fun _ => ⊥ := by
      funext v
      exact le_bot_iff.mp ((level_le hb _).trans_eq hz)
    rw [he]
    exact ⟨fun _ => selfVis_bot _, fun _ => by
      simp only [min_self]
      exact TransformsTo.to_bot _⟩
  · exact SupportLadderRows.image_lawful a _ (level_mono hb) (level_zero _ _)
      (level_visible hp hvis) (fun _ hi _ => level_pos (bot_not_values p) hb hz hi)

omit [Finite Q] in
/-- Scalar prefixes determine every physical rung and shadow cap, even
when the profiles reorder or split ties above the cap. -/
theorem render_cap_agreement {a b : Q} {p q : X → ExtOrd} {C h : ExtOrd}
    (hL : Fintype.card X + 1 ≤ L)
    (ha : ∀ d, profile a d = fieldRank p d) (hb : ∀ d, profile b d = fieldRank q d)
    (hp : ∀ d, p d ≤ C) (hq : ∀ d, q d ≤ C) (hC : h ≤ C)
    (hag : ∀ d, min (p d) h = min (q d) h) (v : SupportLadderRows.Point L X Q) :
    min (render profile a p C v) h = min (render profile b q C v) h := by
  by_cases hz : h = ⊥
  · simp only [hz, min_eq_right bot_le]
  · obtain ⟨k, _, hk, hr, hkp, hkq, he⟩ := common_rank_cut (bot_lt_iff_ne_bot.mpr hz) hC hag
    have hcut : k ≤ FiniteProfileControllers.cut L (profile a) (profile b) := by
      apply FiniteProfileControllers.le_cut (hk.trans hL)
      intro d
      rw [ha d, hb d]
      exact hr d
    exact SupportLadderRows.cap_agreement a b hcut (level (values p) C) (level (values q) C)
      (level_mono (values_bound hp)) (level_mono (values_bound hq)) hkp hkq
      (fun i hi => congrArg (fun x => min x h) (he i hi)) v

end
end VaughtConjecture.Knight.LadderScalarRendering

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.ReceivingLadderExtraction
section _Consolidated_015

/-! # Whole lower-coordinate extraction from actual receiving sections

Availability at a mixed grade-one index chooses an actual rung or shadow.
Its parent dominates it, and a maximal parent leaf therefore dominates every
present original field, the request and both eligible ladder copies. The
faithful witness of that leaf recovers all those coordinates simultaneously.

This is an arbitrary target-local input theorem conditional only on the
literal lower-row formula. No selected-display coverage, normalized ambient,
or extension of the ambient to the whole scheme is assumed. Upper rows and
the lawfulness of a newly constructed output remain separate obligations.

Ported unchanged from the reviewer's branch `rounded-meet-extension` at `78e0bf8` (the mixed
receiving candidate, its recognition, readouts, caps, constructed localities and availability;
V-C discharges the private-projection premise of `mixed_lift_of_private`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.ReceivingLadderCarrier

open Transform Value ExtOrd

variable {L : ℕ} {X Q U : Type*} [Fintype X] [Fintype Q] [Fintype U]
  (C : CellScheme (ι := Fin 2) Finset.univ) (hC : C.plan = privatePlan)
  (field : Cell C → X) (request : X) (profile : Q → X → ℕ)

local notation "D" => scheme (L := L) (X := X) (Q := Q) (U := U) C hC
local notation "T" => SupportLadderRows.Point L X Q

/-- A single actual serving leaf reads the complete physical lower vector,
not merely the named fields or the maximum of the shadows. -/
theorem exists_lowerShapeBelow [Nonempty Q] (hL : 0 < L)
    (hbound : ∀ a x, profile a x ≤ L)
    {BJ : Finset (Fin 3) × ℕ} (b : Bool) (hb : GradedLe (scope b, 1) BJ)
    (sem : Semantics D) (hrows : HasLadderRows C hC field request profile sem)
    (p : (D).below BJ → ExtOrd) (hp : RespectsSemanticsBelow sem BJ p) :
    ∃ a f, Monotone f ∧ f 0 = ⊥ ∧ (∀ i, SelfVis 1 (f i)) ∧
      ∀ d : (D).below (scope b, 1),
        p ⟨d.1, d.2.trans hb⟩ = lowerImage C hC field request profile a f d.1 := by
  let q : T → ExtOrd := fun v => p (tableAt C hC b hb v)
  have hq : SupportLadderRows.Lawful profile q :=
    lawful_tableBelow C hC field request profile b hb sem hrows p hp
  obtain ⟨a, ha⟩ := Finite.exists_max (fun a : Q => q (SupportLadderRows.leaf hL a))
  let owner := tableAt (X := X) (U := U) C hC b hb (SupportLadderRows.leaf hL a)
  have htable (v : T) : q v ≤ p owner :=
    (hq.le_parent hbound hL v).trans (ha (SupportLadderRows.parent v))
  have hdom (d : (D).below ((D).cell owner.1)) :
      p (CellScheme.below.incl owner d) ≤ p owner := by
    have hg : (D).grade d.1 = (D).grade owner.1 := by
      exact (below_ladder_grade C hC b (SupportLadderRows.leaf hL a) d).trans
        (ladder_grade C hC b (SupportLadderRows.leaf hL a)).symm
    obtain ⟨e, he, hde⟩ := hp.availability (CellScheme.below.incl owner d) owner d.2.1 hg
    have hei : (D).cell e.1 = (scope b, 1) := he.trans (added_index C hC _)
    obtain ⟨v, hv⟩ := at_ladder_index C hC b e.1 hei
    have hev : e = tableAt C hC b hb v := Subtype.ext hv
    rw [hev] at hde
    exact hde.trans (htable v)
  obtain ⟨g, σ, _, hg, h0, hm, h5, hr⟩ := hp.locality owner
  let f : ℕ → ExtOrd := fun i => min (σ (SupportLadderRows.source L i)) (g 1)
  refine ⟨a, f, fun _ _ h => min_le_min_right _ (hm (SupportLadderRows.source_mono L h)),
    ?_, ?_, ?_⟩
  · simp only [f, SupportLadderRows.source_zero, h0, min_bot_left]
  · intro i
    change SelfVis 1 (min (σ (SupportLadderRows.source L i)) (g 1))
    by_cases hi : σ (SupportLadderRows.source L i) ≤ g 1
    · rw [min_eq_left hi]
      have he := h5 (SupportLadderRows.source L i) 1 hi 1 le_rfl
      rw [SupportLadderRows.source_visible L i] at he
      exact he.symm
    · rw [min_eq_right (not_le.mp hi).le]
      exact (hg 1).symm
  · intro d
    let x : (D).below ((D).cell owner.1) :=
      ⟨d.1, by change GradedLe ((D).cell d.1) ((D).cell (added C hC _))
               rw [added_index]; exact d.2⟩
    have hx := hr x
    dsimp only at hx
    rw [min_eq_left (hdom x)] at hx
    change p (CellScheme.below.incl owner x) =
      min (σ (sem.E owner.1 x)) (g ((D).grade x.1)) at hx
    have hrw : sem.E owner.1 x =
        ladderRow C hC field request profile (SupportLadderRows.leaf hL a) x.1 :=
      hrows b (SupportLadderRows.leaf hL a) x
    rw [below_ladder_grade C hC b (SupportLadderRows.leaf hL a) x, hrw] at hx
    rw [ladderRow, SupportLadderRows.ceiling_leaf] at hx
    exact hx

end VaughtConjecture.Knight.ReceivingLadderCarrier

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.ReceivingLadderBaseCut
section _Consolidated_016

/-! # The active grade-one cut on the installed long ladder

An arbitrary lawful lower ambient supplies a faithful whole-coordinate chart.
An active original coordinate puts the first reaching rank strictly below the
spare tip. Thus every reading below the cut is short, although the complete
leaf row is not. No canonical-ambient or selected-display hypothesis is used.

This is the low/high receipt part of the grade-one base, not its replacement
anchor construction or a scope-raising lifting theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingLadderBaseCut
open Transform Value ExtOrd ReceivingLadderCarrier SharpWitnessComposition
noncomputable section

variable {L : ℕ} {X Q U : Type*} [Fintype X] [Fintype Q] [Fintype U]
  (C : CellScheme (ι := Fin 2) Finset.univ) (hC : C.plan = privatePlan)
  (field : Cell C → X) (request : X) (profile : Q → X → ℕ)

local notation "D" => scheme (L := L) (X := X) (Q := Q) (U := U) C hC
local notation "idx" => lowerIndex (L := L) (U := U) C hC field request profile
local notation "src" => fun a d => SupportLadderRows.source L (idx a d)

theorem index_bound (hbound : ∀ a x, profile a x ≤ L) (a : Q) (d : Cell D) :
    idx a d ≤ L := by
  cases hv : view C hC d with
  | inl c => simpa only [lowerIndex, hv] using hbound a (field c)
  | inr z =>
    cases z with
    | request => simpa only [lowerIndex, hv] using hbound a request
    | ladder b v =>
      simpa only [lowerIndex, hv] using SupportLadderRows.index_le (profile := profile) a v
    | upper b a node => simp only [lowerIndex, hv, Nat.zero_le]
    | apex => simp only [lowerIndex, hv, Nat.zero_le]

/-- Availability and actual leaf locality give an exact, bounded faithful
chart on the whole lower domain, including unused rungs and both copies. -/
theorem exists_chart [Nonempty Q] (hL : 0 < L) (hbound : ∀ a x, profile a x ≤ L)
    (b : Bool) (sem : Semantics D)
    (hrows : HasLadderRows C hC field request profile sem)
    {q : (D).below (scope b, 1) → ExtOrd}
    (hq : RespectsSemanticsBelow sem (scope b, 1) q) :
    ∃ a σ, Witness (gTop 1) σ ∧
      (∀ x, σ x ≤ q (tableAt C hC b (GradedLe.refl _) (SupportLadderRows.leaf hL a))) ∧
      ∀ d, σ (src a d.1) = q d := by
  obtain ⟨a, f, hf, _, _, hread⟩ := exists_lowerShapeBelow C hC field request profile
    hL hbound b (GradedLe.refl _) sem hrows q hq
  let c := tableAt (X := X) (U := U) C hC b (GradedLe.refl _) (SupportLadderRows.leaf hL a)
  have hleaf : q c = f L := by
    have hh := hread c
    simpa only [c, tableAt, lowerImage, lowerIndex, view_added,
      SupportLadderRows.index_leaf, FiniteProfileControllers.cut_refl] using hh
  have hdom (d : (D).below (scope b, 1)) : q d ≤ q c := by
    exact (hread d).trans_le
      ((hf (index_bound C hC field request profile hbound a d.1)).trans_eq hleaf.symm)
  let self : (D).below ((D).cell c.1) := ⟨c.1, GradedLe.refl _⟩
  let qloc : (D).below ((D).cell c.1) → ExtOrd := fun d => q (CellScheme.below.incl c d)
  have hm : ∀ d : (D).below ((D).cell c.1), (D).grade d.1 ≤ (D).grade self.1 := fun d => d.2.2
  have hv : SelfVis ((D).grade self.1) (qloc self) := (hq.orderly c).symm
  obtain ⟨σ, hσ, hboundσ, hr⟩ := exists_bounded_exact_capped_witness hm hv (hq.locality c)
  have hcgrade : (D).grade c.1 = 1 := ladder_grade C hC b _
  refine ⟨a, σ, hcgrade ▸ hσ, hboundσ, ?_⟩
  intro d
  let e : (D).below ((D).cell c.1) :=
    ⟨d.1, by change GradedLe ((D).cell d.1) ((D).cell (added C hC _))
             rw [added_index]; exact d.2⟩
  have he := hr e
  have hrow : sem.E c.1 e = src a d.1 := by
    calc
      sem.E c.1 e = ladderRow C hC field request profile (SupportLadderRows.leaf hL a) e.1 :=
        hrows b (SupportLadderRows.leaf hL a) e
      _ = src a d.1 := by rw [ladderRow, SupportLadderRows.ceiling_leaf]; rfl
  rw [hrow] at he
  exact he.trans (min_eq_left (hdom d))

theorem source_short_of_rank_lt {i : ℕ} (hi : i < L) :
    Short 1 (SupportLadderRows.source L i) := by
  rw [SupportLadderRows.source_short hi.le (Or.inl hi)]
  unfold SlotControllerFamily.value
  split_ifs
  · exact Or.inl rfl
  · exact Or.inr (Or.inr ⟨_, rfl, by rw [finitePart_mul_add]⟩)

/-- The first reaching rank is constructed, not supplied. Its strict bound
comes from an active original field, not from shortness of the long leaf. -/
theorem exists_first_cut {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop 1) σ)
    {γ : ExtOrd} (hpos : ⊥ < γ) {t : ℕ} (ht : t < L)
    (hactive : γ ≤ σ (SupportLadderRows.source L t)) :
    ∃ k, 0 < k ∧ k ≤ t ∧
      γ ≤ σ (SupportLadderRows.source L k) ∧
      (∀ i, i < k → σ (SupportLadderRows.source L i) < γ) ∧
      (∀ i, SupportLadderRows.source L i < SupportLadderRows.source L k →
        Short 1 (SupportLadderRows.source L i)) ∧
      ∀ i, σ (SupportLadderRows.source L i) < γ →
        SupportLadderRows.source L i < SupportLadderRows.source L k := by
  classical
  have hex : ∃ k, γ ≤ σ (SupportLadderRows.source L k) := ⟨t, hactive⟩
  let k := Nat.find hex
  have hk : γ ≤ σ (SupportLadderRows.source L k) := Nat.find_spec hex
  have hkt : k ≤ t := Nat.find_min' hex hactive
  have hkpos : 0 < k := by
    by_contra hn
    have he : k = 0 := by omega
    rw [he, SupportLadderRows.source_zero, hσ.bot] at hk
    exact (not_le_of_gt hpos) hk
  refine ⟨k, hkpos, hkt, hk, fun i hi => not_le.mp (Nat.find_min hex hi), ?_, ?_⟩
  · intro i hi
    have hik : i < k := by
      by_contra hn
      exact (not_le_of_gt hi) (SupportLadderRows.source_mono L (not_lt.mp hn))
    exact source_short_of_rank_lt ((hik.trans_le hkt).trans ht)
  · intro i hi
    by_contra hn
    exact (not_le_of_gt hi) (hk.trans (hσ.mono (not_lt.mp hn)))

/-- The cap calculation only needs receipts on short readings below the
active cut. Long tips and every spare coordinate use cut reach instead. -/
theorem caps_of_short_prefix {Y : Type*} {u v : Y → ExtOrd} {δ γ : ExtOrd}
    {σ μ : ExtOrd → ExtOrd} (hσ : Monotone σ) (hμ : Monotone μ)
    (hσδ : γ ≤ σ δ) (hμδ : γ ≤ μ δ)
    (hprefix : ∀ d, min (v d) δ = min (u d) δ)
    (hlow : ∀ d, u d < δ → Short 1 (u d))
    (hread : ∀ x, Short 1 x → x < δ → min (μ x) γ = min (σ x) γ) :
    ∀ d, min (μ (v d)) γ = min (σ (u d)) γ := by
  intro d
  by_cases hd : u d < δ
  · have he : v d = u d := by
      have hh := hprefix d
      rw [min_eq_left hd.le] at hh
      exact (min_eq_iff.mp hh).elim (fun h => h.1) (fun h => False.elim (ne_of_lt hd h.1.symm))
    rw [he]
    exact hread _ (hlow d hd) hd
  · have hu : δ ≤ u d := not_lt.mp hd
    have hv : δ ≤ v d := by
      apply min_eq_right_iff.mp
      exact (hprefix d).trans (min_eq_right hu)
    rw [min_eq_right (hμδ.trans (hμ hv)), min_eq_right (hσδ.trans (hσ hu))]

end
end VaughtConjecture.Knight.ReceivingLadderBaseCut

end

end _Consolidated_016

-- Source: VaughtConjecture.Knight.ReceivingLadderSources
section _Consolidated_017

/-! # Constructed complete sources on the mixed receiving carrier

The first upper layer of new16 is evaluated on actual occurrences. Original
fields are literal, all ladder rungs and shadows use the constructed
ceiling-filled renderer, and upper leaves and numerical nodes use weighted
common-grid cuts. Both mixed copies remain distinct.

Scalar prefix agreement now implies agreement of the entire source, including
every unused rung and every weighted column. Its supported range also makes
prefix-fixing decoding preserve every coordinate. Neither theorem assumes a
completed lower vector. These are source-construction theorems, not a claim
that the complete semantics has been installed or is bountiful.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.ReceivingLadderSources

open Transform Value ExtOrd ReceivingLadderCarrier
open LadderScalarRendering
noncomputable section

variable {L : ℕ} {X Q U : Type*} [Fintype X] [Fintype Q] [Fintype U]
  (C : CellScheme (ι := Fin 2) Finset.univ) (hC : C.plan = privatePlan)
  (field : Cell C → X) (request high : X) (profile : Q → X → ℕ)
  (fields : U → X → ExtOrd) (anchor : U → Q) (G : Finset ExtOrd) (H : ExtOrd)

local notation "D" => scheme (L := L) (X := X) (Q := Q) (U := U) C hC

/-- Every auxiliary reading is computed from the scalar profile and fixed
catalogues. The reserved grade-three apex has a separate bottom default. -/
def source (a : U) (d : Cell D) : ExtOrd :=
  match view C hC d with
  | .inl c => fields a (field c)
  | .inr .request => fields a request
  | .inr (.ladder _ v) => render profile (anchor a) (fields a) H v
  | .inr (.upper _ b node) =>
      min (SourcePrefixRows.cut G (fields a) (fields b)) (if node then fields b high else H)
  | .inr .apex => ⊥

local notation "src" => source (L := L) C hC field request high profile fields anchor G H

@[simp] theorem source_old (a : U) (d : Cell C) : src a (old C hC d) = fields a (field d) := by
  simp only [source, view_old]

@[simp] theorem source_request (a : U) : src a (added C hC .request) = fields a request := by
  simp only [source, view_added]

@[simp] theorem source_ladder (a : U) (b : Bool) (v : SupportLadderRows.Point L X Q) :
    src a (added C hC (.ladder b v)) = render profile (anchor a) (fields a) H v := by
  simp only [source, view_added]

@[simp] theorem source_upper (a b : U) (full node : Bool) :
    src a (added C hC (.upper full b node)) =
      min (SourcePrefixRows.cut G (fields a) (fields b)) (if node then fields b high else H) := by
  simp only [source, view_added]

/-- The new node's source can be written using the serving profile's own
field, rather than the other node's field. This is a source identity. -/
theorem source_node (hbot : ⊥ ∈ G) (a b : U) (full : Bool) :
    src a (added C hC (.upper full b true)) =
      min (SourcePrefixRows.cut G (fields a) (fields b)) (fields a high) := by
  rw [source_upper]
  simpa only [ite_true, min_comm] using
    (SourcePrefixRows.agree_cut hbot (fields a) (fields b) high).symm

/-- Whole-source agreement on the actual carrier: no physical-prefix or
auxiliary-repair conclusion occurs among the hypotheses. -/
theorem source_prefix (hbot : ⊥ ∈ G) (hL : Fintype.card X + 1 ≤ L)
    (hrank : ∀ a x, profile (anchor a) x = fieldRank (fields a) x)
    (hbound : ∀ a x, fields a x ≤ H) (hgrid : ∀ h ∈ G, h ≤ H)
    {a b : U} {h : ExtOrd} (hh : h ∈ G)
    (hag : ∀ x, min (fields a x) h = min (fields b x) h) (d : Cell D) :
    min (src a d) h = min (src b d) h := by
  have hcut := SourcePrefixRows.le_cut hh hag
  cases hv : view C hC d with
  | inl c => simpa only [source, hv] using hag (field c)
  | inr z =>
    cases z with
    | request => simpa only [source, hv] using hag request
    | ladder full v =>
        simpa only [source, hv] using render_cap_agreement profile hL (hrank a) (hrank b)
          (hbound a) (hbound b) (hgrid h hh) hag v
    | upper full c node =>
        have he := congrArg (fun x => min x h)
          (SourcePrefixRows.cross_agreement hbot (fields a) (fields b) (fields c))
        simp only [min_assoc, min_eq_right hcut] at he
        simpa only [source, hv, min_right_comm] using
          congrArg (fun x => min x (if node then fields c high else H)) he
    | apex => simp only [source, hv]

theorem source_bound (hbound : ∀ a x, fields a x ≤ H) (a : U) (d : Cell D) :
    src a d ≤ H := by
  cases hv : view C hC d with
  | inl c => simpa only [source, hv] using hbound a (field c)
  | inr z =>
    cases z with
    | request => simpa only [source, hv] using hbound a request
    | ladder full v =>
        simp only [source, hv]
        exact level_le (values_bound (hbound a)) _
    | upper full b node =>
        simp only [source, hv]
        apply (min_le_right _ _).trans
        cases node <;> simp only [Bool.false_eq_true, ite_false, ite_true]
        · exact le_rfl
        · exact hbound b high
    | apex => simpa only [source, hv] using (bot_le : (⊥ : ExtOrd) ≤ H)

/-- All current and lower source values are scalar values, grid points or
bottom. In particular spare rungs consume only the reserved ceiling. -/
theorem source_supported (hbot : ⊥ ∈ G) (hH : H ∈ G)
    (j : ℕ) (a : U) (d : Cell D) :
    SourcePrefixRows.Supported G j (fields a) (src a d) := by
  cases hv : view C hC d with
  | inl c =>
      simp only [source, hv]
      exact Or.inr (Or.inr (Or.inl ⟨field c, rfl⟩))
  | inr z =>
    cases z with
    | request =>
        simp only [source, hv]
        exact Or.inr (Or.inr (Or.inl ⟨request, rfl⟩))
    | ladder full v =>
        simp only [source, hv]
        change SourcePrefixRows.Supported G j (fields a)
          (LadderScalarRendering.level (values (fields a)) H (SupportLadderRows.index profile (anchor a) v))
        rcases level_supported (values (fields a)) H
          (SupportLadderRows.index profile (anchor a) v) with hz | hp | hc
        · exact Or.inl hz
        · obtain ⟨_, x, hx⟩ := mem_values.mp hp
          exact Or.inr (Or.inr (Or.inl ⟨x, hx.symm⟩))
        · exact Or.inr (Or.inl (hc.symm ▸ hH))
    | upper full b node =>
        have he : src a d = min (SourcePrefixRows.cut G (fields a) (fields b))
            (if node then fields a high else H) := by
          cases node
          · simp only [source, hv, Bool.false_eq_true, ite_false]
          · simpa only [source, hv, ite_true, min_comm] using
              (SourcePrefixRows.agree_cut hbot (fields a) (fields b) high).symm
        rw [he]
        rcases le_total (SourcePrefixRows.cut G (fields a) (fields b))
            (if node then fields a high else H) with hl | hr
        · rw [min_eq_left hl]
          exact Or.inr (Or.inl (SourcePrefixRows.cut_mem hbot _ _))
        · rw [min_eq_right hr]
          cases node
          · exact Or.inr (Or.inl hH)
          · exact Or.inr (Or.inr (Or.inl ⟨high, rfl⟩))
    | apex =>
        simp only [source, hv]
        exact Or.inl rfl

/-- The restriction to every actual ladder copy is a lawful table section,
including its long rows. Original-owner incidences are not asserted here. -/
theorem source_ladder_lawful (hvis : ∀ a x, SelfVis 1 (fields a x))
    (hH : SelfVis 1 H) (hbound : ∀ a x, fields a x ≤ H) (a : U) (b : Bool) :
    SupportLadderRows.Lawful profile
      (fun v => src a (added C hC (.ladder b v))) := by
  have he : (fun v => src a (added C hC (.ladder b v))) =
      render (L := L) profile (anchor a) (fields a) H :=
        funext (source_ladder _ _ _ _ _ _ _ _ _ _ a b)
  rw [he]
  exact render_lawful profile (anchor a) (hvis a) hH (hbound a)

/-- Prefix-fixing decoding retains all old physical caps of the constructed
replacement source. The grid and field receipts are the only scalar inputs. -/
theorem decoded_source_prefix (hbot : ⊥ ∈ G) (hH : H ∈ G)
    (hL : Fintype.card X + 1 ≤ L)
    (hrank : ∀ a x, profile (anchor a) x = fieldRank (fields a) x)
    (hbound : ∀ a x, fields a x ≤ H) (hgrid : ∀ h ∈ G, h ≤ H)
    {a b : U} {h : ExtOrd} (hhG : h ∈ G) {j : ℕ} (hh : SelfVis j h)
    (hag : ∀ x, min (fields a x) h = min (fields b x) h)
    {ν : ExtOrd → ExtOrd} (hν : Witness (gTop j) ν)
    (hfixG : ∀ t ∈ G, t < h → ν t = t)
    (hfix : ∀ x, fields b x < h → ν (fields b x) = fields b x)
    (hreach : h ≤ ν h) (d : Cell D) : min (ν (src b d)) h = min (src a d) h := by
  have he := SourcePrefixRows.decode_supported_prefix hν hh hfixG hfix hreach
    (source_supported (L := L) C hC field request high profile fields anchor G H hbot hH j b)
  exact (he d).trans (source_prefix C hC field request high profile fields anchor G H
    hbot hL hrank hbound hgrid hhG hag d).symm

end
end VaughtConjecture.Knight.ReceivingLadderSources

end

end _Consolidated_017

-- Source: VaughtConjecture.Knight.ReceivingLadderUpperRows
section _Consolidated_018

/-! # Weighted rows on actual receiving upper domains

Every upper owner uses its complete constructed source, capped at its own
weight. The two mixed copies remain distinct. Orderliness, coding and every
upper-to-upper faithful incidence are proved on the actual lower domains.
Original-owner and ladder incidences remain separate from these results.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.ReceivingLadderCarrier

open Transform Value ExtOrd

variable {L : ℕ} {X Q U : Type*} [Fintype X] [Fintype Q] [Fintype U]
  (C : CellScheme (ι := Fin 2) Finset.univ) (hC : C.plan = privatePlan)

local notation "D" => scheme (L := L) (X := X) (Q := Q) (U := U) C hC

@[simp] theorem upper_grade (b : Bool) (a : U) (node : Bool) :
    (D).grade (added C hC (.upper b a node)) = 2 :=
  congrArg Prod.snd (added_index C hC (.upper b a node))

/-- Every grade-two owner at a mixed index is one of its actual leaves or nodes. -/
theorem at_upper_index (b : Bool) (d : Cell D) (hd : (D).cell d = (scope b, 2)) :
    ∃ a node, d = added C hC (.upper b a node) := by
  rcases cell_cases C hC d with ⟨a, rfl⟩ | ⟨x, rfl⟩
  · have he := congrArg Prod.fst hd
    rw [old_index] at he
    change (C.scope a).image Fin.castSuccEmb = scope b at he
    obtain ⟨i, _, hi⟩ := Finset.mem_image.mp (he.symm ▸ fresh_scope b)
    have hv := congrArg Fin.val hi
    have hil := i.isLt
    change i.val = 2 at hv
    omega
  · rw [added_index] at hd
    cases x with
    | request => exact (by decide : (1 : ℕ) ≠ 2) (congrArg Prod.snd hd) |>.elim
    | ladder _ _ => exact (by decide : (1 : ℕ) ≠ 2) (congrArg Prod.snd hd) |>.elim
    | upper b' a node =>
        have he : b' = b := (by decide : ∀ x y : Bool, scope x = scope y → x = y)
          b' b (congrArg Prod.fst hd)
        subst b'
        exact ⟨a, node, rfl⟩
    | apex => exact (by decide : (3 : ℕ) ≠ 2) (congrArg Prod.snd hd) |>.elim

end VaughtConjecture.Knight.ReceivingLadderCarrier

namespace VaughtConjecture.Knight.ReceivingLadderUpperRows

open Transform Value ExtOrd ReceivingLadderCarrier LadderScalarRendering
noncomputable section

variable {L : ℕ} {X Q U : Type*} [Fintype X] [Fintype Q] [Fintype U]
  (C : CellScheme (ι := Fin 2) Finset.univ) (hC : C.plan = privatePlan)
  (field : Cell C → X) (request high : X) (profile : Q → X → ℕ)
  (fields : U → X → ExtOrd) (anchor : U → Q) (G : Finset ExtOrd) (H : ExtOrd)

local notation "D" => scheme (L := L) (X := X) (Q := Q) (U := U) C hC
local notation "src" =>
  ReceivingLadderSources.source (L := L) C hC field request high profile fields anchor G H

def weight (a : U) (node : Bool) : ExtOrd := if node then fields a high else H

/-- The new owner's actual row, not a source vector supplied by a completion hypothesis. -/
def row (a : U) (node : Bool) (d : Cell D) : ExtOrd :=
  min (src a d) (weight high fields H a node)

local notation "row₀" => row (L := L) C hC field request high profile fields anchor G H

omit [Fintype X] [Fintype U] in
theorem weight_le (hbound : ∀ a x, fields a x ≤ H) (a : U) (node : Bool) :
    weight high fields H a node ≤ H := by
  cases node
  · exact le_rfl
  · exact hbound a high

omit [Fintype X] [Fintype U] in
theorem weight_visible (hhigh : ∀ a, SelfVis 2 (fields a high)) (hH : SelfVis 2 H)
    (a : U) (node : Bool) : SelfVis 2 (weight high fields H a node) := by
  cases node
  · exact hH
  · exact hhigh a

theorem source_visible (hbot : ⊥ ∈ G) (hG : ∀ h ∈ G, SelfVis 2 h)
    (hH : SelfVis 2 H) (hfields : ∀ a x, SelfVis 1 (fields a x))
    (hold : ∀ a c, SelfVis (C.grade c) (fields a (field c)))
    (hhigh : ∀ a, SelfVis 2 (fields a high)) (a : U) (d : Cell D) :
    SelfVis ((D).grade d) (src a d) := by
  rcases ReceivingLadderCarrier.cell_cases C hC d with ⟨c, rfl⟩ | ⟨z, rfl⟩
  · rw [ReceivingLadderSources.source_old]
    simpa only [CellScheme.grade, old_index] using hold a c
  · cases z with
    | request =>
        rw [ReceivingLadderSources.source_request]
        simpa only [CellScheme.grade, added_index, ReceivingLadderCarrier.newIndex] using hfields a request
    | ladder b v =>
        rw [ReceivingLadderSources.source_ladder, ladder_grade]
        exact level_visible (hfields a) (hH.mono (by decide)) _
    | upper b c node =>
        rw [ReceivingLadderSources.source_upper, upper_grade]
        exact selfVis_min (hG _ (SourcePrefixRows.cut_mem hbot _ _))
          (weight_visible high fields H hhigh hH c node)
    | apex => simpa only [ReceivingLadderSources.source, view_added] using
        (selfVis_bot ((D).grade (added C hC .apex)))

theorem row_orderly (hbot : ⊥ ∈ G) (hG : ∀ h ∈ G, SelfVis 2 h)
    (hH : SelfVis 2 H) (hfields : ∀ a x, SelfVis 1 (fields a x))
    (hold : ∀ a c, SelfVis (C.grade c) (fields a (field c)))
    (hhigh : ∀ a, SelfVis 2 (fields a high)) (b : Bool) (a : U) (node : Bool) :
    IsOrderly (fun d : (D).below ((D).cell (added C hC (.upper b a node))) =>
      (D).grade d.1) (fun d => row₀ a node d.1) := by
  intro d
  apply (selfVis_min
    (source_visible C hC field request high profile fields anchor G H
      hbot hG hH hfields hold hhigh a d.1) ?_).symm
  apply (weight_visible high fields H hhigh hH a node).mono
  simpa only [CellScheme.grade, added_index, ReceivingLadderCarrier.newIndex] using d.2.2

private theorem coded_min {j : ℕ} {x y : ExtOrd}
    (hx : IsCodedLabel j x) (hy : IsCodedLabel j y) : IsCodedLabel j (min x y) := by
  rcases le_total x y with h | h
  · simpa only [min_eq_left h] using hx
  · simpa only [min_eq_right h] using hy

theorem source_coded (hbot : ⊥ ∈ G) (hG : ∀ h ∈ G, IsCodedLabel 2 h)
    (hH : IsCodedLabel 2 H) (hf : ∀ a x, IsCodedLabel 2 (fields a x))
    (a : U) (d : Cell D) : IsCodedLabel 2 (src a d) := by
  cases hv : view C hC d with
  | inl c => simpa only [ReceivingLadderSources.source, hv] using hf a (field c)
  | inr z =>
    cases z with
    | request => simpa only [ReceivingLadderSources.source, hv] using hf a request
    | ladder b v =>
        simp only [ReceivingLadderSources.source, hv]
        change IsCodedLabel 2
          (LadderScalarRendering.level (values (fields a)) H (SupportLadderRows.index profile (anchor a) v))
        rcases level_supported (values (fields a)) H
          (SupportLadderRows.index profile (anchor a) v) with hz | hp | hc
        · exact Or.inl hz
        · obtain ⟨_, x, hx⟩ := mem_values.mp hp
          exact hx ▸ hf a x
        · exact hc.symm ▸ hH
    | upper b c node =>
        simp only [ReceivingLadderSources.source, hv]
        apply coded_min (hG _ (SourcePrefixRows.cut_mem hbot _ _))
        cases node
        · exact hH
        · exact hf c high
    | apex => exact Or.inl (by simp only [ReceivingLadderSources.source, hv])

theorem row_coded (hbot : ⊥ ∈ G) (hG : ∀ h ∈ G, IsCodedLabel 2 h)
    (hH : IsCodedLabel 2 H) (hf : ∀ a x, IsCodedLabel 2 (fields a x))
    (a : U) (node : Bool) (d : Cell D) : IsCodedLabel 2 (row₀ a node d) := by
  apply coded_min (source_coded C hC field request high profile fields anchor G H hbot hG hH hf a d)
  cases node
  · exact hH
  · exact hf a high

theorem row_upper (a c : U) (node full other : Bool) :
    row₀ a node (added C hC (.upper full c other)) =
      min (min (SourcePrefixRows.cut G (fields a) (fields c)) (weight high fields H c other))
        (weight high fields H a node) := by
  rw [row, ReceivingLadderSources.source_upper]
  rfl

theorem diagonal (hH : H ∈ G) (hG : ∀ h ∈ G, h ≤ H)
    (hbound : ∀ a x, fields a x ≤ H) (a : U) (node full : Bool) :
    row₀ a node (added C hC (.upper full a node)) = weight high fields H a node := by
  rw [row_upper, SourcePrefixRows.cut_refl hH hG,
    min_eq_right (weight_le high fields H hbound a node), min_self]

theorem parent_read (hH : H ∈ G) (hG : ∀ h ∈ G, h ≤ H)
    (hbound : ∀ a x, fields a x ≤ H) (a : U) (node full : Bool) :
    row₀ a node (added C hC (.upper full a false)) = weight high fields H a node := by
  rw [row_upper, SourcePrefixRows.cut_refl hH hG]
  simp only [weight, Bool.false_eq_true, ite_false, min_self]
  exact min_eq_right (weight_le high fields H hbound a node)

theorem leaf_row (hbound : ∀ a x, fields a x ≤ H) (a : U) (d : Cell D) :
    row₀ a false d = src a d :=
  min_eq_left (ReceivingLadderSources.source_bound C hC field request high profile fields anchor G H
    hbound a d)

/-- Every new owner has a faithful incidence with every other new source,
using the actual target cap, not only the global ceiling. -/
theorem upper_locality (hbot : ⊥ ∈ G) (hGvis : ∀ h ∈ G, SelfVis 2 h)
    (hH : SelfVis 2 H) (hhigh : ∀ a, SelfVis 2 (fields a high))
    (hL : Fintype.card X + 1 ≤ L)
    (hrank : ∀ a x, profile (anchor a) x = fieldRank (fields a) x)
    (hbound : ∀ a x, fields a x ≤ H) (hG : ∀ h ∈ G, h ≤ H)
    (a c : U) (node full other : Bool) :
    TransformsTo
      (fun d : (D).below ((D).cell (added C hC (.upper full c other))) => (D).grade d.1)
      (fun d => row₀ c other d.1)
      (fun d => min (row₀ a node d.1) (row₀ a node (added C hC (.upper full c other)))) := by
  let t := min (min (SourcePrefixRows.cut G (fields a) (fields c)) (weight high fields H c other))
    (weight high fields H a node)
  have ht : SelfVis 2 t := selfVis_min
    (selfVis_min (hGvis _ (SourcePrefixRows.cut_mem hbot _ _))
      (weight_visible high fields H hhigh hH c other))
    (weight_visible high fields H hhigh hH a node)
  have he : (fun d : (D).below ((D).cell (added C hC (.upper full c other))) =>
      min (row₀ c other d.1) t) =
      (fun d => min (row₀ a node d.1) (row₀ a node (added C hC (.upper full c other)))) := by
    funext d
    have ha := ReceivingLadderSources.source_prefix C hC field request high profile
      fields anchor G H hbot hL hrank hbound hG (SourcePrefixRows.cut_mem hbot _ _)
      (SourcePrefixRows.agree_cut hbot (fields a) (fields c)) d.1
    rw [row_upper]
    simp only [row, t]
    grind
  have hcap := (TransformsTo.refl (grade := fun d => (D).grade d.1) (fun d :
    (D).below ((D).cell (added C hC (.upper full c other))) => row₀ c other d.1)).cap
    (K := 2) (fun d => by simpa only [CellScheme.grade, added_index, ReceivingLadderCarrier.newIndex] using d.2.2) ht
  rw [he] at hcap
  exact hcap

/-- Exact upper-row installation only: no consistency or lifting premise. -/
def HasUpperRows (sem : Semantics D) : Prop :=
  ∀ (b : Bool) (a : U) (node : Bool)
    (d : (D).below ((D).cell (added C hC (.upper b a node)))),
    sem.E (added C hC (.upper b a node)) d = row₀ a node d.1

end
end VaughtConjecture.Knight.ReceivingLadderUpperRows

end

end _Consolidated_018

-- Source: VaughtConjecture.Knight.ReceivingLadderSemantics
section _Consolidated_019

/-! # Installed mixed receiving rows

The semantics is built from the old private rows, the fixed long ladder
rows, and the constructed weighted upper rows. The request has a positive
singleton row and the apex is mute. All rows are orderly and, under the
scalar coding hypotheses, coded. Every old row and its domain remain literal.

This is not a `SemScheme`: original-owner incidences and the complete
consistency and bountifulness proofs are still required.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.ReceivingLadderSemantics

open Transform Value ExtOrd ReceivingLadderCarrier
noncomputable section

variable {L : ℕ} {X Q U : Type*} [Fintype X] [Fintype Q] [Fintype U]
  (C : CellScheme (ι := Fin 2) Finset.univ) (hC : C.plan = privatePlan)
  (field : Cell C → X) (request high : X) (profile : Q → X → ℕ)
  (fields : U → X → ExtOrd) (anchor : U → Q) (G : Finset ExtOrd) (H : ExtOrd)

local notation "D" => scheme (L := L) (X := X) (Q := Q) (U := U) C hC

/-- Totalization only; the default never occurs below an inherited owner. -/
def oldRead (sem : Semantics C) (a : Cell C) (d : Cell D) : ExtOrd := by
  classical
  exact match view C hC d with
  | .inl e => if he : GradedLe (C.cell e) (C.cell a) then sem.E a ⟨e, he⟩ else ⊥
  | .inr _ => ⊥

def row (sem : Semantics C) (c d : Cell D) : ExtOrd :=
  match view C hC c with
  | .inl a => oldRead C hC sem a d
  | .inr .request => SupportLadderRows.source 1 1
  | .inr (.ladder _ v) => ladderRow C hC field request profile v d
  | .inr (.upper _ a node) =>
      ReceivingLadderUpperRows.row C hC field request high profile fields anchor G H a node d
  | .inr .apex => ⊥

local notation "row₀" => row (L := L) C hC field request high profile fields anchor G H

theorem row_old (sem : Semantics C) (a : Cell C) (e : C.below (C.cell a)) :
    row₀ sem (old C hC a) (old C hC e.1) = sem.E a e := by
  simp only [row, view_old, oldRead, dite_eq_left e.2]
  rfl

theorem row_old_all (sem : Semantics C) (a : Cell C)
    (d : (D).below ((D).cell (old C hC a))) :
    row₀ sem (old C hC a) d.1 = inheritedRow C hC sem a d := by
  obtain ⟨e, rfl⟩ := below_old C hC a d
  rw [inheritedRow_old]
  exact row_old C hC field request high profile fields anchor G H sem a e

theorem row_orderly (sem : Semantics C)
    (hbot : ⊥ ∈ G) (hG : ∀ h ∈ G, SelfVis 2 h) (hH : SelfVis 2 H)
    (hfields : ∀ a x, SelfVis 1 (fields a x))
    (hold : ∀ a c, SelfVis (C.grade c) (fields a (field c)))
    (hhigh : ∀ a, SelfVis 2 (fields a high)) (c : Cell D) :
    IsOrderly (fun d : (D).below ((D).cell c) => (D).grade d.1)
      (fun d => row₀ sem c d.1) := by
  rcases ReceivingLadderCarrier.cell_cases C hC c with ⟨a, rfl⟩ | ⟨z, rfl⟩
  · intro d
    dsimp only
    rw [row_old_all C hC field request high profile fields anchor G H sem a d]
    exact inheritedRow_orderly C hC sem a d
  · cases z with
    | request =>
        intro d
        have hg : (D).grade d.1 = 1 := by
          have hle : (D).grade d.1 ≤ 1 := by
            simpa only [CellScheme.grade, added_index, ReceivingLadderCarrier.newIndex] using d.2.2
          exact le_antisymm hle ((D).grade_pos d.1)
        simp only [row, view_added]
        rw [hg]
        exact (SupportLadderRows.source_visible 1 1).symm
    | ladder b v =>
        simpa only [row, view_added] using ladderRow_orderly C hC field request profile b v
    | upper b a node =>
        simpa only [row, view_added] using
          ReceivingLadderUpperRows.row_orderly C hC field request high profile fields anchor G H
            hbot hG hH hfields hold hhigh b a node
    | apex =>
        intro d
        simp only [row, view_added, extVisibilityReplace_bot]

/-- Actual installed orderly rows. No lawfulness or completion field is hidden here. -/
def semantics (sem : Semantics C)
    (hbot : ⊥ ∈ G) (hG : ∀ h ∈ G, SelfVis 2 h) (hH : SelfVis 2 H)
    (hfields : ∀ a x, SelfVis 1 (fields a x))
    (hold : ∀ a c, SelfVis (C.grade c) (fields a (field c)))
    (hhigh : ∀ a, SelfVis 2 (fields a high)) : Semantics D where
  E c d := row₀ sem c d.1
  orderly := row_orderly C hC field request high profile fields anchor G H sem
    hbot hG hH hfields hold hhigh

variable (sem : Semantics C)
  (hbot : ⊥ ∈ G) (hG : ∀ h ∈ G, SelfVis 2 h) (hH : SelfVis 2 H)
  (hfields : ∀ a x, SelfVis 1 (fields a x))
  (hold : ∀ a c, SelfVis (C.grade c) (fields a (field c)))
  (hhigh : ∀ a, SelfVis 2 (fields a high))

local notation "E₀" => semantics (L := L) C hC field request high profile fields anchor G H sem
  hbot hG hH hfields hold hhigh

theorem inherited (a : Cell C) (d : (D).below ((D).cell (old C hC a))) :
    (E₀).E (old C hC a) d = inheritedRow C hC sem a d :=
  row_old_all C hC field request high profile fields anchor G H sem a d

theorem hasLadderRows : HasLadderRows C hC field request profile E₀ := by
  intro b v d
  simp only [semantics, row, view_added]

theorem hasUpperRows : ReceivingLadderUpperRows.HasUpperRows
    C hC field request high profile fields anchor G H E₀ := by
  intro b a node d
  simp only [semantics, row, view_added]

theorem coded (hsem : sem.IsCoded) (hGc : ∀ h ∈ G, IsCodedLabel 2 h)
    (hHc : IsCodedLabel 2 H) (hfc : ∀ a x, IsCodedLabel 2 (fields a x)) : (E₀).IsCoded := by
  intro c d
  rcases ReceivingLadderCarrier.cell_cases C hC c with ⟨a, rfl⟩ | ⟨z, rfl⟩
  · rw [inherited]
    exact inheritedRow_coded C hC sem hsem a d
  · cases z with
    | request =>
        simpa only [semantics, row, view_added, CellScheme.grade, added_index, ReceivingLadderCarrier.newIndex] using
          SupportLadderRows.source_coded 1 1
    | ladder b v =>
        simpa only [semantics, row, view_added, ladder_grade] using
          ladderRow_coded C hC field request profile v d.1
    | upper b a node =>
        simpa only [semantics, row, view_added, upper_grade] using
          ReceivingLadderUpperRows.row_coded C hC field request high profile fields anchor G H
            hbot hGc hHc hfc a node d.1
    | apex => exact Or.inl (by simp only [semantics, row, view_added])

/-- Lawful scalar private restrictions supply the original-owner incidences
of each weighted upper row. Original semantic rows may be long. This uses
the actual old locality; no composition of faithful transformations is used. -/
theorem private_incidence
    (hprivate : ∀ a, RespectsSemantics sem (fun c => fields a (field c)))
    (a : U) (node : Bool) (c : Cell C) :
    TransformsTo (fun d : (D).below ((D).cell (old C hC c)) => (D).grade d.1)
      ((E₀).E (old C hC c))
      (fun d => min
        (ReceivingLadderUpperRows.row (L := L) C hC field request high profile fields anchor G H
          a node d.1)
        (ReceivingLadderUpperRows.row (L := L) C hC field request high profile fields anchor G H
          a node (old C hC c))) := by
  have hmax (d : C.below (C.cell c)) : C.grade d.1 ≤ 2 := by
    exact (C.grade_le_card_scope d.1).trans
      (by simpa only [Fintype.card_fin] using Finset.card_le_univ (s := C.scope d.1))
  have ht := (((hprivate a).locality c).cap hmax
    (ReceivingLadderUpperRows.weight_visible high fields H hhigh hH a node)).reindex
      (oldArg (L := L) (X := X) (Q := Q) (U := U) C hC c)
  have hg : (fun d : (D).below ((D).cell (old C hC c)) =>
      C.grade (oldArg C hC c d).1) = (fun d => (D).grade d.1) :=
    funext (oldArg_grade C hC c)
  have hi : sem.E c ∘ oldArg (L := L) (X := X) (Q := Q) (U := U) C hC c =
      (E₀).E (old C hC c) := by
    funext d
    exact (inherited C hC field request high profile fields anchor G H sem
      hbot hG hH hfields hold hhigh c d).symm
  have ho : (fun d : (D).below ((D).cell (old C hC c)) =>
      min (min (fields a (field (oldArg C hC c d).1)) (fields a (field c)))
        (ReceivingLadderUpperRows.weight high fields H a node)) =
      (fun d => min
        (ReceivingLadderUpperRows.row (L := L) C hC field request high profile fields anchor G H
          a node d.1)
        (ReceivingLadderUpperRows.row (L := L) C hC field request high profile fields anchor G H
          a node (old C hC c))) := by
    funext d
    obtain ⟨e, rfl⟩ := below_old C hC c d
    rw [oldArg_oldBelow (L := L) (X := X) (Q := Q) (U := U) C hC c e]
    simp only [ReceivingLadderCarrier.oldBelow, ReceivingLadderUpperRows.row,
      ReceivingLadderSources.source_old]
    grind
  convert ht using 1
  · exact hg.symm
  · exact hi.symm
  · exact ho.symm

end
end VaughtConjecture.Knight.ReceivingLadderSemantics

end

end _Consolidated_019

-- Source: VaughtConjecture.Knight.RungOnlyLadder
section _Consolidated_020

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
  simp [SupportLadderRows.row, SupportLadderRows.index, hv]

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

end _Consolidated_020

-- Source: VaughtConjecture.Knight.SupportLadderBottomReflection
section _Consolidated_021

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

end _Consolidated_021

-- Source: VaughtConjecture.Knight.SynchronizedOrbitCap
section _Consolidated_022

/-! # Synchronized highest-grade clipping for a donor-orbit row

Lowering only a new unique controller can violate availability from its retained
old donor. Here the highest old grade moves with the new controller. The old
semantics remain respected, every lower grade stays literal, and exact tests say
when the prescribed labels and the original external capped values survive.

The donor's original faithful witness still serves the orbit row at the new cap.
This constructs old-side respect, the new row's locality, and all old same-grade
incoming bounds. It does not construct the remaining mixed rows, their localities,
or a completion of an arbitrary old face. The initial old labelling is lawful.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.OrbitCap

open Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {BJ : Finset ι × ℕ}

/-- Clip only the highest grade of the actual lower domain. -/
noncomputable def synchronizedCap (U : ExtOrd) (p : D.below BJ → ExtOrd) :
    D.below BJ → ExtOrd := gradeTailCap (BJ.2 - 1) U p

theorem synchronizedCap_lower (p : D.below BJ → ExtOrd) (U : ExtOrd)
    (d : D.below BJ) (hd : D.grade d.1 < BJ.2) :
    synchronizedCap U p d = p d :=
  gradeTailCap_eq (by omega)

theorem synchronizedCap_highest (p : D.below BJ → ExtOrd) (U : ExtOrd)
    (d : D.below BJ) (hd : D.grade d.1 = BJ.2) :
    synchronizedCap U p d = min (p d) U := by
  have hp := D.grade_pos d.1
  simp only [synchronizedCap, gradeTailCap,
    ite_eq_right (show ¬ D.grade d.1 ≤ BJ.2 - 1 by omega)]

theorem synchronizedCap_respects {sem : Semantics D} {p : D.below BJ → ExtOrd}
    (hp : RespectsSemanticsBelow sem BJ p) {U : ExtOrd} (hU : SelfVis BJ.2 U) :
    RespectsSemanticsBelow sem BJ (synchronizedCap U p) := hp.gradeTailCap _ hU

/-- The unchanged capped target is the reason the old witness can be reused. -/
theorem synchronizedCap_capped (p : D.below BJ → ExtOrd) (U : ExtOrd)
    (d : D.below BJ) : min (synchronizedCap U p d) U = min (p d) U :=
  gradeTailCap_capped p _ U d

/-- All old highest-grade requesters are now bounded by the new owner's label. -/
theorem synchronizedCap_incoming (p : D.below BJ → ExtOrd) (U : ExtOrd)
    (d : D.below BJ) (hd : D.grade d.1 = BJ.2) : synchronizedCap U p d ≤ U := by
  rw [synchronizedCap_highest p U d hd]
  exact min_le_right _ _

/-- Exact preservation of arbitrary occurrence-wise external caps. Their visibility
is not strengthened, and no common ambient completion is assumed. -/
theorem synchronizedCap_receipts_iff (p γ : D.below BJ → ExtOrd) (U : ExtOrd) :
    (∀ d, min (synchronizedCap U p d) (γ d) = min (p d) (γ d)) ↔
    ∀ d, D.grade d.1 = BJ.2 → min (p d) (γ d) ≤ U := by
  constructor
  · intro h d hd
    have he := h d
    rw [synchronizedCap_highest p U d hd, min_right_comm] at he
    exact min_eq_left_iff.mp he
  · intro h d
    rcases lt_or_eq_of_le d.2.2 with hd | hd
    · rw [synchronizedCap_lower p U d hd]
    · rw [synchronizedCap_highest p U d hd, min_right_comm, min_eq_left (h d hd)]

/-- Exact preservation of the prescribed occurrences, including auxiliaries. -/
theorem synchronizedCap_protected_iff (p : D.below BJ → ExtOrd)
    (S : Set (D.below BJ)) (U : ExtOrd) :
    (∀ d ∈ S, synchronizedCap U p d = p d) ↔
    ∀ d ∈ S, D.grade d.1 = BJ.2 → p d ≤ U := by
  constructor
  · intro h d hd hg
    have he := h d hd
    rw [synchronizedCap_highest p U d hg] at he
    exact min_eq_left_iff.mp he
  · intro h d hd
    rcases lt_or_eq_of_le d.2.2 with hg | hg
    · exact synchronizedCap_lower p U d hg
    · rw [synchronizedCap_highest p U d hg, min_eq_left (h d hd hg)]

/-- Finite lower bound contributed by the original external capped values and
the protected highest-grade labels. Lower grades impose no clipping bound. -/
noncomputable def preservationBound (p γ : D.below BJ → ExtOrd)
    (S : Set (D.below BJ)) : ExtOrd := by
  classical
  letI := Fintype.ofFinite (D.below BJ)
  exact Finset.univ.sup fun d => if D.grade d.1 = BJ.2 then
    max (min (p d) (γ d)) (if d ∈ S then p d else ⊥) else ⊥

theorem preservationBound_le_iff (p γ : D.below BJ → ExtOrd)
    (S : Set (D.below BJ)) (U : ExtOrd) :
    preservationBound p γ S ≤ U ↔
    (∀ d, min (synchronizedCap U p d) (γ d) = min (p d) (γ d)) ∧
    (∀ d ∈ S, synchronizedCap U p d = p d) := by
  classical
  let _ := Fintype.ofFinite (D.below BJ)
  rw [synchronizedCap_receipts_iff, synchronizedCap_protected_iff]
  simp only [preservationBound, Finset.sup_le_iff, Finset.mem_univ, true_implies]
  constructor
  · intro h
    constructor
    · intro d hd
      have hh := h d
      rw [ite_eq_left hd] at hh
      exact (max_le_iff.mp hh).1
    · intro d hd hg
      have hh := h d
      rw [ite_eq_left hg, ite_eq_left hd] at hh
      exact (max_le_iff.mp hh).2
  · rintro ⟨hr, hs⟩ d
    split_ifs with hg hd
    · exact max_le (hr d hg) (hs d hd hg)
    · exact max_le (hr d hg) bot_le
    · exact bot_le

section Row

variable {I : Type*} {newGrade : I → ℕ} {E : D.below BJ → ExtOrd}
  {ref : I → D.below BJ} {offset : I → ℕ} {p : D.below BJ → ExtOrd}
  {y : I → ExtOrd} {c : D.below BJ}

theorem synchronizedCap_target (p : D.below BJ → ExtOrd) (y : I → ExtOrd)
    (U : ExtOrd) :
    (fun d => min (labels (synchronizedCap U p) y d) U) =
    (fun d => min (labels p y d) U) := by
  funext d
  cases d with
  | inl d => exact synchronizedCap_capped p U d
  | inr i => rfl

/-- Reuse the donor's one faithful witness with the synchronized old labels.
The equations use the original reference labels; lower-grade references remain
literal, and the capped orbit equations are unchanged even at the highest grade. -/
theorem synchronizedCap_transforms (hc : D.grade c.1 = BJ.2)
    (hnew : ∀ i, newGrade i ≤ BJ.2) (hoff : ∀ i, offset i ≤ BJ.2)
    (hH : SelfVis BJ.2 (p c))
    (hold : TransformsTo (fun d : D.below BJ => D.grade d.1) E
      (fun d => min (p d) (p c)))
    {U : ExtOrd} (hU : SelfVis BJ.2 U) (hUH : U ≤ p c)
    (he : ∀ i, min (y i) U =
      min (extVisibilityReplace (p (ref i)) BJ.2 (offset i)) U) :
    TransformsTo (Sum.elim (fun d : D.below BJ => D.grade d.1) newGrade)
      (row E ref offset BJ.2) (fun d => min (labels (synchronizedCap U p) y d) U) := by
  have ht := transforms_of_equations (grade := fun d : D.below BJ => D.grade d.1)
    hc (fun d => d.2.2) hnew hoff hH hold hU hUH he
  refine transformsTo_congr rfl rfl ?_ ht
  funext d
  cases d with
  | inl d => exact (synchronizedCap_capped p U d).symm
  | inr i => rfl

/-- Joint local construction: the old semantics are respected, the new orbit row
has locality, and every old highest-grade requester lies below its new label.
The theorem supplies these obligations; it does not assume them of the output. -/
theorem synchronizedCap_local_package {sem : Semantics D}
    (hp : RespectsSemanticsBelow sem BJ p) (hc : D.grade c.1 = BJ.2)
    (hnew : ∀ i, newGrade i ≤ BJ.2) (hoff : ∀ i, offset i ≤ BJ.2)
    (hold : TransformsTo (fun d : D.below BJ => D.grade d.1) E
      (fun d => min (p d) (p c)))
    {U : ExtOrd} (hU : SelfVis BJ.2 U) (hUH : U ≤ p c)
    (he : ∀ i, min (y i) U =
      min (extVisibilityReplace (p (ref i)) BJ.2 (offset i)) U) :
    RespectsSemanticsBelow sem BJ (synchronizedCap U p) ∧
    TransformsTo (Sum.elim (fun d : D.below BJ => D.grade d.1) newGrade)
      (row E ref offset BJ.2) (fun d => min (labels (synchronizedCap U p) y d) U) ∧
    ∀ d : D.below BJ, D.grade d.1 = BJ.2 → synchronizedCap U p d ≤ U := by
  refine ⟨synchronizedCap_respects hp hU, ?_, synchronizedCap_incoming p U⟩
  exact synchronizedCap_transforms hc hnew hoff (hc ▸ (hp.orderly c).symm) hold hU hUH he

/-- Exact feasibility of this synchronized construction. The effective lower bound
includes every protected old label and every old capped value, as well as an explicit
additional bound `b` (for example, fresh highest-grade incoming requests). The ambient
new-owner value `V` and its external cap `δ` remain independent of the old donor.

When the right side holds, its displayed `requiredCap` is a witnessing cap. Failure
rules out this synchronized donor-row construction, not all possible scheme lifts. -/
theorem synchronizedCap_feasible_iff (hc : D.grade c.1 = BJ.2)
    (hnew : ∀ i, newGrade i ≤ BJ.2) (hoff : ∀ i, offset i ≤ BJ.2)
    (hH : SelfVis BJ.2 (p c))
    (hold : TransformsTo (fun d : D.below BJ => D.grade d.1) E
      (fun d => min (p d) (p c)))
    (γ : D.below BJ → ExtOrd) (S : Set (D.below BJ)) {V δ b : ExtOrd}
    (hV : SelfVis BJ.2 V) :
    (∃ U, SelfVis BJ.2 U ∧ U ≤ p c ∧ b ≤ U ∧ min U δ = min V δ ∧
      (∀ d, min (synchronizedCap U p d) (γ d) = min (p d) (γ d)) ∧
      (∀ d ∈ S, synchronizedCap U p d = p d) ∧
      TransformsTo (Sum.elim (fun d : D.below BJ => D.grade d.1) newGrade)
        (row E ref offset BJ.2) (fun d => min (labels (synchronizedCap U p) y d) U)) ↔
    let B := max b (preservationBound p γ S)
    let C := requiredCap BJ.2 V δ B
    C ≤ p c ∧ min B δ ≤ min V δ ∧
      ∀ i, min (y i) C = min (extVisibilityReplace (p (ref i)) BJ.2 (offset i)) C := by
  have hex := exists_response_at_receipt_iff
    (grade := fun d : D.below BJ => D.grade d.1) (c := c)
    (newGrade := newGrade) (ref := ref) (offset := offset) (y := y)
    (γ := δ) (b := max b (preservationBound p γ S))
    hc (fun d => d.2.2) hnew hoff hH hold hV
  refine Iff.trans ?_ hex
  constructor
  · rintro ⟨U, hU, hUH, hb, hr, hcaps, hface, ht⟩
    refine ⟨U, hU, hUH, max_le hb ((preservationBound_le_iff p γ S U).mpr
      ⟨hcaps, hface⟩), hr, ?_⟩
    simpa only [synchronizedCap_target] using ht
  · rintro ⟨U, hU, hUH, hb, hr, ht⟩
    obtain ⟨hcaps, hface⟩ := (preservationBound_le_iff p γ S U).mp
      ((max_le_iff.mp hb).2)
    refine ⟨U, hU, hUH, (max_le_iff.mp hb).1, hr, hcaps, hface, ?_⟩
    simpa only [synchronizedCap_target] using ht

end Row

/-- For an actual donor, its locality is obtained from old-side respect rather
than added as a future-row obligation. -/
theorem synchronizedCap_actual_donor {sem : Semantics D} (c : Cell D)
    {p : D.below (D.cell c) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    {I : Type*} (newGrade : I → ℕ) (ref : I → D.below (D.cell c)) (offset : I → ℕ)
    (hnew : ∀ i, newGrade i ≤ D.grade c) (hoff : ∀ i, offset i ≤ D.grade c)
    (y : I → ExtOrd) {U : ExtOrd} (hU : SelfVis (D.grade c) U)
    (hUH : U ≤ p ⟨c, GradedLe.refl _⟩)
    (he : ∀ i, min (y i) U =
      min (extVisibilityReplace (p (ref i)) (D.grade c) (offset i)) U) :
    RespectsSemanticsBelow sem (D.cell c) (synchronizedCap U p) ∧
    TransformsTo (Sum.elim (fun d : D.below (D.cell c) => D.grade d.1) newGrade)
      (row (sem.E c) ref offset (D.grade c))
      (fun d => min (labels (synchronizedCap U p) y d) U) ∧
    ∀ d : D.below (D.cell c), D.grade d.1 = D.grade c → synchronizedCap U p d ≤ U := by
  have hold : TransformsTo (fun d : D.below (D.cell c) => D.grade d.1)
      (sem.E c) (fun d => min (p d) (p ⟨c, GradedLe.refl _⟩)) := by
    refine transformsTo_congr rfl rfl ?_ (hp.locality ⟨c, GradedLe.refl _⟩)
    funext d
    exact congrArg (fun z => min (p z) (p ⟨c, GradedLe.refl _⟩)) (Subtype.ext rfl)
  exact synchronizedCap_local_package (c := ⟨c, GradedLe.refl _⟩) hp rfl
    hnew hoff hold hU hUH he

/-- Add the source-only coded diagonal to the actual donor construction. Its
locality uses the new owner's actual cap, not the old donor's original value. -/
theorem synchronizedCap_actual_owned {sem : Semantics D} (c : Cell D)
    {p : D.below (D.cell c) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    {I : Type*} (newGrade : I → ℕ) (ref : I → D.below (D.cell c)) (offset : I → ℕ)
    (hnew : ∀ i, newGrade i ≤ D.grade c) (hoff : ∀ i, offset i ≤ D.grade c)
    (y : I → ExtOrd) {U : ExtOrd} (hU : SelfVis (D.grade c) U)
    (hUH : U ≤ p ⟨c, GradedLe.refl _⟩)
    (he : ∀ i, min (y i) U =
      min (extVisibilityReplace (p (ref i)) (D.grade c) (offset i)) U)
    {n : ℕ} (hcut : ∀ d, row (sem.E c) ref offset (D.grade c) d <
      ofOrd (Ordinal.omega0 * (n : ℕ))) :
    TransformsTo
      (FreeDiagonal.append
        (Sum.elim (fun d : D.below (D.cell c) => D.grade d.1) newGrade) (D.grade c))
      (FreeDiagonal.append (row (sem.E c) ref offset (D.grade c))
        (FreeDiagonal.source (D.grade c) n))
      (fun d => min (FreeDiagonal.append (labels (synchronizedCap U p) y) U d) U) := by
  have hu : U ≤ synchronizedCap U p ⟨c, GradedLe.refl _⟩ := by
    exact le_of_eq ((min_eq_right hUH).symm.trans
      (synchronizedCap_highest p U (⟨c, GradedLe.refl _⟩ : D.below (D.cell c)) rfl).symm)
  apply (owned_transforms_iff
    (grade := fun d : D.below (D.cell c) => D.grade d.1)
    (c := ⟨c, GradedLe.refl _⟩) (p := synchronizedCap U p)
    rfl (fun d => d.2.2) hnew hcut hU hu).mpr
  exact (synchronizedCap_actual_donor c hp newGrade ref offset hnew hoff y hU hUH he).2.1

/-- Fresh highest-grade requesters must also fit under the new owner. Lower-grade
fresh labels remain independent; they need not lie below this cap. -/
theorem synchronizedCap_all_incoming {I : Type*} (newGrade : I → ℕ)
    (p : D.below BJ → ExtOrd) (y : I → ExtOrd) (U : ExtOrd)
    (hfresh : ∀ i, newGrade i = BJ.2 → y i ≤ U) :
    ∀ d, Sum.elim (fun d : D.below BJ => D.grade d.1) newGrade d = BJ.2 →
      labels (synchronizedCap U p) y d ≤ U := by
  intro d hd
  cases d with
  | inl d => exact synchronizedCap_incoming p U d hd
  | inr i => exact hfresh i hd

/-- If the old top-grade owner itself is protected, synchronization cannot lower
its cap. This separates fresh-face lifting from preserving an entire context. -/
theorem synchronizedCap_pinned {p : D.below BJ → ExtOrd} {U : ExtOrd}
    (c : D.below BJ) (hc : D.grade c.1 = BJ.2) (hUH : U ≤ p c)
    (hkeep : synchronizedCap U p c = p c) : U = p c := by
  rw [synchronizedCap_highest p U c hc, min_eq_right hUH] at hkeep
  exact hkeep

end VaughtConjecture.Knight.OrbitCap

end

end _Consolidated_022

-- Source: VaughtConjecture.Knight.CoherentGradeCaps
section _Consolidated_023

/-! # One lawful grade-cap assignment for nested old domains

The respect proof below is adapted, with attribution, from V-C's
`GradeTwoCodedBountiful.lean` (`RespectsSemanticsBelow.gradeCap`, #457), read
at #460 head 27bea62. It is isolated here without importing the refuted tower.
No tower theorem or tower construction is used.

The new content specializes this operation to two independently visible caps,
preserves restrictions literally, and tests every protected label and external
capped value. Higher grades use the smaller cap; this is a sufficient coherent
class, not a necessity theorem about every possible lawful adjustment.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.CoherentGradeCaps

open Transform Value ExtOrd AmalgamationPlan

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {BJ : Finset ι × ℕ}

noncomputable def clipped (g : ℕ → ExtOrd) (p : D.below BJ → ExtOrd)
    (d : D.below BJ) : ExtOrd := min (p d) (g (D.grade d.1))

/-- V-C's generic grade-cap argument, independent of its tower. -/
theorem respects {sem : Semantics D} {p : D.below BJ → ExtOrd}
    (hp : RespectsSemanticsBelow sem BJ p) (g : ℕ → ExtOrd)
    (ha : Antitone g) (hv : ∀ k, k ≤ BJ.2 → SelfVis k (g k)) :
    RespectsSemanticsBelow sem BJ (clipped g p) where
  orderly d := (selfVis_min (hp.orderly d).symm (hv _ d.2.2)).symm
  locality c := by
    have hmax : ∀ d : D.below (D.cell c.1), D.grade d.1 ≤ D.grade c.1 := fun d => d.2.2
    have ht := TransformsTo.capped hmax (hv (D.grade c.1) c.2.2) (hp.locality c)
    refine transformsTo_congr rfl rfl ?_ ht
    funext d
    change min (min (p (CellScheme.below.incl c d)) (p c)) (g (D.grade c.1)) =
      min (min (p (CellScheme.below.incl c d)) (g (D.grade d.1)))
        (min (p c) (g (D.grade c.1)))
    have hgd : g (D.grade c.1) ≤ g (D.grade d.1) := ha d.2.2
    rw [min_min_min_comm, min_eq_right hgd]
  availability c e hs hg := by
    obtain ⟨w, hw, hle⟩ := hp.availability c e hs hg
    refine ⟨w, hw, ?_⟩
    have hgrade : D.grade w.1 = D.grade c.1 := (congrArg Prod.snd hw).trans hg.symm
    change min (p c) (g (D.grade c.1)) ≤ min (p w) (g (D.grade w.1))
    rw [hgrade]
    exact min_le_min_right _ hle

/-- The same global grade-cap assignment gives identical labels on overlap;
restriction does not choose a second cap or a second old completion. -/
theorem restrict_eq {CI : Finset ι × ℕ} (h : GradedLe CI BJ)
    (g : ℕ → ExtOrd) (p : D.below BJ → ExtOrd) :
    (fun d => clipped g p (CellScheme.below.mono h d)) =
      clipped g (fun d => p (CellScheme.below.mono h d)) := rfl

/-- At any controller cap, all cells below it give the old capped target. -/
theorem at_cap (g : ℕ → ExtOrd) (ha : Antitone g) (p : D.below BJ → ExtOrd)
    (d : D.below BJ) {j : ℕ} (hd : D.grade d.1 ≤ j) :
    min (clipped g p d) (g j) = min (p d) (g j) := by
  change min (min (p d) (g (D.grade d.1))) (g j) = _
  rw [min_assoc, min_eq_right (ha hd)]

theorem receipts_iff (g : ℕ → ExtOrd) (p γ : D.below BJ → ExtOrd) :
    (∀ d, min (clipped g p d) (γ d) = min (p d) (γ d)) ↔
      ∀ d, min (p d) (γ d) ≤ g (D.grade d.1) := by
  simp only [clipped, min_right_comm (p _), min_eq_left_iff]

theorem protected_iff (g : ℕ → ExtOrd) (p : D.below BJ → ExtOrd)
    (S : Set (D.below BJ)) :
    (∀ d ∈ S, clipped g p d = p d) ↔ ∀ d ∈ S, p d ≤ g (D.grade d.1) := by
  simp only [clipped, min_eq_left_iff]

/-- Leave grades below j unchanged, cap grade j at U, and higher grades at V. -/
noncomputable def twoCaps (j : ℕ) (U V : ExtOrd) (k : ℕ) : ExtOrd :=
  if k < j then ⊤ else if k = j then U else V

theorem twoCaps_low (j : ℕ) (U V : ExtOrd) : twoCaps j U V j = U := by
  simp only [twoCaps, lt_self_iff_false, ↓reduceIte]

theorem twoCaps_high {j k : ℕ} (hjk : j < k) (U V : ExtOrd) : twoCaps j U V k = V := by
  simp only [twoCaps, ite_eq_right (show ¬ k < j by omega),
    ite_eq_right (show k ≠ j by omega)]

theorem twoCaps_antitone (j : ℕ) {U V : ExtOrd} (hVU : V ≤ U) :
    Antitone (twoCaps j U V) := by
  intro a b hab
  unfold twoCaps
  split_ifs <;> first | exact le_top | exact le_rfl | exact hVU | omega

theorem twoCaps_visible {j K : ℕ} {U V : ExtOrd}
    (hU : SelfVis j U) (hV : SelfVis K V) (k : ℕ) (hk : k ≤ K) :
    SelfVis k (twoCaps j U V k) := by
  unfold twoCaps
  split_ifs with hlt heq
  · exact extVisibilityReplace_top _ _
  · exact heq ▸ hU
  · exact hV.mono hk

/-- A single respecting old labelling serves both cap choices simultaneously.
In particular U need not be visible at the higher grade. -/
theorem twoCaps_respects {sem : Semantics D} {p : D.below BJ → ExtOrd}
    (hp : RespectsSemanticsBelow sem BJ p) (j : ℕ) {U V : ExtOrd}
    (hU : SelfVis j U) (hV : SelfVis BJ.2 V) (hVU : V ≤ U) :
    RespectsSemanticsBelow sem BJ (clipped (twoCaps j U V) p) :=
  respects hp _ (twoCaps_antitone j hVU) (twoCaps_visible hU hV)

theorem twoCaps_prefix (j : ℕ) (U V : ExtOrd) (p : D.below BJ → ExtOrd)
    (d : D.below BJ) (hd : D.grade d.1 < j) : clipped (twoCaps j U V) p d = p d := by
  simp only [clipped, twoCaps, ite_eq_left hd, min_top_right]

/-- Exact original-cap bounds for the two-grade adjustment, with every
intermediate higher-grade occurrence included on the V side. -/
theorem twoCaps_receipts_iff (j : ℕ) (U V : ExtOrd) (p γ : D.below BJ → ExtOrd) :
    (∀ d, min (clipped (twoCaps j U V) p d) (γ d) = min (p d) (γ d)) ↔
      (∀ d, D.grade d.1 = j → min (p d) (γ d) ≤ U) ∧
      (∀ d, j < D.grade d.1 → min (p d) (γ d) ≤ V) := by
  rw [receipts_iff]
  constructor
  · intro h
    exact ⟨fun d hd => by simpa only [hd, twoCaps_low] using h d,
      fun d hd => by simpa only [twoCaps_high hd] using h d⟩
  · rintro ⟨hl, hh⟩ d
    rcases lt_trichotomy (D.grade d.1) j with hd | hd | hd
    · simp only [twoCaps, ite_eq_left hd, le_top]
    · simpa only [hd, twoCaps_low] using hl d hd
    · simpa only [twoCaps_high hd] using hh d hd

/-- Exact literal preservation, including every protected auxiliary in the
higher-grade tail rather than just the two named controllers. -/
theorem twoCaps_protected_iff (j : ℕ) (U V : ExtOrd) (p : D.below BJ → ExtOrd)
    (S : Set (D.below BJ)) :
    (∀ d ∈ S, clipped (twoCaps j U V) p d = p d) ↔
      (∀ d ∈ S, D.grade d.1 = j → p d ≤ U) ∧
      (∀ d ∈ S, j < D.grade d.1 → p d ≤ V) := by
  rw [protected_iff]
  constructor
  · intro h
    exact ⟨fun d hd hg => by simpa only [hg, twoCaps_low] using h d hd,
      fun d hd hg => by simpa only [twoCaps_high hg] using h d hd⟩
  · rintro ⟨hl, hh⟩ d hd
    rcases lt_trichotomy (D.grade d.1) j with hg | hg | hg
    · simp only [twoCaps, ite_eq_left hg, le_top]
    · simpa only [hg, twoCaps_low] using hl d hd hg
    · simpa only [twoCaps_high hg] using hh d hd hg

/-- Any donor can use its cap from the common assignment. Every earlier
grade-cap adjustment below it is invisible at this cap. Thus the row witness
survives simultaneous clipping, not just a separately normalized local input. -/
theorem donor_orbit {sem : Semantics D} (c : Cell D)
    {p : D.below (D.cell c) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    (g : ℕ → ExtOrd) (ha : Antitone g) (hv : SelfVis (D.grade c) (g (D.grade c)))
    {I : Type*} (newGrade : I → ℕ) (ref : I → D.below (D.cell c)) (offset : I → ℕ)
    (hnew : ∀ i, newGrade i ≤ D.grade c) (hoff : ∀ i, offset i ≤ D.grade c)
    (y : I → ExtOrd) (hcut : g (D.grade c) ≤ p ⟨c, GradedLe.refl _⟩)
    (he : ∀ i, min (y i) (g (D.grade c)) =
      min (extVisibilityReplace (p (ref i)) (D.grade c) (offset i)) (g (D.grade c))) :
    TransformsTo (Sum.elim (fun d : D.below (D.cell c) => D.grade d.1) newGrade)
      (OrbitCap.row (sem.E c) ref offset (D.grade c))
      (fun d => min (OrbitCap.labels (clipped g p) y d) (g (D.grade c))) := by
  have ht := (OrbitCap.synchronizedCap_actual_donor c hp newGrade ref offset hnew hoff
    y hv hcut he).2.1
  refine transformsTo_congr rfl rfl ?_ ht
  funext d
  cases d with
  | inl d =>
    exact (OrbitCap.synchronizedCap_capped p (g (D.grade c)) d).trans
      (at_cap g ha p d d.2.2).symm
  | inr i => rfl

end VaughtConjecture.Knight.CoherentGradeCaps

end

end _Consolidated_023

-- Source: VaughtConjecture.Knight.GradePrefixProjection
section _Consolidated_024

/-! # Lawful projection from lawful grade-capped prefixes

The raw vector need not be lawful or belong to a single admitted catalogue.
It suffices that its cap at each grade is lawful through that grade, with
antitone heights. The projected vector uses the height at each cell's own
grade. This is the finite semantic observation of new72 §5.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GradePrefixProjection
open Transform Value ExtOrd AmalgamationPlan
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ : Finset ι × ℕ} {ρ : Cell D → ExtOrd} {H : ℕ → ExtOrd}

/-- At an owner the projected locality target is exactly the target of its
lawful grade prefix; availability also stays within that single grade. -/
theorem respectsBelow (ha : Antitone H)
    (hp : ∀ j ≤ BJ.2, RespectsSemanticsBelow sem (BJ.1, j)
      (fun d => min (ρ d.1) (H j))) :
    RespectsSemanticsBelow sem BJ (fun d => min (ρ d.1) (H (D.grade d.1))) where
  orderly d := (hp (D.grade d.1) d.2.2).orderly ⟨d.1, d.2.1, le_rfl⟩
  locality c := by
    have ht := (hp (D.grade c.1) c.2.2).locality ⟨c.1, c.2.1, le_rfl⟩
    refine transformsTo_congr rfl rfl ?_ ht
    funext d
    change min (min (ρ d.1) (H (D.grade c.1))) (min (ρ c.1) (H (D.grade c.1))) =
      min (min (ρ d.1) (H (D.grade d.1))) (min (ρ c.1) (H (D.grade c.1)))
    have hdc : H (D.grade c.1) ≤ H (D.grade d.1) := ha d.2.2
    rw [min_min_min_comm, min_self, min_min_min_comm, min_eq_right hdc]
  availability c e hs hg := by
    obtain ⟨w, hw, hle⟩ := (hp (D.grade c.1) c.2.2).availability
      ⟨c.1, c.2.1, le_rfl⟩ ⟨e.1, e.2.1, hg.symm.le⟩ hs hg
    refine ⟨⟨w.1, w.2.1, w.2.2.trans c.2.2⟩, hw, ?_⟩
    have hgrade : D.grade w.1 = D.grade c.1 := (congrArg Prod.snd hw).trans hg.symm
    change min (ρ c.1) (H (D.grade c.1)) ≤ min (ρ w.1) (H (D.grade w.1))
    rw [hgrade]
    exact hle

/-- The whole-scheme form needs only its finite height bound. It assumes no
visibility of the raw heights beyond what the lawful prefixes already supply. -/
theorem respects {K : ℕ} (hK : ∀ d : Cell D, D.grade d ≤ K) (ha : Antitone H)
    (hp : ∀ j ≤ K, RespectsSemanticsBelow sem (A, j) (fun d => min (ρ d.1) (H j))) :
    RespectsSemantics sem (fun d => min (ρ d) (H (D.grade d))) :=
  (respectsBelow (BJ := (A, K)) ha hp).toRespects fun d =>
    ⟨D.isPlan.subset_of_mem (D.scope_mem_plan d), hK d⟩

/-- The complete original-coordinate cap is retained precisely when its
reading lies below the coordinate's projected height. -/
theorem cap_receipts_iff (γ : ExtOrd) :
    (∀ d : D.below BJ, min (min (ρ d.1) (H (D.grade d.1))) γ = min (ρ d.1) γ) ↔
      ∀ d : D.below BJ, min (ρ d.1) γ ≤ H (D.grade d.1) := by
  simp only [min_right_comm (ρ _), min_eq_left_iff]

end VaughtConjecture.Knight.GradePrefixProjection

end

end _Consolidated_024

-- Source: VaughtConjecture.Knight.LocalCapBounds
section _Consolidated_025

/-! # Local target bounds instead of globally decreasing caps

Antitonicity of the grade caps is sufficient but unnecessary. To reuse each
old controller's capped witness, the exact condition is that every old capped
target below that controller fit under the occurrence's own grade cap.
Availability uses the same old witnesses because the cap is constant on a
grade. No transformation is composed and no new-controller witness is assumed.

The condition is necessary and sufficient for equality of these capped
targets, not for semantic locality by some other witness. This module does
not choose caps, build fresh rows, or prove arbitrary-face completion.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.CoherentGradeCaps

open Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {F : Finset ι} {D : CellScheme F}
  {BJ : Finset ι × ℕ}

private theorem capped_target_iff (x y u v : ExtOrd) :
    min (min x u) (min y v) = min x (min y v) ↔ min x (min y v) ≤ u := by
  have he : min (min x u) (min y v) = min (min x (min y v)) u := by ac_rfl
  rw [he, min_eq_left_iff]

/-- These are inequalities on the actual old occurrences, at the actual
clipped controller value, rather than comparisons of the caps alone. -/
def LocalBounds (p : D.below BJ → ExtOrd) (g : ℕ → ExtOrd) : Prop :=
  ∀ (c : D.below BJ) (d : D.below (D.cell c.1)),
    min (p (CellScheme.below.incl c d)) (min (p c) (g (D.grade c.1))) ≤ g (D.grade d.1)

theorem localBounds_iff (p : D.below BJ → ExtOrd) (g : ℕ → ExtOrd) :
    LocalBounds p g ↔ ∀ (c : D.below BJ) (d : D.below (D.cell c.1)),
      min (clipped g p (CellScheme.below.incl c d)) (clipped g p c) =
        min (min (p (CellScheme.below.incl c d)) (p c)) (g (D.grade c.1)) := by
  constructor
  · intro h c d
    exact ((capped_target_iff _ _ _ _).mpr (h c d)).trans (min_assoc _ _ _).symm
  · intro h c d
    exact (capped_target_iff _ _ _ _).mp ((h c d).trans (min_assoc _ _ _))

/-- The usual global antitonicity is one sufficient way to obtain the bounds. -/
theorem localBounds_of_antitone (p : D.below BJ → ExtOrd) {g : ℕ → ExtOrd}
    (ha : Antitone g) : LocalBounds p g := by
  intro c d
  exact (min_le_right _ _).trans ((min_le_right _ _).trans (ha d.2.2))

/-- In particular, a fully protected old labelling need not satisfy a global
order between donor labels at different grades. -/
theorem localBounds_of_labels_le (p : D.below BJ → ExtOrd) (g : ℕ → ExtOrd)
    (h : ∀ d, p d ≤ g (D.grade d.1)) : LocalBounds p g := by
  intro c d
  exact (min_le_left _ _).trans (h (CellScheme.below.incl c d))

/-- Construct respect directly from the exact target bounds. The cap lemma
is used once at each old controller; availability retains its actual witness. -/
theorem respects_of_localBounds {sem : Semantics D} {p : D.below BJ → ExtOrd}
    (hp : RespectsSemanticsBelow sem BJ p) (g : ℕ → ExtOrd)
    (hv : ∀ k ≤ BJ.2, SelfVis k (g k)) (hb : LocalBounds p g) :
    RespectsSemanticsBelow sem BJ (clipped g p) where
  orderly d := (selfVis_min (hp.orderly d).symm (hv _ d.2.2)).symm
  locality c := by
    have ht := TransformsTo.capped (fun d : D.below (D.cell c.1) => d.2.2)
      (hv _ c.2.2) (hp.locality c)
    refine transformsTo_congr rfl rfl ?_ ht
    exact funext fun d => ((localBounds_iff p g).mp hb c d).symm
  availability c e hs hg := by
    obtain ⟨w, hw, hle⟩ := hp.availability c e hs hg
    refine ⟨w, hw, ?_⟩
    have hgrade : D.grade w.1 = D.grade c.1 := (congrArg Prod.snd hw).trans hg.symm
    change min (p c) (g (D.grade c.1)) ≤ min (p w) (g (D.grade w.1))
    rw [hgrade]
    exact min_le_min_right _ hle

/-- At a donor whose new cap is below its old label, the local bounds keep
its entire old target literal under that new cap, even for increasing caps. -/
theorem at_controller_cap (p : D.below BJ → ExtOrd) (g : ℕ → ExtOrd)
    (hb : LocalBounds p g) (c : D.below BJ)
    (hcut : g (D.grade c.1) ≤ p c) (d : D.below (D.cell c.1)) :
    min (clipped g p (CellScheme.below.incl c d)) (g (D.grade c.1)) =
      min (p (CellScheme.below.incl c d)) (g (D.grade c.1)) := by
  have he := (localBounds_iff p g).mp hb c d
  change min (clipped g p (CellScheme.below.incl c d)) (min (p c) (g (D.grade c.1))) = _
    at he
  rw [min_eq_right hcut, min_assoc, min_eq_right hcut] at he
  exact he

/-- The same relaxation also serves an actual donor's fresh orbit columns.
It reuses one old witness, not a composite transformation or a new search.
The carrier here is old occurrences plus requests, not a complete new scheme. -/
theorem donor_orbit_of_localBounds {sem : Semantics D} {p : D.below BJ → ExtOrd}
    (hp : RespectsSemanticsBelow sem BJ p) (g : ℕ → ExtOrd)
    (hb : LocalBounds p g) (c : D.below BJ)
    (hv : SelfVis (D.grade c.1) (g (D.grade c.1)))
    {I : Type*} (newGrade : I → ℕ) (ref : I → D.below (D.cell c.1)) (offset : I → ℕ)
    (hnew : ∀ i, newGrade i ≤ D.grade c.1) (hoff : ∀ i, offset i ≤ D.grade c.1)
    (y : I → ExtOrd) (hcut : g (D.grade c.1) ≤ p c)
    (he : ∀ i, min (y i) (g (D.grade c.1)) =
      min (extVisibilityReplace (p (CellScheme.below.incl c (ref i)))
        (D.grade c.1) (offset i)) (g (D.grade c.1))) :
    TransformsTo (Sum.elim (fun d : D.below (D.cell c.1) => D.grade d.1) newGrade)
      (OrbitCap.row (sem.E c.1) ref offset (D.grade c.1))
      (fun d => min (OrbitCap.labels
        (fun e => clipped g p (CellScheme.below.incl c e)) y d) (g (D.grade c.1))) := by
  let p₀ := fun d : D.below (D.cell c.1) => p (CellScheme.below.incl c d)
  have hcut₀ : g (D.grade c.1) ≤ p₀ ⟨c.1, GradedLe.refl _⟩ :=
    hcut.trans_eq (congrArg p (Subtype.ext rfl))
  have ht := (OrbitCap.synchronizedCap_actual_donor c.1 (hp.mono c.2)
    newGrade ref offset hnew hoff y hv hcut₀ he).2.1
  refine transformsTo_congr rfl rfl ?_ ht
  funext d
  cases d with
  | inl d =>
    exact (OrbitCap.synchronizedCap_capped p₀ (g (D.grade c.1)) d).trans
      (at_controller_cap p g hb c hcut d).symm
  | inr i => rfl

end VaughtConjecture.Knight.CoherentGradeCaps

end

end _Consolidated_025
