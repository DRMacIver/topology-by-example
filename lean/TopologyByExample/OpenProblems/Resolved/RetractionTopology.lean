/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GenRetractions
public import TopologyByExample.OpenProblems.Resolved.SubgroupTopology
import Mathlib.Topology.Separation.Basic

/-!
# The group topology of a system of retractions

The kernels of the retractions `proj f a` generate a group topology on `Gp I`. If all stages are
good, every element is approximated by elements of `Below a`, the topology is Hausdorff and not
discrete, and it is discrete on every subgroup that lies in some `Below a`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.Retractions

variable {I : Type} [LinearOrder I] {f : I → ℕ → I → Gp I} {S : I → Set (Gp I)}

/-- The values of the retractions below `a` at any vector are limits. -/
theorem limit_of_good [WellFoundedLT I] (H : ∀ b, Good S f b) (a : I) (y : Gp I) :
    Limit f a fun c ↦ proj f c y := by
  have hsum (y : Gp I) (hy : ∀ p, y p ≠ 0 → Limit f a fun c ↦ proj f c (Finsupp.single p 1)) :
      Limit f a fun c ↦ proj f c y := by
    have h1 : ∀ z : ZMod 2, z ≠ 0 → z = 1 := by decide
    rw [← Finsupp.sum_single y]
    refine Finset.sum_induction (fun p ↦ Finsupp.single p (y p))
      (fun z ↦ Limit f a fun c ↦ proj f c z) (fun u v hu hv F hF ↦ ?_)
      (fun F _ ↦ ⟨0, zero_mem _, fun _ _ ↦ rfl⟩) fun p hp ↦ ?_
    · obtain ⟨g, hg, h1⟩ := hu F hF
      obtain ⟨h, hh, h2⟩ := hv F hF
      exact ⟨g + h, add_mem hg hh, fun c hc ↦ by
        change _ = proj f c (u + v)
        rw [map_add, map_add, h1 c hc, h2 c hc]⟩
    · have hp' := Finsupp.mem_support_iff.1 hp
      change Limit f a fun c ↦ proj f c (Finsupp.single p (y p))
      rw [h1 _ hp']
      exact hy p hp'
  have hbasis (j : I) : ∀ n, Limit f a fun c ↦ proj f c (Finsupp.single (j, n) 1) := by
    induction j using WellFoundedLT.induction with
    | ind j ih =>
      intro n F hF
      rcases lt_or_ge j a with hj | hj
      · exact ⟨_, single_mem hj n, fun _ _ ↦ rfl⟩
      · obtain ⟨h, hh, h1⟩ := (H j).limit n F fun c hc ↦ (hF c hc).trans_le hj
        obtain ⟨g, hg, h2⟩ := hsum h (fun p hp ↦
          ih p.1 (not_le.1 fun hjp ↦ hp (hh p hjp)) p.2) F hF
        refine ⟨g, hg, fun c hc ↦ ((h2 c hc).trans (h1 c hc)).trans ?_⟩
        have hcj := (hF c hc).trans_le hj
        change _ = proj f c (Finsupp.single (j, n) 1)
        rw [proj_single, val, ite_eq_right hcj.not_gt, ite_eq_right hcj.ne']
  exact hsum y fun p _ ↦ hbasis p.1 p.2

/-- Every vector lies in some `Below a`. -/
theorem exists_mem_below [Nonempty I] [NoMaxOrder I] (g : Gp I) : ∃ a, g ∈ Below a := by
  by_cases h : g = 0
  · obtain ⟨a⟩ := ‹Nonempty I›
    exact ⟨a, h ▸ zero_mem _⟩
  · obtain ⟨j, n, -, hj⟩ := exists_index h
    obtain ⟨a, ha⟩ := exists_gt j
    exact ⟨a, fun p hp ↦ by_contra fun h1 ↦ ((hj p h1).trans_lt ha).not_ge hp⟩

/-- The kernels of the retractions. -/
noncomputable def kernels (f : I → ℕ → I → Gp I) : Set (AddSubgroup (Gp I)) :=
  range fun a ↦ (LinearMap.ker (proj f a)).toAddSubgroup

theorem mem_nhds_kernels {O : Set (Gp I)} :
    O ∈ @nhds _ (SubgroupTopology.topology (kernels f)) 0 ↔
      ∃ F : Finset I, ∀ g, (∀ c ∈ F, proj f c g = 0) → g ∈ O := by
  classical
  rw [SubgroupTopology.mem_nhds_zero]
  constructor
  · rintro ⟨F, hF, hFK, hO⟩
    obtain ⟨F', rfl⟩ : ∃ F' : Finset I,
        F = (fun a ↦ (LinearMap.ker (proj f a)).toAddSubgroup) '' F' := by
      have h1 : (hF.toFinset : Set (AddSubgroup (Gp I))) ⊆
          (fun a ↦ (LinearMap.ker (proj f a)).toAddSubgroup) '' univ := by
        rw [image_univ, hF.coe_toFinset]
        exact hFK
      obtain ⟨F', -, h⟩ := Finset.subset_set_image_iff.1 h1
      exact ⟨F', by rw [← Finset.coe_image, h, hF.coe_toFinset]⟩
    refine ⟨F', fun g hg ↦ hO (AddSubgroup.mem_sInf.2 ?_)⟩
    rintro _ ⟨c, hc, rfl⟩
    exact hg c hc
  · rintro ⟨F, hF⟩
    refine ⟨_, F.finite_toSet.image _, image_subset_range _ _, fun g hg ↦ hF g fun c hc ↦ ?_⟩
    exact AddSubgroup.mem_sInf.1 hg _ ⟨c, hc, rfl⟩

section

variable [TopologicalSpace (Gp I)] [IsTopologicalAddGroup (Gp I)]
  (hN : ∀ O : Set (Gp I), O ∈ 𝓝 (0 : Gp I) ↔
    ∃ F : Finset I, ∀ g, (∀ c ∈ F, proj f c g = 0) → g ∈ O)
include hN

theorem mem_nhds {y : Gp I} {O : Set (Gp I)} :
    O ∈ 𝓝 y ↔ ∃ F : Finset I, ∀ g, (∀ c ∈ F, proj f c g = proj f c y) → g ∈ O := by
  rw [SubgroupTopology.mem_nhds_iff_add, hN]
  refine exists_congr fun F ↦ ⟨fun h g hg ↦ ?_, fun h g hg ↦ h _ fun c hc ↦ ?_⟩
  · have := h (g - y) fun c hc ↦ by rw [map_sub, hg c hc, sub_self]
    rwa [mem_ofPred_eq, add_sub_cancel] at this
  · rw [map_add, hg c hc, add_zero]

theorem t2Space [Nonempty I] [NoMaxOrder I] : T2Space (Gp I) := by
  refine SubgroupTopology.t2Space fun g hg ↦ ?_
  obtain ⟨a, ha⟩ := exists_mem_below g
  refine ⟨{h | proj f a h = 0}, (hN _).2 ⟨{a}, fun h hh ↦ hh a (Finset.mem_singleton_self a)⟩, ?_⟩
  exact fun h ↦ hg ((proj_of_mem ha).symm.trans h)

omit [IsTopologicalAddGroup (Gp I)] in
theorem not_discreteTopology [Nonempty I] [NoMaxOrder I] (H : ∀ b, Good S f b) :
    ¬ DiscreteTopology (Gp I) := by
  classical
  intro h
  obtain ⟨F, hF⟩ := (hN {0}).1 (by rw [nhds_discrete]; exact mem_singleton _)
  obtain ⟨a₀⟩ := ‹Nonempty I›
  let F' := insert a₀ F
  have hne : F'.Nonempty := Finset.insert_nonempty _ _
  obtain ⟨b, hb⟩ := exists_gt (F'.max' hne)
  obtain ⟨g, -, hg, h0⟩ := exists_small (b := b) (fun j _ ↦ H j)
    (fun c hc ↦ (F'.le_max' c hc).trans_lt hb) hne
  exact hg (hF g fun c hc ↦ h0 c (Finset.mem_insert_of_mem hc))

theorem discreteTopology_of_subset {A : Set (Gp I)} {a : I} (hA : A ⊆ Below a) :
    DiscreteTopology A := by
  refine discreteTopology_iff_singleton_mem_nhds.2 fun x ↦ ?_
  refine (mem_nhds_subtype _ _ _).2 ⟨{h | proj f a h = proj f a x.val},
    (mem_nhds hN).2 ⟨{a}, fun h hh ↦ hh a (Finset.mem_singleton_self a)⟩, fun h hh ↦ ?_⟩
  have h1 : proj f a h.val = proj f a x.val := hh
  rw [proj_of_mem (hA h.property), proj_of_mem (hA x.property)] at h1
  exact Subtype.ext h1

end

end TopologyByExample.OpenProblems.Resolved.Retractions
