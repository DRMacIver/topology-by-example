/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Topology.Baire.Lemmas

/-!
# Choosing countably many centres of symmetric balls

Symmetry places a centre in a small ball whenever its own ball
contains the point. A countable subcover in each layer thus gives
a countable dense set, as does a dense union in the Baire case.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Develop

variable {X : Type*} [TopologicalSpace X] [Semi X]

omit [Semi X] in
private theorem separable_of_centres {B : ℕ → X → Set X}
    (hs : ∀ n x y, y ∈ B n x → x ∈ B n y)
    (hb : ∀ x, (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ B n x))
    (D : ℕ → Set X) (hc : ∀ n, (D n).Countable)
    (h : Dense (⋂ n, ⋃ d ∈ D n, interior (B n d))) : SeparableSpace X := by
  refine ⟨_, countable_iUnion hc, dense_iff_inter_open.mpr fun U ho hu ↦ ?_⟩
  obtain ⟨x, hx, he⟩ := h.inter_open_nonempty U ho hu
  obtain ⟨n, -, hn⟩ := (hb x).mem_iff.mp (ho.mem_nhds hx)
  obtain ⟨d, hd, hd'⟩ := mem_iUnion₂.mp (mem_iInter.mp he n)
  exact ⟨d, hn (hs n d x (interior_subset hd')), mem_iUnion.mpr ⟨n, hd⟩⟩

/-- A Lindelöf semimetrizable space is separable. -/
theorem Semi.separable_of_lindelof [LindelofSpace X] : SeparableSpace X := by
  obtain ⟨-, B, hs, hb⟩ := Semi.out (X := X)
  choose D hc hd using fun n ↦ isLindelof_univ.elim_countable_subcover
    (fun d ↦ interior (B n d)) (fun _ ↦ isOpen_interior) (fun x _ ↦
      mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr ((hb x).mem_of_mem trivial)⟩)
  refine separable_of_centres hs hb D hc (dense_univ.mono ?_)
  exact fun x hx ↦ mem_iInter.mpr fun n ↦ hd n hx

/-- Semimetrizability passes to subspaces, so the hereditary form follows. -/
theorem Semi.hereditarilySeparable [HereditarilyLindelofSpace X] :
    HereditarilySeparableSpace X := by
  constructor
  intro S
  have : Semi S := semi_embedding IsEmbedding.subtypeVal
  have : LindelofSpace S := isLindelof_iff_lindelofSpace.mp (HereditarilyLindelofSpace.isLindelof S)
  exact Semi.separable_of_lindelof

/-- For a Baire space it suffices to cover a dense set at every scale. -/
theorem Semi.separable_of_baire [WeaklyLindelofSpace X] [BaireSpace X] : SeparableSpace X := by
  obtain ⟨-, B, hs, hb⟩ := Semi.out (X := X)
  choose D hc hd using fun n ↦ WeaklyLindelofSpace.elim
    (fun d ↦ interior (B n d)) (fun _ ↦ isOpen_interior) (fun x ↦
      ⟨x, mem_interior_iff_mem_nhds.mpr ((hb x).mem_of_mem trivial)⟩)
  exact separable_of_centres hs hb D hc (dense_iInter_of_isOpen_nat
    (fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_interior) hd)

end TopologyByExample.Develop
