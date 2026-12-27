/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniversalCount
public import TopologyByExample.OpenProblems.Resolved.UniversalTree
public import TopologyByExample.OpenProblems.Resolved.BanachSmallFamilies
import Mathlib.SetTheory.Cardinal.Regular

/-!
# No universal space of continuous functions of density the continuum

Suppose that 𝔠 = ℵ₂ and that some tree of size ℵ₁ has 2^ℵ₁ > ℵ₂ branches, with 2^ℵ₁ of
cofinality at most ℵ₂. Then no compact Hausdorff space K of weight at most 𝔠 has the property that
C(L) embeds into C(K) for every compact Hausdorff space L of weight at most 𝔠.

An embedding of the space built from a set of branches is described by its values on the ℵ₁ many
initial segments, up to ℵ₁ many exceptions among the branches. This leaves at most 2^ℵ₁ many
descriptions, each covering at most 𝔠 branches, and one diagonalizes against ℵ₂ pieces of the set
of descriptions. The consistency of a negative answer is a theorem of C. Brech and P. Koszmider,
*On universal Banach spaces of density continuum*, Israel J. Math. 190 (2012), 93–110, who use a
different model.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.UniversalCompacta

open CompactaAndHomogeneity Solutions.SmallAdFamilies

/-- An embedding of `C(L)` into `C(K)` admits, for every point of `L`, a functional on `C(K)` that
recovers evaluation at this point. -/
theorem exists_functional {K L : Type} [TopologicalSpace K] [TopologicalSpace L] [CompactSpace K]
    [CompactSpace L] {T : C(L, ℝ) → C(K, ℝ)} (hT : IsBoundedLinearEmbeddingCK T) (x : L) :
    ∃ ψ : C(K, ℝ) →L[ℝ] ℝ, ∀ f, ψ (T f) = f x := by
  let T' := continuousLinearMap hT.1
  obtain ⟨c, hc, hb⟩ := hT.2
  have hanti : AntilipschitzWith ⟨c⁻¹, (inv_pos.mpr hc).le⟩ T' := by
    refine ContinuousLinearMap.antilipschitz_of_bound T' fun f ↦ ?_
    change ‖f‖ ≤ c⁻¹ * ‖T f‖
    refine (ContinuousMap.norm_le _ (mul_nonneg (inv_pos.mpr hc).le (norm_nonneg _))).mpr
      fun y ↦ (le_inv_mul_iff₀ hc).mpr ?_
    rw [Real.norm_eq_abs]
    refine hb f ‖T f‖ (norm_nonneg _) (fun z ↦ ?_) y
    rw [← Real.norm_eq_abs]
    exact (T f).norm_coe_le_norm z
  let e := T'.equivRange hanti.injective (hanti.isClosed_range T'.uniformContinuous)
  let φ : T'.range →L[ℝ] ℝ := (ContinuousMap.evalCLM ℝ x).comp e.symm.toContinuousLinearMap
  obtain ⟨ψ, hψ, -⟩ := _root_.exists_extension_norm_eq _ φ
  refine ⟨ψ, fun f ↦ ?_⟩
  have h1 := hψ (e f)
  have h2 : ((e f : T'.range) : C(K, ℝ)) = T f := rfl
  rw [h2] at h1
  rw [h1]
  change (e.symm (e f)) x = f x
  rw [e.symm_apply_apply]

/-- If the index set `C` of small sets embeds into a union of ℵ₂ sets smaller than `A`, then ℵ₂
many elements of `A` can be chosen of which ℵ₂ many avoid any given one of the small sets. -/
theorem exists_diagonal {A C I : Type} (S : C → Set A) (hS : ∀ c, #(S c) ≤ 𝔠) (J : C ↪ A)
    {D : I → Set A} (hD : ∀ i, #(D i) < #A) (hcov : ⋃ i, D i = Set.univ) (hI : #I = ℵ_ 2)
    (hA : ℵ_ 2 < #A) (hc : 𝔠 < #A) :
    ∃ H : Set A, #H ≤ ℵ_ 2 ∧ ∀ c, ∃ V ⊆ H, #V = ℵ_ 2 ∧ Disjoint V (S c) := by
  have hAinf : ℵ₀ ≤ #A := (aleph0_le_aleph 2).trans hA.le
  have : Infinite A := infinite_iff.mpr hAinf
  let U (i : I) : Set A := ⋃ c : {c // J c ∈ D i}, S c.val
  have hUlt (i : I) : #(U i) < #A := by
    refine (mk_iUnion_le _).trans_lt (mul_lt_of_lt hAinf ?_ ?_)
    · exact (mk_le_of_injective (β := D i) (f := fun c ↦ ⟨J c.val, c.property⟩)
        fun c c' hcc ↦ Subtype.ext (J.injective (congrArg Subtype.val hcc))).trans_lt (hD i)
    · have h1 : ⨆ c : {c // J c ∈ D i}, #(S c.val) ≤ 𝔠 := ciSup_le' fun c ↦ hS c.val
      exact h1.trans_lt hc
  have hV (i : I) : ∃ V : Set A, V ⊆ (U i)ᶜ ∧ #V = ℵ_ 2 := by
    have h1 : #((U i)ᶜ : Set A) = #A := mk_compl_of_infinite _ (hUlt i)
    exact le_mk_iff_exists_subset.mp (hA.le.trans h1.ge)
  choose V hVU hVc using hV
  refine ⟨⋃ i, V i, ?_, fun c ↦ ?_⟩
  · have h1 : ⨆ i, #(V i) ≤ ℵ_ 2 := ciSup_le' fun i ↦ (hVc i).le
    exact (mk_iUnion_le _).trans ((mul_le_mul' hI.le h1).trans
      (mul_eq_self (aleph0_le_aleph 2)).le)
  · obtain ⟨i, hi⟩ : ∃ i, J c ∈ D i := mem_iUnion.mp (by rw [hcov]; exact mem_univ _)
    exact ⟨V i, subset_iUnion V i, hVc i, disjoint_left.mpr fun a ha hs ↦
      hVU i ha (mem_iUnion.mpr ⟨⟨c, hi⟩, hs⟩)⟩

/-- Under the two cardinal assumptions there is no universal space of continuous functions on a
compact Hausdorff space of weight at most 𝔠. -/
theorem not_universal (hc : 𝔠 = (ℵ_ 2 : Cardinal.{0})) (h : BranchCover) :
    ¬ KoszmiderUniversalCompactumWeightC := by
  classical
  rintro ⟨K, _, hK, -, hw, hU⟩
  obtain ⟨A, b, D, hb, hinj, hA, hA2, hD, hcov⟩ := h
  let N := (Ordinal.omega.{0} 1).ToType
  have hN : #N = ℵ₁ := by simp [N]
  have : Nonempty N := mk_ne_zero_iff.mp (by rw [hN]; exact (aleph_pos 1).ne')
  have h12 : (ℵ₁ : Cardinal.{0}) < ℵ_ 2 := aleph_lt_aleph.mpr one_lt_two
  have hAinf : ℵ₀ ≤ #A := (aleph0_le_aleph 2).trans hA2.le
  have hCK := mk_continuousMap_le K hw
  -- codes for the restriction of an embedding to the initial segments
  have hcodes : #(N → C(K, ℝ)) ≤ #A := by
    rw [mk_pi, prod_const, lift_id, lift_id, hN]
    refine (power_le_power_right hCK).trans (le_of_eq_of_le ?_ hA)
    rw [← two_power_aleph0, ← power_mul, aleph0_mul_eq (aleph0_le_aleph 1)]
  obtain ⟨J⟩ := hcodes
  let Good (c : N → C(K, ℝ)) (t : N) (ψ : C(K, ℝ) →L[ℝ] ℝ) : Prop :=
    ∀ m, ψ (c m) = (initial b m).indicator (fun _ ↦ 1) t
  let Ψ (c : N → C(K, ℝ)) (t : N) : C(K, ℝ) →L[ℝ] ℝ :=
    if h : ∃ ψ, Good c t ψ then h.choose else 0
  have hΨ {c : N → C(K, ℝ)} {t : N} (h : ∃ ψ, Good c t ψ) : Good c t (Ψ c t) := by
    simp only [Ψ, dite_eq_left h]
    exact h.choose_spec
  let S (c : N → C(K, ℝ)) : Set A :=
    {a | ∃ x, ∀ t, Ψ c t x = (range (b a)).indicator (fun _ ↦ 1) t}
  have hS (c : N → C(K, ℝ)) : #(S c) ≤ 𝔠 := by
    choose x hx using fun a : S c ↦ a.property
    refine (mk_le_of_injective (f := x) fun a a' haa ↦ Subtype.ext (hinj ?_)).trans hCK
    refine hb.eq_of_range_eq (Set.ext fun t ↦ ?_)
    have h1 := (hx a t).symm.trans ((congrArg (Ψ c t) haa).trans (hx a' t))
    by_cases h2 : t ∈ range (b a.val) <;> by_cases h3 : t ∈ range (b a'.val) <;>
      simp_all
  obtain ⟨H, hH, hV⟩ := exists_diagonal S hS J hD hcov (by simp) hA2 (hc.trans_lt hA2)
  have hJ : #(H ⊕ N) ≤ 𝔠 := by
    rw [mk_sum, lift_id, lift_id, hN, hc]
    exact (add_le_add hH h12.le).trans (add_eq_self (aleph0_le_aleph 2)).le
  obtain ⟨L, _, hLc, hL2, hLw, d, χ, hd, hχ⟩ :=
    exists_compact hJ (Sum.elim (fun a : H ↦ range (b a.val)) (initial b))
  have h₁ (a : H) (n : N) : χ (Sum.inl a) (d n) = (range (b a)).indicator (fun _ ↦ 1) n := hχ _ _
  have h₂ (m n : N) : χ (Sum.inr m) (d n) = (initial b m).indicator (fun _ ↦ 1) n := hχ _ _
  obtain ⟨T, hT⟩ := hU L hLc hL2 hLw
  let c (m : N) : C(K, ℝ) := T (χ (Sum.inr m))
  have hgood (t : N) : Good c t (Ψ c t) := by
    obtain ⟨ψ, hψ⟩ := exists_functional hT (d t)
    exact hΨ ⟨ψ, fun m ↦ (hψ _).trans (h₂ m t)⟩
  have hbad (t : N) : {a : H | Ψ c t (T (χ (Sum.inl a))) ≠ χ (Sum.inl a) (d t)}.Countable :=
    hb.countable_ne hinj hd h₁ h₂ ((Ψ c t).comp (continuousLinearMap hT.1))
      fun m ↦ (hgood t m).trans (h₂ m t).symm
  obtain ⟨V, hVH, hVc, hVS⟩ := hV c
  have hsub : V ⊆ ⋃ t, Subtype.val ''
      {a : H | Ψ c t (T (χ (Sum.inl a))) ≠ χ (Sum.inl a) (d t)} := by
    intro a ha
    by_contra hno
    refine disjoint_left.mp hVS ha ⟨T (χ (Sum.inl ⟨a, hVH ha⟩)), fun t ↦ ?_⟩
    rw [← h₁ ⟨a, hVH ha⟩]
    by_contra hne
    exact hno (mem_iUnion.mpr ⟨t, _, hne, rfl⟩)
  have hle : (ℵ_ 2 : Cardinal.{0}) ≤ ℵ₁ := by
    rw [← hVc]
    refine (mk_le_mk_of_subset hsub).trans ((mk_iUnion_le _).trans ?_)
    refine (mul_le_mul' hN.le (ciSup_le' fun t ↦ ?_)).trans
      (mul_eq_self (aleph0_le_aleph 1)).le
    exact ((hbad t).image _).le_aleph0.trans (aleph0_le_aleph 1)
  exact not_lt_of_ge hle h12

end TopologyByExample.OpenProblems.Resolved.UniversalCompacta
