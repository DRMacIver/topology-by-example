/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Uniform neighbourhoods of a slice over a P-space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.SigmaStability

variable {X H : Type} [TopologicalSpace X] [TopologicalSpace H] [PSpace H]
  {U : Set (X × H)} {h : H}

/-- Projecting along a Lindelöf factor onto a P-space is a closed map. -/
theorem open_tube [LindelofSpace X] (ho : IsOpen U) (hh : ∀ x, (x, h) ∈ U) :
    {k : H | ∀ x, (x, k) ∈ U} ∈ 𝓝 h := by
  choose P V hoP hp hv hhV hs using fun x ↦ mem_nhds_prod_iff'.mp (ho.mem_nhds (hh x))
  obtain ⟨C, hc, hcov⟩ := LindelofSpace.elim_nhds_subcover P
    (fun x ↦ (hoP x).mem_nhds (hp x))
  have : Countable C := hc.to_subtype
  refine mem_of_superset ((PSpace.isOpen_iInter (fun x : C ↦ V x.val)
    (fun x ↦ hv _)).mem_nhds (mem_iInter.mpr fun x ↦ hhV _)) (fun k hk x ↦ ?_)
  obtain ⟨y, hy, hx⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ x)
  exact hs y ⟨hx, mem_iInter.mp hk ⟨y, hy⟩⟩

/-- For a weakly Lindelöf factor every nearby slice lies in the closure. -/
theorem weak_tube [WeaklyLindelofSpace X] (ho : IsOpen U) (hh : ∀ x, (x, h) ∈ U) :
    {k : H | ∀ x, (x, k) ∈ closure U} ∈ 𝓝 h := by
  choose P V hoP hp hv hhV hs using fun x ↦ mem_nhds_prod_iff'.mp (ho.mem_nhds (hh x))
  obtain ⟨C, hc, hd⟩ := WeaklyLindelofSpace.elim P hoP (fun x ↦ ⟨x, hp x⟩)
  have : Countable C := hc.to_subtype
  refine mem_of_superset ((PSpace.isOpen_iInter (fun x : C ↦ V x.val)
    (fun x ↦ hv _)).mem_nhds (mem_iInter.mpr fun x ↦ hhV _)) (fun k hk x ↦ ?_)
  apply map_mem_closure (f := fun x ↦ (x, k)) (continuous_id.prodMk continuous_const) (hd x)
  intro y hy
  obtain ⟨z, hz, hy⟩ := mem_iUnion₂.mp hy
  exact hs z ⟨hy, mem_iInter.mp hk ⟨z, hz⟩⟩

end TopologyByExample.SigmaStability
