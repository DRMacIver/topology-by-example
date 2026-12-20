/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoherentLimitsSelection
public import TopologyByExample.Theorems.GridProperties

/-!
# Separation from simultaneous limits in semiregular spaces

A closed-set test restricted to regular closed sets detects failure of separation
in a coherent semiregular space whose cube is Fréchet–Urysohn.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [SemiregularSpace X] [CoherentSpace X]

omit [CoherentSpace X] in
/-- Interior points of the cluster set lie above every limit in a semiregular space. -/
theorem specLE_of_mem_interior_clusterPts {F : Filter X} {x z : X}
    (hx : F ≤ 𝓝 x) (hz : z ∈ interior {t | ClusterPt t F}) : SpecLE x z := by
  refine specLE_iff_forall_isOpen.mpr fun U hu hxu ↦ ?_
  obtain ⟨V, hv, hxv, hs⟩ := (semiregularSpace_iff_isRegularOpen.mp
    (inferInstance : SemiregularSpace X)).exists_subset_of_mem_open hxu hu
  apply hs
  rw [← isRegularOpen_iff.mp hv]
  exact interior_mono (fun _ ht ↦ ClusterPt.mem_closure_of_mem ht V
    (hx (hv.isOpen.mem_nhds hxv))) hz

/-- In semiregular spaces the simultaneous diagonal criterion gives closed
upper-bound relations for every regular closed set. -/
theorem SimultaneousDiagonal.isClosed_upperPairs_closure [FrechetUrysohnSpace (X × X)]
    (h : SimultaneousDiagonal X) {W : Set X} (hw : IsOpen W) :
    IsClosed (upperPairs (closure W)) := by
  refine isClosed_of_closure_subset ?_
  rintro ⟨x, y⟩ hp
  let F := (𝓝 x ⊓ 𝓝 y) ⊓ 𝓟 W
  let A := {t | ClusterPt t F}
  by_cases ha : A ∈ F
  · obtain ⟨U, hu, V, hv, hs⟩ := mem_inf_iff_superset.mp (mem_inf_principal.mp ha)
    obtain ⟨B, hb, hbo, hxb⟩ := mem_nhds_iff.mp hu
    obtain ⟨D, hd, hdo, hyd⟩ := mem_nhds_iff.mp hv
    obtain ⟨_, hq, t, ht, hxt, hyt⟩ := mem_closure_iff.mp hp _
      (hbo.prod hdo) ⟨hxb, hyd⟩
    obtain ⟨z, ⟨hzb, hzd⟩, hzw⟩ := mem_closure_iff.mp ht _ (hbo.inter hdo)
      ⟨specLE_iff_forall_isOpen.mp hxt B hbo hq.1,
        specLE_iff_forall_isOpen.mp hyt D hdo hq.2⟩
    have hz : z ∈ interior A := interior_maximal
      (show B ∩ D ∩ W ⊆ A from fun _ h ↦ hs ⟨hb h.1.1, hd h.1.2⟩ h.2)
      ((hbo.inter hdo).inter hw) ⟨⟨hzb, hzd⟩, hzw⟩
    exact ⟨z, subset_closure hzw, specLE_of_mem_interior_clusterPts
      (inf_le_left.trans inf_le_left) hz, specLE_of_mem_interior_clusterPts
      (inf_le_left.trans inf_le_right) hz⟩
  rw [mem_iff_ultrafilter] at ha
  push Not at ha
  obtain ⟨f, hf, ha⟩ := ha
  have he : {z | ClusterPt z f.toFilter} ∉ f :=
    fun hm ↦ ha (mem_of_superset hm fun _ hz ↦ ClusterPt.mono hz hf)
  obtain ⟨z, hz, hxz, hyz⟩ := h.directed_limits f he x
    (Ultrafilter.clusterPt_iff.mpr (hf.trans (inf_le_left.trans inf_le_left))) y
    (Ultrafilter.clusterPt_iff.mpr (hf.trans (inf_le_left.trans inf_le_right)))
  exact ⟨z, ClusterPt.mem_closure_of_mem hz W (le_principal_iff.mp (hf.trans inf_le_right)),
    hxz, hyz⟩

/-- Pairs without disjoint neighborhoods have a common upper bound. -/
theorem SimultaneousDiagonal.upperBound [FrechetUrysohnSpace (X × X)]
    (h : SimultaneousDiagonal X) {x y : X} (hn : ¬ Disjoint (𝓝 x) (𝓝 y)) :
    ∃ z, SpecLE x z ∧ SpecLE y z := by
  have hc := h.isClosed_upperPairs_closure (isOpen_univ (X := X))
  rw [closure_univ] at hc
  have hp : (x, y) ∈ upperPairs (univ : Set X) := by
    refine hc.closure_subset (mem_closure_iff_nhds.mpr fun U hu ↦ ?_)
    obtain ⟨B, hb, D, hd, hs⟩ := mem_nhds_prod_iff.mp hu
    obtain ⟨z, hzb, hzd⟩ :=
      clusterPt_iff_nonempty.mp (clusterPt_iff_not_disjoint.mpr hn) hb hd
    exact ⟨(z, z), hs ⟨hzb, hzd⟩, z, trivial, specLE_refl _, specLE_refl _⟩
  obtain ⟨z, _, hz⟩ := hp
  exact ⟨z, hz⟩

