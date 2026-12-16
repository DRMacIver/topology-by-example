/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Inseparable
public import Mathlib.Topology.TietzeExtension
public import TopologyByExample.Theorems.CompactTests

/-!
# `TopologyByExample.Theorems.SparseTwin069`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.KOmegaSeparation
section _Consolidated_001

/-!
# `k_ω`-spaces: hemicompactness without `T₁`, and normality

A regular space whose topology is determined by an increasing sequence of compact sets is
hemicompact (pass to the Kolmogorov quotient, which is `T₁`). A space whose topology is determined
by an increasing sequence of compact Hausdorff subspaces is normal, hence Hausdorff: disjoint
closed sets are separated by a continuous real function, built stage by stage with the Tietze
extension theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Function TopologyByExample.CompactTests

namespace TopologyByExample.SatA

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Preimages of compact sets under the quotient to the Kolmogorov quotient are compact. -/
theorem isCompact_preimage_separationQuotient_mk {L : Set (SeparationQuotient X)}
    (hL : IsCompact L) : IsCompact (SeparationQuotient.mk ⁻¹' L : Set X) := by
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  have hopen := (SeparationQuotient.isOpenQuotientMap_mk (X := X)).isOpenMap
  obtain ⟨t, ht⟩ := hL.elim_finite_subcover (fun i ↦ SeparationQuotient.mk '' U i)
    (fun i ↦ hopen _ (hU i)) fun z hz ↦ by
      obtain ⟨a, rfl⟩ := SeparationQuotient.surjective_mk z
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hz)
      exact mem_iUnion.mpr ⟨i, mem_image_of_mem _ hi⟩
  refine ⟨t, fun a ha ↦ ?_⟩
  obtain ⟨i, hi, hai⟩ := mem_iUnion₂.mp (ht (show SeparationQuotient.mk a ∈ L from ha))
  exact mem_iUnion₂.mpr ⟨i, hi, by
    rw [← SeparationQuotient.preimage_image_mk_open (hU i)]; exact hai⟩

/-- Regular `k_{ω,1}`-spaces are hemicompact. -/
theorem regular_omega_hemicompact [RegularSpace X] (h : KOmega false X) : Hemicompact X := by
  have h' : KOmega false (SeparationQuotient X) :=
    omega_quotient SeparationQuotient.isQuotientMap_mk h
  obtain ⟨hQ⟩ := omega_hemi h'
  obtain ⟨L, hL, hc⟩ := hQ
  refine ⟨fun m ↦ SeparationQuotient.mk ⁻¹' L m, fun m ↦
    isCompact_preimage_separationQuotient_mk (hL m), fun A hA ↦ ?_⟩
  obtain ⟨m, hm⟩ := hc _ (hA.image SeparationQuotient.continuous_mk)
  exact ⟨m, fun a ha ↦ hm (mem_image_of_mem _ ha)⟩


