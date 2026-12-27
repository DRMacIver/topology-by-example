/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsProducts

/-!
# Products with a Lindelöf P-group

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Factor

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [PSpace G]

variable [LindelofSpace G] {H : Type} [Group H] [TopologicalSpace H]

omit [Group G] [IsTopologicalGroup G] in
theorem reverse [IsTopologicalGroup H] [PSpace H] {f : G × H → ℝ}
    (h : RFactorizableGroup H) (hf : Continuous f) : Local fun x y ↦ f (x, y) := by
  let F (y : H) (x : G) := f (x, y)
  have ht : Local F := fun y ↦
    mem_of_superset (SigmaStability.of_diagonal isClosed_diagonal.isGδ hf y)
      fun _ he ↦ funext he
  have := (countable h ht).to_subtype
  intro x
  have hs (u : range F) : {z | u.val z = u.val x} ∈ 𝓝 x := by
    obtain ⟨y, he⟩ := u.property
    have hc : Continuous u.val := he ▸
      (show Continuous (F y) from hf.comp (continuous_id.prodMk continuous_const))
    exact (PSpace.isOpen_fiber hc (u.val x)).mem_nhds (show x ∈ u.val ⁻¹' {u.val x} from rfl)
  exact mem_of_superset (SigmaStability.inter_nhds _ hs) fun z hz ↦
    funext fun y ↦ mem_iInter.mp hz ⟨F y, mem_range_self _⟩

theorem weak_product [WeaklyLindelofSpace H] (h : RFactorizableGroup H) :
    RFactorizableGroup (G × H) := by
  intro f hf
  apply descent h hf
  intro x
  exact mem_of_superset (SigmaStability.of_urysohn (hf.comp continuous_swap) x)
    fun z hz ↦ funext hz

theorem p_product [IsTopologicalGroup H] [PSpace H] (h : RFactorizableGroup H) :
    RFactorizableGroup (G × H) :=
  fun _ hf ↦ descent h hf (reverse h hf)

end Factor

end TopologyByExample.TaggedRows