/-- In an R₀ space a common upper bound implies topological indistinguishability. -/
theorem SimultaneousDiagonal.r1Space [R0Space X] [FrechetUrysohnSpace (X × X)]
    (h : SimultaneousDiagonal X) : R1Space X where
  specializes_or_disjoint_nhds x y := by
    apply or_iff_not_imp_right.mpr
    intro hn
    obtain ⟨_, hx, hy⟩ := h.upperBound hn
    exact (specLE_iff_specializes.mp hx).symm.trans (specLE_iff_specializes.mp hy)

/-- For a T₁ space the same simultaneous diagonal condition gives Hausdorff separation. -/
theorem SimultaneousDiagonal.t2Space [T1Space X] [FrechetUrysohnSpace (X × X)]
    (h : SimultaneousDiagonal X) : T2Space X := by
  have : R1Space X := h.r1Space
  infer_instance

/-- A Fréchet cube suffices for R₁ under coherence, semiregularity and R₀. -/
theorem r1Space_of_semiregular_coherent_frechet_cube [R0Space X]
    [FrechetUrysohnSpace ((X × X) × X)] : R1Space X := by
  have : FrechetUrysohnSpace (X × X) := frechet_sq_of_frechet_cube
  exact simultaneousDiagonal_of_frechet_cube.r1Space

/-- A semiregular coherent R₀ W-space is R₁. -/
theorem r1Space_of_semiregular_coherent_wSpace [R0Space X] [WSpace X] : R1Space X := by
  have : FrechetUrysohnSpace ((X × X) × X) := WSpace.frechet_cube
  exact r1Space_of_semiregular_coherent_frechet_cube

/-- If compatible pairs have joins, the regular closed tests give every closed
test. No continuity of the join operation is assumed. -/
theorem SimultaneousDiagonal.keimelLawsonSpace_of_conditional_joins
    [FrechetUrysohnSpace (X × X)] (h : SimultaneousDiagonal X)
    (hj : ∀ x y : X, (∃ z, SpecLE x z ∧ SpecLE y z) →
      ∃ m, SpecLE x m ∧ SpecLE y m ∧ ∀ z, SpecLE x z → SpecLE y z → SpecLE m z) :
    KeimelLawsonSpace X := by
  intro C hc
  refine isClosed_of_closure_subset ?_
  rintro ⟨x, y⟩ hp
  have hn : ¬ Disjoint (𝓝 x) (𝓝 y) := by
    apply clusterPt_iff_not_disjoint.mp
    refine clusterPt_iff_nonempty.mpr fun U hu V hv ↦ ?_
    obtain ⟨B, hb, hbo, hxb⟩ := mem_nhds_iff.mp hu
    obtain ⟨D, hd, hdo, hyd⟩ := mem_nhds_iff.mp hv
    obtain ⟨_, hq, t, _, hxt, hyt⟩ := mem_closure_iff.mp hp _
      (hbo.prod hdo) ⟨hxb, hyd⟩
    exact ⟨t, hb (specLE_iff_forall_isOpen.mp hxt B hbo hq.1),
      hd (specLE_iff_forall_isOpen.mp hyt D hdo hq.2)⟩
  obtain ⟨m, hxm, hym, hl⟩ := hj x y (h.upperBound hn)
  refine ⟨m, ?_, hxm, hym⟩
  by_contra hm
  obtain ⟨U, hu, hmu, hs⟩ := (semiregularSpace_iff_isRegularOpen.mp
    (inferInstance : SemiregularSpace X)).exists_subset_of_mem_open hm hc.isOpen_compl
  have hcl := h.isClosed_upperPairs_closure (isClosed_closure (s := U)).isOpen_compl
  rw [closure_compl, isRegularOpen_iff.mp hu] at hcl
  have hin : upperPairs C ⊆ upperPairs Uᶜ := by
    rintro _ ⟨z, hz, he⟩
    exact ⟨z, fun h ↦ hs h hz, he⟩
  obtain ⟨z, hz, hx, hy⟩ := closure_minimal hin hcl hp
  exact hz (specLE_iff_forall_isOpen.mp (hl z hx hy) U hu.isOpen hmu)

end TopologyByExample
