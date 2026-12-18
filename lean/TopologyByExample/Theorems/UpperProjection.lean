/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# An open-map obstruction to compact open bases

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- A map which is both open and continuous transports every compact open set.
A densely ordered chain without a minimum has no nonempty such set in its upper topology. -/
theorem not_prespectral_of_open_map_to_upper {α Y : Type*} [LinearOrder α]
    [DenselyOrdered α] [NoMinOrder α] [TopologicalSpace Y] [Nonempty Y]
    {f : Y → WithUpper α} (hc : Continuous f) (ho : IsOpenMap f) :
    ¬ PrespectralSpace Y := by
  classical
  have : DenselyOrdered (WithUpper α) := ‹DenselyOrdered α›
  have : NoMinOrder (WithUpper α) := ‹NoMinOrder α›
  intro h
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨K, ⟨hk, hkc⟩, hy, _⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (mem_univ y) isOpen_univ
  let S := f '' K
  have hs : S ⊆ ⋃ a : S, Ioi a.val := by
    intro x hx
    apply mem_iUnion.mpr
    rcases IsUpper.exists_Ioi_subset_of_mem_nhds ((ho K hk).mem_nhds hx) with
      ⟨a, ha, he⟩ | he
    · obtain ⟨b, hab, hbx⟩ := exists_between ha
      exact ⟨⟨b, he hab⟩, hbx⟩
    · obtain ⟨b, hbx⟩ := exists_lt x
      exact ⟨⟨b, show b ∈ f '' K from he.symm ▸ mem_univ b⟩, hbx⟩
  obtain ⟨F, hF⟩ := (hkc.image hc).elim_finite_subcover (fun a : S ↦ Ioi a.val)
    (fun _ ↦ isOpen_Ioi) hs
  obtain ⟨a, ha, _⟩ := mem_iUnion₂.mp (hF (mem_image_of_mem f hy))
  let b := F.min' ⟨a, ha⟩
  obtain ⟨c, hc, hcb⟩ := mem_iUnion₂.mp (hF b.property)
  exact (F.min'_le c hc).not_gt hcb

/-- Projection onto the right-order factor rules out a compact open basis. -/
theorem RightOrderRealsTimesDiscreteReals.not_prespectral :
    ¬ PrespectralSpace (WithUpper ℝ × WithDiscreteTopology ℝ) :=
  not_prespectral_of_open_map_to_upper (α := ℝ) continuous_fst isOpenMap_fst

end TopologyByExample
