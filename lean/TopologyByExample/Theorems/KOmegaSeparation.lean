/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.TietzeExtension
public import Mathlib.Topology.Inseparable
public import TopologyByExample.Theorems.CompactTests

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
