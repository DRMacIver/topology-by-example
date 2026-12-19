/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFanArms
public import TopologyByExample.Theorems.ProjectionFanCofinite
public import TopologyByExample.Theorems.ProjectionFanMetric
import Mathlib.Topology.Metrizable.Basic

/-!
# Separation at the hub and compactness

In a regular space complete normality can be checked off one exceptional
point. For compactness, a neighbourhood of the hub in the cofinite star
leaves only finitely many compact arms to cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.IndependentProjection.Fan

open Space

variable {X Y ι : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem extend [RegularSpace Y] [CompletelyNormalSpace X] {e : X → Y}
    (he : IsOpenEmbedding e) (z : Y) (h : ∀ y, y = z ∨ y ∈ range e) :
    CompletelyNormalSpace Y := by
  refine ⟨fun A B hab hba ↦ ?_⟩
  have eq (D : Set Y) : D = e '' (e ⁻¹' D) ∪ (D ∩ {z}) := by
    refine le_antisymm ?_ (union_subset (image_preimage_subset _ _) inter_subset_left)
    intro y hy
    rcases h y with rfl | ⟨x, rfl⟩
    · exact .inr ⟨hy, rfl⟩
    exact .inl ⟨x, hy, rfl⟩
  have cross (D E : Set Y) (hd : Disjoint D (closure E)) :
      Disjoint (𝓝ˢ (D ∩ {z})) (𝓝ˢ E) := by
    by_cases hz : z ∈ D
    · rw [inter_singleton_of_mem hz, nhdsSet_singleton, disjoint_nhds_nhdsSet]
      exact hd.notMem_of_mem_left hz
    rw [inter_singleton_eq_empty.mpr hz, nhdsSet_empty]
    exact disjoint_bot_left
  rw [eq A, nhdsSet_union, disjoint_sup_left]
  refine ⟨?_, cross _ _ hba⟩
  rw [eq B, nhdsSet_union, disjoint_sup_right]
  refine ⟨?_, (cross B A hab.symm).symm.mono_left (nhdsSet_mono (image_preimage_subset _ _))⟩
  have hc (D : Set Y) : closure (e ⁻¹' D) ⊆ e ⁻¹' closure D :=
    closure_minimal (preimage_mono subset_closure) (isClosed_closure.preimage he.continuous)
  have hs := completely_normal ((hab.preimage e).mono_left (hc A))
    ((hba.preimage e).mono_right (hc B))
  rw [← separatedNhds_iff_disjoint] at hs ⊢
  obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := hs
  exact ⟨_, _, he.isOpenMap _ hu, he.isOpenMap _ hv, image_mono ha, image_mono hb,
    disjoint_image_of_injective he.injective hd⟩

variable {F : Filter ι} {P : Set X} {o : X}

/-- The punctured sum embeds in the corresponding metric star. -/
theorem arms_metric [Nonempty ι] [MetrizableSpace X] :
    MetrizableSpace (WithDiscreteTopology ι × {x : X // x ≠ o}) := by
  have : MetrizableSpace (Space (⊥ : Filter ι) univ o) := metrizable
  exact (away_open (F := (⊥ : Filter ι)) (P := univ) (o := o)).isEmbedding.metrizableSpace

theorem completelyNormal [Nonempty ι] [MetrizableSpace X] [RegularSpace (Space F P o)] :
    CompletelyNormalSpace (Space F P o) :=
  by
    have := arms_metric (ι := ι) (o := o)
    exact extend away_open hub cover

theorem compact [CompactSpace X] : CompactSpace (Space (cofinite : Filter ι) univ o) := by
  classical
  refine ⟨isCompact_iff_finite_subcover.mpr fun U hu hc ↦ ?_⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hc (mem_univ hub))
  let D := {i | ¬ MapsTo (arm i) univ (U j)}
  have hd : D.Finite := mem_cofinite.mp ((hu j).2 hj).2
  have hk : IsCompact (⋃ i ∈ D, range (arm i : X → Space (cofinite : Filter ι) univ o)) :=
    hd.isCompact_biUnion fun i _ ↦ isCompact_range (continuous_arm i)
  obtain ⟨t, ht⟩ := hk.elim_finite_subcover U hu (subset_univ _ |>.trans hc)
  refine ⟨insert j t, ?_⟩
  rw [Finset.set_biUnion_insert]
  rintro (_ | ⟨i, y⟩) _
  · exact .inl hj
  by_cases hi : i ∈ D
  · exact .inr (ht (mem_iUnion₂.mpr ⟨i, hi, y.val, arm_ne _ y.prop⟩))
  exact .inl (by simpa only [arm_ne i y.prop] using
    (show MapsTo (arm i) univ (U j) from not_not.mp hi) (mem_univ y.val))



/-- Close up a smaller common neighbourhood in every arm, and also a
neighbourhood of the prescribed closed set on the required arms. -/
theorem regular [MetrizableSpace X] (hF : F ≤ cofinite) (hp : IsClosed P) :
    RegularSpace (Space F P o) := by
  classical
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset ?_
  rintro (_ | ⟨i, y⟩) U hu
  · obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp hu
    obtain ⟨⟨A, ha, he⟩, hf⟩ := ho.2 hm
    obtain ⟨B, hb, hc, hs⟩ := exists_mem_nhds_isClosed_subset ha
    let D := {i | MapsTo (arm i) P V}
    let C (i : ι) := if i ∈ D then B ∪ P else B
    have hin (i : ι) : B ⊆ C i := by unfold C; split <;> simp
    have aux (i : ι) : ∃ T, IsOpen T ∧ C i ⊆ T ∧ closure T ⊆ arm i ⁻¹' V := by
      refine normal_exists_closure_subset ?_ (ho.1 i) ?_
      · unfold C
        split
        · exact hc.union hp
        exact hc
      unfold C
      split
      · next hi => exact union_subset (fun _ h ↦ he _ (hs h)) hi
      exact fun _ h ↦ he _ (hs h)
    choose T ht ht' hsub using aux
    let W := ⋂ i, (retract i : Space F P o → X) ⁻¹' T i
    have inside (i : ι) (x : X) (hx : x ∈ T i) : arm i x ∈ W := by
      refine mem_iInter.mpr fun j ↦ ?_
      rw [mem_preimage]
      by_cases hj : j = i
      · subst j
        rwa [retract_arm]
      rw [retract_other hj]
      exact ht' _ (hin _ (mem_of_mem_nhds hb))
    have hh : (hub : Space F P o) ∈ W := mem_iInter.mpr fun i ↦
      ht' i (hin i (mem_of_mem_nhds hb))
    have hw : IsOpen W := by
      refine ⟨fun i ↦ ?_, fun _ ↦ ⟨⟨B, hb, fun i x hx ↦ inside i x (ht' i (hin i hx))⟩, ?_⟩⟩
      · have eq : arm i ⁻¹' W = T i := by
          refine Subset.antisymm (fun x hx ↦ ?_) (inside i)
          have h := mem_iInter.mp (show arm i x ∈ W from hx) i
          rwa [mem_preimage, retract_arm] at h
        rw [eq]
        exact ht i
      filter_upwards [hf] with i hi x hx
      apply inside i x
      apply ht' i
      unfold C
      rw [ite_eq_left (show i ∈ D from hi)]
      exact .inr hx
    refine ⟨_, mem_of_superset (hw.mem_nhds hh) subset_closure, isClosed_closure, ?_⟩
    rintro (_ | ⟨i, y⟩) hy
    · exact hv hm
    have h : pt i y ∈ (retract i : Space F P o → X) ⁻¹' closure (T i) :=
      closure_minimal ((show W ⊆ retract i ⁻¹' T i from iInter_subset _ i).trans
        (preimage_mono subset_closure))
        (isClosed_closure.preimage (continuous_retract hF i)) hy
    rw [← arm_ne i y.prop, mem_preimage, retract_arm] at h
    rw [← arm_ne i y.prop]
    exact hv (hsub _ h)
  rw [nhds_pt] at hu
  obtain ⟨B, hb, hc, hs⟩ := exists_mem_nhds_isClosed_subset
    (inter_mem (mem_map.mp hu) (isOpen_compl_singleton.mem_nhds y.prop))
  refine ⟨_, (continuous_retract hF i).continuousAt.preimage_mem_nhds ?_,
    hc.preimage (continuous_retract hF i), ?_⟩
  · rwa [← arm_ne i y.prop, retract_arm]
  rintro (_ | ⟨j, z⟩) hz
  · exact ((hs hz).2 rfl).elim
  rw [← arm_ne j z.prop, mem_preimage] at hz
  by_cases he : i = j
  · subst j
    rw [retract_arm] at hz
    rw [← arm_ne i z.prop]
    exact (hs hz).1
  rw [retract_other he] at hz
  exact ((hs hz).2 rfl).elim

end TopologyByExample.IndependentProjection.Fan
