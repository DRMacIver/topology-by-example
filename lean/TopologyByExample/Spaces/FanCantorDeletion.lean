/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.CountableDeletionCantor
public import TopologyByExample.Theorems.CountableClosed
public import TopologyByExample.Theorems.DispersionPoint

/-!
# A Knaster–Kuratowski fan times the Cantor space, with countable deletions

Let `P` be the Knaster–Kuratowski fan without its apex and `C = ℕ → Bool` the Cantor space. The
points of the space are an apex `∞` and the points of `P × C`. A neighbourhood of a point of
`P × C` contains a product neighbourhood of it with a countable set removed; a neighbourhood of
`∞` contains `∞` and all points `(y, c)` with `y` within some `ε > 0` of the apex of the fan, with
a countable set removed.

* Countable sets are closed, so there is no nontrivial convergent sequence.
* The distance of `y` to the apex of the fan (and `0` at `∞`) is a nonconstant continuous real
  function, so the space is not strongly connected.
* Without `∞` the space maps continuously and injectively into the totally disconnected space
  `P × C`, so `∞` is a dispersion point once the space is connected.
* The space is connected. Let `A` be clopen with `∞ ∈ A`. Since `P × C` is second countable, the
  deletions needed for the openness of `A` and of its complement can be gathered into countable
  sets. Choose `c ∈ C` outside their projections; on the slice `P × {c}` together with `∞`,
  which is a copy of the fan, `A` is clopen and contains the apex, so it contains the whole
  slice. A point outside `A` would have a product neighbourhood outside `A` up to a countable set,
  and this neighbourhood meets such a slice.

The declarations are in the namespace `TopologyByExample.FanCantorDeletion`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FanCantorDeletion

open KnasterKuratowski

/-- The punctured fan. -/
abbrev P : Type := ↥({apexPt}ᶜ : Set KnasterKuratowskiFan)

/-- The Cantor space. -/
abbrev C : Type := ℕ → Bool

/-- The distance to the apex of the fan. -/
def r (w : P × C) : ℝ := dist (w.1 : KnasterKuratowskiFan) apexPt

theorem continuous_r : Continuous r :=
  (continuous_subtypeVal.comp continuous_fst).dist continuous_const

theorem r_pos (w : P × C) : 0 < r w := dist_pos.2 w.1.property

/-- The points: an apex and the points of `P × C`. -/
inductive Pt : Type
  /-- The added apex. -/
  | top : Pt
  /-- A point of `P × C`. -/
  | pt : P × C → Pt

open Pt

theorem pt_injective : Function.Injective pt := fun _ _ h ↦ by injection h

/-- The topology: product neighbourhoods and neighbourhoods of the apex, minus countable sets. -/
instance : TopologicalSpace Pt where
  IsOpen U := (∀ z, pt z ∈ U → ∃ V : Set (P × C), IsOpen V ∧ z ∈ V ∧
      ∃ S : Set (P × C), S.Countable ∧ ∀ w ∈ V, w ∉ S → pt w ∈ U) ∧
    (top ∈ U → ∃ ε > 0, ∃ S : Set (P × C), S.Countable ∧ ∀ w, r w < ε → w ∉ S → pt w ∈ U)
  isOpen_univ := ⟨fun z _ ↦ ⟨univ, isOpen_univ, trivial, ∅, countable_empty,
      fun _ _ _ ↦ trivial⟩, fun _ ↦ ⟨1, one_pos, ∅, countable_empty, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter U U' hU hU' := by
    refine ⟨fun z hz ↦ ?_, fun hz ↦ ?_⟩
    · obtain ⟨V, hV, hzV, S, hS, hVU⟩ := hU.1 z hz.1
      obtain ⟨V', hV', hzV', S', hS', hVU'⟩ := hU'.1 z hz.2
      exact ⟨V ∩ V', hV.inter hV', ⟨hzV, hzV'⟩, S ∪ S', hS.union hS',
        fun w hw hwS ↦ ⟨hVU w hw.1 fun h ↦ hwS (Or.inl h), hVU' w hw.2 fun h ↦ hwS (Or.inr h)⟩⟩
    · obtain ⟨ε, hε, S, hS, hU⟩ := hU.2 hz.1
      obtain ⟨ε', hε', S', hS', hU'⟩ := hU'.2 hz.2
      exact ⟨min ε ε', lt_min hε hε', S ∪ S', hS.union hS', fun w hw hwS ↦
        ⟨hU w (hw.trans_le (min_le_left _ _)) fun h ↦ hwS (Or.inl h),
          hU' w (hw.trans_le (min_le_right _ _)) fun h ↦ hwS (Or.inr h)⟩⟩
  isOpen_sUnion 𝒰 h𝒰 := by
    refine ⟨fun z hz ↦ ?_, fun hz ↦ ?_⟩
    · obtain ⟨U, hU𝒰, hzU⟩ := mem_sUnion.1 hz
      obtain ⟨V, hV, hzV, S, hS, hVU⟩ := (h𝒰 U hU𝒰).1 z hzU
      exact ⟨V, hV, hzV, S, hS, fun w hw hwS ↦ subset_sUnion_of_mem hU𝒰 (hVU w hw hwS)⟩
    · obtain ⟨U, hU𝒰, hzU⟩ := mem_sUnion.1 hz
      obtain ⟨ε, hε, S, hS, hU⟩ := (h𝒰 U hU𝒰).2 hzU
      exact ⟨ε, hε, S, hS, fun w hw hwS ↦ subset_sUnion_of_mem hU𝒰 (hU w hw hwS)⟩