/-- Every stage of a Hausdorff compact testing sequence is closed. -/
theorem isClosed_stage {K : ℕ → Set X} (hm : Monotone K) (hk : ∀ n, IsCompact (K n))
    (ht : ∀ n, T2Space (K n))
    (ha : ∀ A : Set X, (∀ n, IsClosed ((Subtype.val : K n → X) ⁻¹' A)) → IsClosed A) (n : ℕ) :
    IsClosed (K n) := by
  apply ha
  intro m
  rcases le_total n m with hnm | hmn
  · have := ht m
    apply IsCompact.isClosed
    rw [IsEmbedding.subtypeVal.isCompact_iff]
    rw [image_preimage_eq_of_subset (by simpa using hm hnm)]
    exact hk n
  · rw [show ((Subtype.val : K m → X) ⁻¹' K n) = univ from
      eq_univ_of_forall fun z ↦ hm hmn z.property]
    exact isClosed_univ

/-- Extend a function continuous on a closed subset `B` of a compact Hausdorff closed set `S`,
equal to `0` on `F` and `1` on `G`, to a function on `S` with the same properties. -/
theorem exists_extension_stage {S B F G : Set X} (hSk : IsCompact S) (hS2 : T2Space S)
    (hSc : IsClosed S) (hBS : B ⊆ S) (hB : IsClosed B) (hF : IsClosed F) (hG : IsClosed G)
    (hFG : Disjoint F G) {g : X → ℝ} (hg : ContinuousOn g B)
    (hgF : EqOn g (fun _ ↦ 0) (F ∩ B)) (hgG : EqOn g (fun _ ↦ 1) (G ∩ B)) :
    ∃ g' : X → ℝ, ContinuousOn g' S ∧ EqOn g' g B ∧ EqOn g' (fun _ ↦ 0) (F ∩ S) ∧
      EqOn g' (fun _ ↦ 1) (G ∩ S) := by
  classical
  have : CompactSpace S := isCompact_iff_compactSpace.mp hSk
  let h : X → ℝ := fun z ↦ if z ∈ B then g z else if z ∈ F then 0 else 1
  let D : Set X := B ∪ (F ∩ S) ∪ (G ∩ S)
  have hDS : D ⊆ S := union_subset (union_subset hBS inter_subset_right) inter_subset_right
  have hDc : IsClosed D := (hB.union (hF.inter hSc)).union (hG.inter hSc)
  have hhB : EqOn h g B := fun z hz ↦ by simp [h, hz]
  have hhF : EqOn h (fun _ ↦ 0) (F ∩ S) := fun z hz ↦ by
    by_cases hzB : z ∈ B
    · simpa [h, hzB] using hgF ⟨hz.1, hzB⟩
    · simp [h, hzB, hz.1]
  have hhG : EqOn h (fun _ ↦ 1) (G ∩ S) := fun z hz ↦ by
    by_cases hzB : z ∈ B
    · simpa [h, hzB] using hgG ⟨hz.1, hzB⟩
    · have : z ∉ F := fun hzF ↦ hFG.le_bot ⟨hzF, hz.1⟩
      simp [h, hzB, this]
  have hcont : ContinuousOn h D := by
    refine ContinuousOn.union_of_isClosed
      (ContinuousOn.union_of_isClosed ?_ ?_ hB (hF.inter hSc)) ?_ (hB.union (hF.inter hSc))
      (hG.inter hSc)
    · exact hg.congr hhB
    · exact continuousOn_const.congr hhF
    · exact continuousOn_const.congr hhG
  let s' : Set S := Subtype.val ⁻¹' D
  have hs' : IsClosed s' := hDc.preimage continuous_subtypeVal
  have hf : Continuous fun z : s' ↦ h z.val.val := by
    have := (continuousOn_iff_continuous_domRestrict.mp hcont)
    exact this.comp (Continuous.subtype_mk (continuous_subtypeVal.comp continuous_subtypeVal)
      (fun z : s' ↦ z.property))
  obtain ⟨g0, hg0⟩ := ContinuousMap.exists_restrict_eq hs' (⟨_, hf⟩ : C(s', ℝ))
  have hg0' (z : S) (hz : z.val ∈ D) : g0 z = h z.val :=
    congrArg (fun c : C(s', ℝ) ↦ c ⟨z, hz⟩) hg0
  let g' : X → ℝ := fun z ↦ if hz : z ∈ S then g0 ⟨z, hz⟩ else 0
  have hg' (z : X) (hz : z ∈ D) : g' z = h z := by
    simp only [g', hDS hz, dite_true]; exact hg0' ⟨z, hDS hz⟩ hz
  refine ⟨g', ?_, fun z hz ↦ ?_, fun z hz ↦ ?_, fun z hz ↦ ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    convert g0.continuous using 1
    ext z
    simp [g', z.property]
  · rw [hg' z (Or.inl (Or.inl hz)), hhB hz]
  · rw [hg' z (Or.inl (Or.inr hz)), hhF hz]
  · rw [hg' z (Or.inr hz), hhG hz]

/-- In a space with a Hausdorff compact testing sequence, disjoint closed sets are separated by a
continuous real function. -/
theorem exists_continuous_separating_of_omega (h : KOmega true X) {F G : Set X} (hF : IsClosed F)
    (hG : IsClosed G) (hFG : Disjoint F G) :
    ∃ f : X → ℝ, Continuous f ∧ EqOn f (fun _ ↦ 0) F ∧ EqOn f (fun _ ↦ 1) G := by
  classical
  obtain ⟨K, hm, hk, ht, hu, ha⟩ := h.out
  have hKc := isClosed_stage hm hk (fun n ↦ ht rfl n) ha
  let P : ℕ → (X → ℝ) → Prop := fun n g ↦
    ContinuousOn g (K n) ∧ EqOn g (fun _ ↦ 0) (F ∩ K n) ∧ EqOn g (fun _ ↦ 1) (G ∩ K n)
  have step (n : ℕ) (g : {g : X → ℝ // P n g}) :
      ∃ g' : {g : X → ℝ // P (n + 1) g}, EqOn g'.val g.val (K n) := by
    obtain ⟨g', h1, h2, h3, h4⟩ := exists_extension_stage (hk (n + 1)) (ht rfl (n + 1))
      (hKc (n + 1)) (hm (Nat.le_succ n)) (hKc n) hF hG hFG g.property.1 g.property.2.1
      g.property.2.2
    exact ⟨⟨g', h1, h3, h4⟩, h2⟩
  choose s hs using step
  have base : ∃ g : X → ℝ, P 0 g := by
    obtain ⟨g', h1, -, h3, h4⟩ := exists_extension_stage (B := ∅) (g := fun _ ↦ 0) (hk 0)
      (ht rfl 0) (hKc 0) (empty_subset _) isClosed_empty hF hG hFG continuousOn_const
      (fun z hz ↦ absurd hz.2 id) (fun z hz ↦ absurd hz.2 id)
    exact ⟨g', h1, h3, h4⟩
  obtain ⟨g0, hg0⟩ := base
  let f : ∀ n, {g : X → ℝ // P n g} := fun n ↦ Nat.rec ⟨g0, hg0⟩ (fun k v ↦ s k v) n
  have hf (n : ℕ) : f (n + 1) = s n (f n) := rfl
  have hcompat (m n : ℕ) (hmn : m ≤ n) : EqOn (f n).val (f m).val (K m) := by
    induction hmn with
    | refl => exact fun _ _ ↦ rfl
    | step hle ih =>
      rename_i k
      intro z hz
      rw [hf]
      exact (hs k (f k) (hm hle hz)).trans (ih hz)
  have hex (z : X) : ∃ n, z ∈ K n := mem_iUnion.mp (hu ▸ mem_univ z)
  let F' : X → ℝ := fun z ↦ (f (Nat.find (hex z))).val z
  have hF' (n : ℕ) (z : X) (hz : z ∈ K n) : F' z = (f n).val z :=
    (hcompat _ n (Nat.find_min' (hex z) hz) (Nat.find_spec (hex z))).symm
  refine ⟨F', continuous_iff_isClosed.mpr fun A hA ↦ ha _ fun n ↦ ?_, fun z hz ↦ ?_,
    fun z hz ↦ ?_⟩
  · have hc : Continuous fun z : K n ↦ F' z.val := by
      have := continuousOn_iff_continuous_domRestrict.mp (f n).property.1
      convert this using 1
      ext z
      exact hF' n z z.property
    exact hA.preimage hc
  · exact (f _).property.2.1 ⟨hz, Nat.find_spec (hex z)⟩
  · exact (f _).property.2.2 ⟨hz, Nat.find_spec (hex z)⟩

/-- Every space with a Hausdorff compact testing sequence is normal. -/
theorem omega_normal (h : KOmega true X) : NormalSpace X := by
  constructor
  intro F G hF hG hFG
  obtain ⟨f, hf, hF0, hG1⟩ := exists_continuous_separating_of_omega h hF hG hFG
  refine ⟨f ⁻¹' Iio (1 / 2), f ⁻¹' Ioi (1 / 2), isOpen_Iio.preimage hf, isOpen_Ioi.preimage hf,
    fun z hz ↦ ?_, fun z hz ↦ ?_, ?_⟩
  · simp [hF0 hz]
  · simp only [mem_preimage, mem_Ioi, hG1 hz]; norm_num
  · exact disjoint_left.mpr fun z h1 h2 ↦ lt_asymm h1 h2

/-- Every space with a Hausdorff compact testing sequence is Hausdorff. -/
theorem omega_t2 (h : KOmega true X) : T2Space X := by
  have := omega_t1 h
  have := omega_normal h
  infer_instance

end TopologyByExample.SatA

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.OnePointCompactificationKC
section _Consolidated_002

/-!
# The one-point compactification of a Hausdorff space is `k₂`-Hausdorff

If `X` is Hausdorff and `f g : K → X*` are continuous maps from a compact Hausdorff space, then the
coincidence set `{f = g}` is closed. Local compactness of `X` is not needed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter
open scoped OnePoint

namespace TopologyByExample.SatL

universe u

variable {X : Type u} [TopologicalSpace X]

/-- If `f z = ∞`, `g z` is an original point, and `z` lies in the closure of the coincidence set,
we get a contradiction. -/
private theorem false_of_infty [T2Space X] {K : Type u} [TopologicalSpace K] [CompactSpace K]
    [T2Space K] {f g : K → OnePoint X} (hf : Continuous f) (hg : Continuous g) {z : K} {b : X}
    (hz : z ∈ closure {x | f x = g x}) (hfz : f z = ∞) (hgz : g z = (b : OnePoint X)) : False := by
  have hU : g ⁻¹' range ((↑) : X → OnePoint X) ∈ 𝓝 z :=
    (OnePoint.isOpen_range_coe.preimage hg).mem_nhds ⟨b, hgz.symm⟩
  obtain ⟨N, ⟨hN, hNc⟩, hNU⟩ := (closed_nhds_basis z).mem_iff.mp hU
  have hNcomp : IsCompact (N ∩ closure {x | f x = g x}) :=
    hNc.isCompact.inter_right isClosed_closure
  set C : Set (OnePoint X) := g '' (N ∩ closure {x | f x = g x}) with hC
  have hCc : IsCompact C := hNcomp.image hg
  have hCsub : C ⊆ range ((↑) : X → OnePoint X) := by
    rintro _ ⟨w, hw, rfl⟩
    exact hNU hw.1
  set C' : Set X := ((↑) : X → OnePoint X) ⁻¹' C with hC'
  have hCeq : ((↑) : X → OnePoint X) '' C' = C := image_preimage_eq_of_subset hCsub
  have hC'c : IsCompact C' := OnePoint.isOpenEmbedding_coe.isInducing.isCompact_iff.mpr
    (hCeq ▸ hCc)
  have hopen : IsOpen (((↑) '' C' : Set (OnePoint X))ᶜ) :=
    OnePoint.isOpen_compl_image_coe.mpr ⟨hC'c.isClosed, hC'c⟩
  have hW : f ⁻¹' (((↑) '' C' : Set (OnePoint X))ᶜ) ∩ N ∈ 𝓝 z :=
    inter_mem ((hopen.preimage hf).mem_nhds (by
      rw [mem_preimage, hfz]; rintro ⟨x, _, hx⟩; exact OnePoint.coe_ne_infty x hx)) hN
  obtain ⟨w, ⟨hw1, hwN⟩, hwZ⟩ := mem_closure_iff_nhds.mp hz _ hW
  apply hw1
  rw [hCeq, hC]
  exact ⟨w, ⟨hwN, subset_closure hwZ⟩, hwZ.symm⟩

/-- The one-point compactification of a Hausdorff space is `k₂`-Hausdorff. -/
theorem kTwoHausdorff_onePoint [T2Space X] : CompactTests.KTwoHausdorff (OnePoint X) where
  out K _ _ _ f g hf hg := by
    refine closure_subset_iff_isClosed.mp fun z hz ↦ ?_
    by_contra hne
    induction hfz : f z using OnePoint.rec with
    | infty =>
      induction hgz : g z using OnePoint.rec with
      | infty => exact hne (hfz.trans hgz.symm)
      | coe b => exact false_of_infty hf hg hz hfz hgz
    | coe a =>
      induction hgz : g z using OnePoint.rec with
      | infty =>
        refine false_of_infty hg hf (f := g) (g := f) ?_ hgz hfz
        simpa only [eq_comm] using hz
      | coe b =>
        have hab : a ≠ b := fun h ↦ hne (by simp [hfz, hgz, h])
        obtain ⟨U, V, hU, hV, ha, hb, hUV⟩ := t2_separation hab
        have hW : f ⁻¹' ((↑) '' U) ∩ g ⁻¹' ((↑) '' V) ∈ 𝓝 z :=
          inter_mem ((OnePoint.isOpenMap_coe U hU |>.preimage hf).mem_nhds ⟨a, ha, hfz.symm⟩)
            ((OnePoint.isOpenMap_coe V hV |>.preimage hg).mem_nhds ⟨b, hb, hgz.symm⟩)
        obtain ⟨w, ⟨⟨x, hx, hxw⟩, ⟨y, hy, hyw⟩⟩, hwZ⟩ := mem_closure_iff_nhds.mp hz _ hW
        have : x = y := OnePoint.coe_injective (by rw [hxw, hyw]; exact hwZ)
        exact (disjoint_left.mp hUV hx) (this ▸ hy)

end TopologyByExample.SatL

end
end _Consolidated_002
