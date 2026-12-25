/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.Algebra.BigOperators.Finsupp.Basic
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Theorems.CpExtraDensity
import Mathlib.Data.Finset.Finsupp

/-!
# Generic characters of free abelian groups under Martin's axiom

Martin's axiom for `ℵ₁` dense sets implies that in a compact Hausdorff space with the countable
chain condition any `ℵ₁` dense open sets have a common point. We apply this to the space of all
characters of the free abelian group on a set `I`, that is, to the power `𝕋 ^ I` of the circle:
given at most `ℵ₁` infinite sets `Y` of elements whose coefficient at `α` vanishes, there is a
character that takes values arbitrarily close to its value at the basis element `α` on each of
these sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.GenericCharacters

/-- Martin's axiom for compact Hausdorff spaces with the countable chain condition. -/
theorem exists_mem_of_ma {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] [Nonempty X]
    {κ : Cardinal.{0}} (hMA : SetTheory.MartinsAxiomKappa κ)
    (hccc : ∀ S : Set (Set X), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    {𝒪 : Set (Set X)} (h𝒪 : ∀ O ∈ 𝒪, IsOpen O ∧ Dense O) (hcard : #𝒪 ≤ κ) :
    ∃ x, ∀ O ∈ 𝒪, x ∈ O := by
  let P : Type := {U : Set X // IsOpen U ∧ U.Nonempty}
  let _ : Preorder P :=
    { le := fun U V ↦ V.val ⊆ U.val
      lt := fun U V ↦ V.val ⊆ U.val ∧ ¬ U.val ⊆ V.val
      lt_iff_le_not_ge := fun _ _ ↦ Iff.rfl
      le_refl := fun _ ↦ Subset.rfl
      le_trans := fun _ _ _ h h' ↦ h'.trans h }
  have : Nonempty P := ⟨⟨univ, isOpen_univ, univ_nonempty⟩⟩
  have hP : SetTheory.CCC P := by
    intro A hA
    have h1 : (Subtype.val '' A).Countable := by
      refine hccc _ (by rintro _ ⟨U, -, rfl⟩; exact U.property) ?_
      rintro _ ⟨U, hU, rfl⟩ _ ⟨V, hV, rfl⟩ hne
      by_contra hdis
      have hne' : (U.val ∩ V.val).Nonempty := not_disjoint_iff_nonempty_inter.1 hdis
      exact hA U hU V hV (fun h ↦ hne (congrArg _ h))
        ⟨⟨U.val ∩ V.val, U.property.1.inter V.property.1, hne'⟩, inter_subset_left,
          inter_subset_right⟩
    exact countable_of_injective_of_countable_image Subtype.val_injective.injOn h1
  let D : Set X → Set P := fun O ↦ {U | closure U.val ⊆ O}
  obtain ⟨G, ⟨hGne, hGdir, -⟩, hG⟩ := hMA P hP (D '' 𝒪) (by
    rintro _ ⟨O, hO, rfl⟩
    refine ⟨fun U V hUV hU ↦ (closure_mono hUV).trans hU, fun U ↦ ?_⟩
    obtain ⟨x, hxU, hxO⟩ := (h𝒪 O hO).2.inter_open_nonempty U.val U.property.1 U.property.2
    obtain ⟨V, hV, hVc, hVs⟩ := exists_mem_nhds_isClosed_subset
      ((U.property.1.inter (h𝒪 O hO).1).mem_nhds ⟨hxU, hxO⟩)
    exact ⟨⟨interior V, isOpen_interior, x, mem_interior_iff_mem_nhds.2 hV⟩,
      fun y hy ↦ (hVs (closure_minimal interior_subset hVc hy)).2,
      fun y hy ↦ (hVs (interior_subset hy)).1⟩) (mk_image_le.trans hcard)
  obtain ⟨x, hx⟩ : (⋂ U : G, closure U.val.val).Nonempty := by
    have : Nonempty G := hGne.to_subtype
    refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _ ?_
      (fun U ↦ U.val.property.2.closure) (fun U ↦ isClosed_closure.isCompact)
      fun U ↦ isClosed_closure
    intro U V
    obtain ⟨W, hW, h1, h2⟩ := hGdir U.val U.property V.val V.property
    exact ⟨⟨W, hW⟩, closure_mono h1, closure_mono h2⟩
  refine ⟨x, fun O hO ↦ ?_⟩
  obtain ⟨U, hUG, hU⟩ := hG _ (mem_image_of_mem D hO)
  exact hU (mem_iInter.1 hx ⟨U, hUG⟩)

/-! ### Characters -/

variable {I : Type}

/-- The value of the character with values `r` at the basis on an element of the free abelian
group. -/
def ev (r : I → UnitAddCircle) (g : I →₀ ℤ) : UnitAddCircle := g.sum fun β k ↦ k • r β

theorem ev_add (r : I → UnitAddCircle) (g h : I →₀ ℤ) : ev r (g + h) = ev r g + ev r h := by
  classical
  exact Finsupp.sum_add_index' (fun _ ↦ zero_smul _ _) fun _ _ _ ↦ add_smul _ _ _

theorem ev_single (r : I → UnitAddCircle) (β : I) : ev r (Finsupp.single β 1) = r β := by
  simp [ev]

theorem ev_zero (r : I → UnitAddCircle) : ev r 0 = 0 := Finsupp.sum_zero_index

theorem ev_neg (r : I → UnitAddCircle) (g : I →₀ ℤ) : ev r (-g) = -ev r g := by
  rw [eq_neg_iff_add_eq_zero, ← ev_add, neg_add_cancel, ev_zero]

theorem ev_sub (r : I → UnitAddCircle) (g h : I →₀ ℤ) : ev r (g - h) = ev r g - ev r h := by
  rw [sub_eq_add_neg, ev_add, ev_neg, sub_eq_add_neg]

theorem ev_congr {r r' : I → UnitAddCircle} {g : I →₀ ℤ} (h : ∀ β, g β ≠ 0 → r β = r' β) :
    ev r g = ev r' g :=
  Finset.sum_congr rfl fun β hβ ↦
    congrArg (g β • ·) (h β (Finsupp.mem_support_iff.1 hβ))

theorem continuous_ev (g : I →₀ ℤ) : Continuous fun r : I → UnitAddCircle ↦ ev r g :=
  continuous_finsetSum _ fun β _ ↦ (continuous_zsmul (g β)).comp (continuous_apply β)

theorem ev_update [DecidableEq I] (r : I → UnitAddCircle) (γ : I) (s : UnitAddCircle)
    (g : I →₀ ℤ) : ev (r + Pi.single γ s) g = ev r g + g γ • s := by
  have h1 : ev (r + Pi.single γ s) g = ev r g + g.sum fun β k ↦ k • (Pi.single γ s : I → _) β := by
    simp only [ev, Pi.add_apply, smul_add, Finsupp.sum_add]
  rw [h1, Finsupp.sum, Finset.sum_eq_single γ, Pi.single_eq_same]
  · intro β _ hβ
    rw [Pi.single_eq_of_ne hβ, smul_zero]
  · intro hγ
    rw [Finsupp.notMem_support_iff.1 hγ, zero_smul]

theorem norm_coe_le (x : ℝ) : ‖(x : UnitAddCircle)‖ ≤ |x| := by
  rw [UnitAddCircle.norm_eq]
  simpa using round_le x 0

/-- Division by a non-zero integer in the circle. -/
theorem exists_zsmul_eq {k : ℤ} (hk : k ≠ 0) (c : UnitAddCircle) :
    ∃ s : UnitAddCircle, k • s = c ∧ ‖s‖ ≤ 1 / |(k : ℝ)| := by
  obtain ⟨x, hx, rfl⟩ : ∃ x : ℝ, |x| ≤ 1 ∧ (x : UnitAddCircle) = c := by
    obtain ⟨y, rfl⟩ := QuotientAddGroup.mk_surjective c
    refine ⟨y - round y, (abs_sub_round y).trans (by norm_num), ?_⟩
    have h0 : ((round y : ℝ) : UnitAddCircle) = 0 :=
      (AddCircle.coe_eq_zero_iff _).2 ⟨round y, by simp⟩
    change ((y - round y : ℝ) : UnitAddCircle) = (y : UnitAddCircle)
    rw [AddCircle.coe_sub, h0, sub_zero]
  have hk' : (k : ℝ) ≠ 0 := Int.cast_ne_zero.2 hk
  refine ⟨((x / k : ℝ) : UnitAddCircle), ?_, (norm_coe_le _).trans ?_⟩
  · rw [← AddCircle.coe_zsmul, zsmul_eq_mul, mul_div_cancel₀ _ hk']
  · rw [abs_div]
    exact div_le_div_of_nonneg_right hx (abs_nonneg _)

/-- Basic neighbourhoods in the power of the circle. -/
theorem exists_basic {O : Set (I → UnitAddCircle)} (hO : IsOpen O) {r : I → UnitAddCircle}
    (hr : r ∈ O) : ∃ (S : Finset I) (δ : ℝ), 0 < δ ∧
      ∀ r' : I → UnitAddCircle, (∀ β ∈ S, ‖r' β - r β‖ < δ) → r' ∈ O := by
  classical
  obtain ⟨S, U, hU, hs⟩ := isOpen_pi_iff.1 hO r hr
  have h1 : ∀ β, ∃ δ > 0, β ∈ S → Metric.ball (r β) δ ⊆ U β := fun β ↦ by
    by_cases hβ : β ∈ S
    · obtain ⟨δ, hδ, h⟩ := Metric.isOpen_iff.1 (hU β hβ).1 _ (hU β hβ).2
      exact ⟨δ, hδ, fun _ ↦ h⟩
    · exact ⟨1, one_pos, fun h ↦ absurd h hβ⟩
  choose δ hδ h using h1
  obtain ⟨ε, hε, hle⟩ : ∃ ε > 0, ∀ β ∈ S, ε ≤ δ β := by
    rcases S.eq_empty_or_nonempty with rfl | hne
    · exact ⟨1, one_pos, by simp⟩
    · exact ⟨S.inf' hne δ, (Finset.lt_inf'_iff _).2 fun β _ ↦ hδ β,
        fun β hβ ↦ Finset.inf'_le _ hβ⟩
  refine ⟨S, ε, hε, fun r' hr' ↦ hs fun β hβ ↦ h β hβ ?_⟩
  rw [Metric.mem_ball, dist_eq_norm]
  exact (hr' β hβ).trans_le (hle β hβ)

theorem dense_near {Y : Set (I →₀ ℤ)} (hY : Y.Infinite) {α : I} (hα : ∀ g ∈ Y, g α = 0) {ε : ℝ}
    (hε : 0 < ε) : Dense {r : I → UnitAddCircle | ∃ g ∈ Y, ‖ev r g - r α‖ < ε} := by
  classical
  refine dense_iff_inter_open.2 fun O hO ⟨r, hr⟩ ↦ ?_
  obtain ⟨S, δ, hδ, hS⟩ := exists_basic hO hr
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hδ
  have hfin : ((insert α S).finsupp fun _ ↦ Finset.Icc (-(N + 1 : ℤ)) (N + 1) :
      Set (I →₀ ℤ)).Finite := Finset.finite_toSet _
  obtain ⟨g, hgY, hg⟩ := (hY.sdiff hfin).nonempty
  obtain ⟨γ, hγ0, hγ⟩ : ∃ γ, g γ ≠ 0 ∧ (γ ∈ S → (N + 1 : ℤ) < |g γ|) := by
    by_contra! hcon
    refine hg (Finset.mem_coe.2 (Finset.mem_finsupp_iff.2 ⟨fun β hβ ↦ ?_, fun β _ ↦ ?_⟩))
    · exact Finset.mem_insert_of_mem (hcon β (Finsupp.mem_support_iff.1 hβ)).1
    · rw [Finset.mem_Icc, ← abs_le]
      by_cases h : g β = 0
      · rw [h, abs_zero]; positivity
      · exact (hcon β h).2
  have hγα : γ ≠ α := fun h ↦ hγ0 (h ▸ hα g hgY)
  obtain ⟨s, hs, hsn⟩ := exists_zsmul_eq hγ0 (r α - ev r g)
  refine ⟨r + Pi.single γ s, hS _ fun β hβ ↦ ?_, g, hgY, ?_⟩
  · rw [Pi.add_apply, add_sub_cancel_left]
    by_cases h : β = γ
    · subst h
      rw [Pi.single_eq_same]
      refine hsn.trans_lt (lt_trans ?_ hN)
      have h1 : ((N : ℝ) + 1) < |(g β : ℝ)| := by exact_mod_cast hγ hβ
      exact one_div_lt_one_div_of_lt (by positivity) h1
    · rw [Pi.single_eq_of_ne h, norm_zero]; exact hδ
  · rw [ev_update, hs, Pi.add_apply, Pi.single_eq_of_ne hγα.symm, add_zero, add_sub_cancel,
      sub_self, norm_zero]
    exact hε

theorem isOpen_near (Y : Set (I →₀ ℤ)) (α : I) (ε : ℝ) :
    IsOpen {r : I → UnitAddCircle | ∃ g ∈ Y, ‖ev r g - r α‖ < ε} := by
  have : {r : I → UnitAddCircle | ∃ g ∈ Y, ‖ev r g - r α‖ < ε} =
      ⋃ g ∈ Y, {r | ‖ev r g - r α‖ < ε} := by ext r; simp
  rw [this]
  exact isOpen_biUnion fun g _ ↦
    isOpen_lt ((continuous_ev g).sub (continuous_apply α)).norm continuous_const

theorem dense_ne {g : I →₀ ℤ} (hg : g ≠ 0) : Dense {r : I → UnitAddCircle | ev r g ≠ 0} := by
  classical
  refine dense_iff_inter_open.2 fun O hO ⟨r, hr⟩ ↦ ?_
  by_cases h0 : ev r g = 0
  · obtain ⟨S, δ, hδ, hS⟩ := exists_basic hO hr
    obtain ⟨γ, hγ⟩ := Finsupp.ne_iff.1 hg
    rw [Finsupp.zero_apply] at hγ
    have hk : 0 < |(g γ : ℝ)| := abs_pos.2 (Int.cast_ne_zero.2 hγ)
    obtain ⟨x, hx0, hx⟩ := exists_between (lt_min hδ (one_div_pos.2 hk))
    refine ⟨r + Pi.single γ (x : UnitAddCircle), hS _ fun β _ ↦ ?_, ?_⟩
    · rw [Pi.add_apply, add_sub_cancel_left]
      by_cases h : β = γ
      · subst h
        rw [Pi.single_eq_same]
        refine (norm_coe_le _).trans_lt ?_
        rw [abs_of_pos hx0]
        exact hx.trans_le (min_le_left _ _)
      · rw [Pi.single_eq_of_ne h, norm_zero]; exact hδ
    · change ev _ g ≠ 0
      rw [ev_update, h0, zero_add, ← AddCircle.coe_zsmul, Ne, AddCircle.coe_eq_zero_iff]
      rintro ⟨n, hn⟩
      rw [zsmul_eq_mul, zsmul_eq_mul, mul_one] at hn
      have h1 : |(g γ : ℝ)| * x < 1 := by
        have := hx.trans_le (min_le_right _ _)
        rwa [lt_div_iff₀ hk, mul_comm] at this
      have h2 : |(n : ℝ)| < 1 := by rw [hn, abs_mul, abs_of_pos hx0]; exact h1
      have h3 : n = 0 := Int.abs_lt_one_iff.1 (by exact_mod_cast h2)
      rw [h3, Int.cast_zero] at hn
      exact (mul_ne_zero (Int.cast_ne_zero.2 hγ) hx0.ne') hn.symm
  · exact ⟨r, hr, h0⟩

/-- **Generic characters.** Given at most `ℵ₁` infinite sets of elements with vanishing
coefficient at given basis elements, some character approximates its values at these basis
elements on each of the sets, and does not vanish at a given element. -/
theorem exists_generic {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (hMA : SetTheory.MartinsAxiomKappa κ)
    {T : Type} (hT : #T ≤ κ) (Y : T → Set (I →₀ ℤ)) (α : T → I) (ε : T → ℝ)
    (hY : ∀ t, (Y t).Infinite) (hα : ∀ t, ∀ g ∈ Y t, g (α t) = 0) (hε : ∀ t, 0 < ε t)
    (g₀ : I →₀ ℤ) : ∃ r : I → UnitAddCircle,
      (∀ t, ∃ g ∈ Y t, ‖ev r g - r (α t)‖ < ε t) ∧ (g₀ ≠ 0 → ev r g₀ ≠ 0) := by
  let O : Option T → Set (I → UnitAddCircle) := fun t ↦ t.elim {r | g₀ ≠ 0 → ev r g₀ ≠ 0}
    fun t ↦ {r | ∃ g ∈ Y t, ‖ev r g - r (α t)‖ < ε t}
  obtain ⟨r, hr⟩ := exists_mem_of_ma hMA TopologyByExample.ccc_pi_of_separable (𝒪 := range O) (by
    rintro _ ⟨t, rfl⟩
    cases t with
    | none =>
      by_cases h : g₀ = 0
      · have : O none = Set.univ := eq_univ_of_forall fun r h' ↦ absurd h h'
        rw [this]; exact ⟨isOpen_univ, dense_univ⟩
      · have : O none = {r | ev r g₀ ≠ 0} := by
          ext r; exact ⟨fun h' ↦ h' h, fun h' _ ↦ h'⟩
        rw [this]
        exact ⟨isOpen_ne_fun (continuous_ev g₀) continuous_const, dense_ne h⟩
    | some t => exact ⟨isOpen_near _ _ _, dense_near (hY t) (hα t) (hε t)⟩)
    (mk_range_le.trans (by
      rw [mk_option]
      exact add_le_of_le hκ hT (one_le_aleph0.trans hκ)))
  exact ⟨r, fun t ↦ hr _ ⟨some t, rfl⟩, hr _ ⟨none, rfl⟩⟩

end TopologyByExample.OpenProblems.Resolved.GenericCharacters