/-- Countable sets are closed. -/
theorem isClosed_of_countable {s : Set Pt} (hs : s.Countable) : IsClosed s := by
  rw [← isOpen_compl_iff]
  have hS : (pt ⁻¹' s).Countable := hs.preimage pt_injective
  exact ⟨fun z _ ↦ ⟨univ, isOpen_univ, trivial, pt ⁻¹' s, hS, fun w _ hw ↦ hw⟩,
    fun _ ↦ ⟨1, one_pos, pt ⁻¹' s, hS, fun w _ hw ↦ hw⟩⟩

theorem isOpen_image_pt {V : Set (P × C)} (hV : IsOpen V) : IsOpen (pt '' V) :=
  ⟨fun z hz ↦ ⟨V, hV, (pt_injective.mem_set_image).1 hz, ∅, countable_empty,
    fun w hw _ ↦ mem_image_of_mem _ hw⟩, fun h ↦ by simp at h⟩

/-- The open sets, read in `P × C`, up to a single countable set. -/
theorem exists_reduce {U : Set Pt} (hU : IsOpen U) : ∃ W : Set (P × C), IsOpen W ∧
    pt ⁻¹' U ⊆ W ∧ ∃ S : Set (P × C), S.Countable ∧ ∀ w ∈ W, w ∉ S → pt w ∈ U := by
  have h : ∀ z : pt ⁻¹' U, ∃ V : Set (P × C), IsOpen V ∧ z.val ∈ V ∧
      ∃ S : Set (P × C), S.Countable ∧ ∀ w ∈ V, w ∉ S → pt w ∈ U := fun z ↦ hU.1 z.val z.property
  choose V hV hzV S hS hVU using h
  obtain ⟨T, hT, hTV⟩ := isOpen_iUnion_countable V hV
  refine ⟨⋃ z, V z, isOpen_iUnion hV, fun z hz ↦ mem_iUnion.2 ⟨⟨z, hz⟩, hzV _⟩,
    ⋃ z ∈ T, S z, hT.biUnion fun z _ ↦ hS z, fun w hw hwS ↦ ?_⟩
  rw [← hTV] at hw
  obtain ⟨z, hzT, hwz⟩ := mem_iUnion₂.1 hw
  exact hVU z w hwz fun h ↦ hwS (mem_biUnion hzT h)

/-- On a slice avoiding the deletions, an open set traces an open subset of the fan. -/
theorem isOpen_slice {U : Set Pt} {W S : Set (P × C)} (hW : IsOpen W) (hUW : pt ⁻¹' U ⊆ W)
    (hWU : ∀ w ∈ W, w ∉ S → pt w ∈ U) {c : C} (hc : c ∉ Prod.snd '' S) :
    IsOpen {y : KnasterKuratowskiFan | ∃ h : y ≠ apexPt, pt (⟨y, h⟩, c) ∈ U} := by
  have hP : IsOpen ({apexPt}ᶜ : Set KnasterKuratowskiFan) := isOpen_compl_singleton
  have heq : {y : KnasterKuratowskiFan | ∃ h : y ≠ apexPt, pt (⟨y, h⟩, c) ∈ U} =
      Subtype.val '' ((fun y : P ↦ (y, c)) ⁻¹' W) := by
    ext y
    constructor
    · rintro ⟨h, hy⟩
      exact ⟨⟨y, h⟩, hUW hy, rfl⟩
    · rintro ⟨y', hy', rfl⟩
      exact ⟨y'.property, hWU _ hy' fun h ↦ hc ⟨_, h, rfl⟩⟩
  rw [heq]
  exact hP.isOpenMap_subtypeVal _ (hW.preimage (continuous_id.prodMk continuous_const))

/-- A clopen set containing the apex is everything. -/
theorem eq_univ_of_isClopen {A : Set Pt} (hA : IsClopen A) (htop : top ∈ A) : A = univ := by
  obtain ⟨WA, hWA, hAW, SA, hSA, hWAU⟩ := exists_reduce hA.isOpen
  obtain ⟨WB, hWB, hBW, SB, hSB, hWBU⟩ := exists_reduce hA.isClosed.isOpen_compl
  obtain ⟨ε, hε, S0, hS0, hS0A⟩ := hA.isOpen.2 htop
  refine eq_univ_of_forall fun x ↦ ?_
  rcases x with _ | z0
  · exact htop
  by_contra hz0
  obtain ⟨V1, V2, hV1, hV2, hz1, hz2, hV⟩ := isOpen_prod_iff.1 hWB z0.1 z0.2 (hBW hz0)
  obtain ⟨N, hN⟩ := CountableDeletionCantor.exists_cylinder hV2 hz2
  obtain ⟨c, hcN, hcS⟩ := CountableDeletionCantor.exists_agree_notMem z0.2 N
    (((hSA.union hSB).union hS0).image Prod.snd)
  have hcA : c ∉ Prod.snd '' SA := fun h ↦ hcS (image_mono (subset_union_left.trans
    subset_union_left) h)
  have hcB : c ∉ Prod.snd '' SB := fun h ↦ hcS (image_mono (subset_union_right.trans
    subset_union_left) h)
  have hc0 : c ∉ Prod.snd '' S0 := fun h ↦ hcS (image_mono subset_union_right h)
  let Q : Set KnasterKuratowskiFan := {y | y = apexPt ∨ ∃ h : y ≠ apexPt, pt (⟨y, h⟩, c) ∈ A}
  have hQc : Qᶜ = {y : KnasterKuratowskiFan | ∃ h : y ≠ apexPt, pt (⟨y, h⟩, c) ∈ Aᶜ} := by
    ext y
    simp only [Q, mem_compl_iff, mem_ofPred_eq, not_or, not_exists]
    constructor
    · rintro ⟨h1, h2⟩
      exact ⟨h1, h2 h1⟩
    · rintro ⟨h1, h2⟩
      exact ⟨h1, fun _ ↦ h2⟩
  have hQo : IsOpen Q := by
    rw [Metric.isOpen_iff]
    rintro y (rfl | ⟨h, hy⟩)
    · refine ⟨ε, hε, fun y' hy' ↦ ?_⟩
      by_cases h' : y' = apexPt
      · exact Or.inl h'
      · exact Or.inr ⟨h', hS0A _ (by simpa [r] using hy') fun hm ↦ hc0 ⟨_, hm, rfl⟩⟩
    · have ho := isOpen_slice hWA hAW hWAU hcA
      obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 ho y ⟨h, hy⟩
      exact ⟨δ, hδ, fun y' hy' ↦ Or.inr (hball hy')⟩
  have hQcl : IsClosed Q := by
    rw [← isOpen_compl_iff, hQc]
    exact isOpen_slice hWB hBW hWBU hcB
  have hQ := KnasterKuratowski.eq_univ_of_isClopen ⟨hQcl, hQo⟩ (Or.inl rfl)
  have hy0 : (z0.1 : KnasterKuratowskiFan) ∈ Q := hQ ▸ mem_univ _
  rcases hy0 with h | ⟨_, hy0⟩
  · exact z0.1.property h
  have hmem : (z0.1, c) ∈ WB := hV ⟨hz1, hN c hcN⟩
  exact hWBU _ hmem (fun h ↦ hcB ⟨_, h, rfl⟩) hy0

instance : PreconnectedSpace Pt := by
  refine preconnectedSpace_iff_clopen.2 fun A hA ↦ ?_
  by_cases h : top ∈ A
  · exact Or.inr (eq_univ_of_isClopen hA h)
  · exact Or.inl (compl_univ_iff.1 (eq_univ_of_isClopen hA.compl h))

theorem nonempty_P : Nonempty P := by
  obtain ⟨q⟩ : Nonempty PuncturedKnasterKuratowskiFan := inferInstance
  exact ⟨⟨⟨q.val, mem_insert_of_mem _ q.property⟩, fun h ↦ apex_not_mem_puncturedFan (by
    have h' : q.val = apex := congrArg Subtype.val h
    rw [← h']
    exact q.property)⟩⟩

/-- Reading a point off the apex in `P × C`. -/
def toProd (w0 : P × C) : Pt → P × C
  | top => w0
  | pt w => w

theorem isTotallyDisconnected_compl_top : IsTotallyDisconnected ({top}ᶜ : Set Pt) := by
  intro t ht htc
  obtain ⟨w0⟩ : Nonempty (P × C) := ⟨(nonempty_P.some, fun _ ↦ true)⟩
  have hcont : ContinuousOn (toProd w0) {top}ᶜ := by
    refine continuousOn_iff'.2 fun V hV ↦ ⟨pt '' V, isOpen_image_pt hV, ?_⟩
    ext x
    rcases x with _ | w
    · simp
    · simp [toProd, pt_injective.mem_set_image]
  have hinj : InjOn (toProd w0) t := by
    intro x hx y hy hxy
    rcases x with _ | x
    · exact absurd rfl (ht hx)
    rcases y with _ | y
    · exact absurd rfl (ht hy)
    exact congrArg pt hxy
  have : TotallyDisconnectedSpace P := KnasterKuratowskiFan.totallyDisconnectedSpace_compl_apex
  have hsub := (htc.image _ (hcont.mono ht)).subsingleton
  exact fun x hx y hy ↦ hinj hx hy (hsub (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

theorem hasDispersionPoint : HasDispersionPoint Pt :=
  { exists_point := ⟨top, isTotallyDisconnected_compl_top⟩ }

theorem not_hasNontrivialConvergentSequence : ¬ HasNontrivialConvergentSequence Pt :=
  CountableClosed.noSequence fun _ hs ↦ isClosed_of_countable hs

/-- The distance to the apex, as a function on the space. -/
def height : Pt → ℝ
  | top => 0
  | pt w => r w

theorem continuous_height : Continuous height := by
  refine ⟨fun O hO ↦ ⟨fun z hz ↦ ⟨r ⁻¹' O, hO.preimage continuous_r, hz, ∅, countable_empty,
    fun w hw _ ↦ hw⟩, fun h0 ↦ ?_⟩⟩
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hO 0 h0
  refine ⟨ε, hε, ∅, countable_empty, fun w hw _ ↦ hball ?_⟩
  rw [Metric.mem_ball, Real.dist_eq, sub_zero]
  change |r w| < ε
  rw [abs_of_pos (r_pos w)]
  exact hw

theorem not_stronglyConnectedSpace : ¬ StronglyConnectedSpace Pt := by
  intro h
  obtain ⟨w⟩ : Nonempty (P × C) := ⟨(nonempty_P.some, fun _ ↦ true)⟩
  have := h.apply_eq_apply ⟨height, continuous_height⟩ top (pt w)
  exact (r_pos w).ne this

end TopologyByExample.FanCantorDeletion
