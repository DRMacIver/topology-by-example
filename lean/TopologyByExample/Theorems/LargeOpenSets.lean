/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.OmegaResolvable
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Operators.PairedSpace

/-!
# Disjoint dense sets from a bound on the size of a basis

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OmegaResolvableSpace

noncomputable section

open Cardinal

variable {X : Type*} [TopologicalSpace X]

/-- Choose a separate representative of each basic open set for every colour. -/
theorem of_large_opens {B : Set (Set X)} (hb : IsTopologicalBasis B)
    (h : ∀ U : Set X, IsOpen U → U.Nonempty → max ℵ₀ (#B) ≤ #U) :
    OmegaResolvableSpace X := by
  classical
  let C := {U ∈ B | U.Nonempty}
  have hs : #(ℕ × C) ≤ max ℵ₀ (#B) := by
    rw [mk_prod, mk_nat, lift_aleph0, lift_uzero]
    exact mul_le_of_le (le_max_left _ _) (le_max_left _ _)
      ((mk_le_mk_of_subset (show C ⊆ B from fun _ hu => hu.1)).trans (le_max_right _ _))
  obtain ⟨f, hf, hu⟩ := exists_injective_choice (fun t : ℕ × C => t.2.val)
    (fun t => hs.trans (h _ (hb.isOpen t.2.property.1) t.2.property.2))
  refine ⟨fun n => range fun u => f (n, u), fun n =>
    dense_iff_inter_open.mpr fun U ho ⟨x, hx⟩ => ?_, fun m n hmn => ?_⟩
  · obtain ⟨V, hv, hxv, hsub⟩ := hb.exists_subset_of_mem_open hx ho
    let v : C := ⟨V, hv, x, hxv⟩
    exact ⟨f (n, v), hsub (hu (n, v)), mem_range_self v⟩
  · refine disjoint_left.mpr ?_
    rintro _ ⟨u, rfl⟩ ⟨v, he⟩
    exact hmn (congrArg Prod.fst (hf he.symm))

/-- Countably many homeomorphic copies of any nonempty open set cover a
homogeneous Lindelöf space. Consequently a large space has large opens. -/
theorem large_opens [HomogeneousSpace X] [LindelofSpace X] (hc : ¬ #X < 𝔠)
    (U : Set X) (ho : IsOpen U) (hn : U.Nonempty) : 𝔠 ≤ #U := by
  obtain ⟨x, hx⟩ := hn
  let : Nonempty X := ⟨x⟩
  choose e he using HomogeneousSpace.out x
  obtain ⟨g, hg⟩ := isLindelof_univ.indexed_countable_subcover
    (fun y => e y '' U) (fun y => (e y).isOpenMap U ho)
    (fun y _ => mem_iUnion.mpr ⟨y, x, hx, he y⟩)
  let f (t : ℕ × U) : X := e (g t.1) t.2.val
  have hs : Function.Surjective f := by
    intro y
    obtain ⟨n, z, hz, rfl⟩ := mem_iUnion.mp (hg (mem_univ y))
    exact ⟨(n, ⟨z, hz⟩), rfl⟩
  have hle := mk_le_of_surjective hs
  rw [mk_prod, mk_nat, lift_aleph0, lift_uzero] at hle
  exact le_of_not_gt fun hlt => hc
    (hle.trans_lt (mul_lt_of_lt aleph0_le_continuum aleph0_lt_continuum hlt))

/-- In a homogeneous Lindelöf space of size at least the continuum, a
basis of size at most the continuum gives countably many disjoint dense sets. -/
theorem of_homogeneous [HomogeneousSpace X] [LindelofSpace X]
    [WeightAtMostContinuum X] (hc : ¬ #X < 𝔠) : OmegaResolvableSpace X := by
  obtain ⟨B, hb, hB⟩ := WeightAtMostContinuum.out (X := X)
  exact of_large_opens hb fun U ho hn =>
    (max_le aleph0_le_continuum hB).trans (large_opens hc U ho hn)

end

end TopologyByExample.OmegaResolvableSpace
