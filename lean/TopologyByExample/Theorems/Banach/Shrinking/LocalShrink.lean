/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.LocalBands
public import TopologyByExample.Theorems.Banach.Shrinking.RadialChange

/-!
# Shrinking fibres above a neighbourhood of the boundary

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking

universe u

variable {X E : Type u} [NormedAddCommGroup X] [NormedAddCommGroup E]
  [NormedSpace ℝ E] [Nontrivial E] {f : FibreMap X (Disk E)}
  {α : X → ℝ} {V : Set ((X × Disk E) × X × Disk E)}

/-- The local form of shrinking one fibre. -/
def SmallAt (g : X × Disk E → X × Disk E)
    (V : Set ((X × Disk E) × X × Disk E)) (x : X) : Prop :=
  ∃ W ∈ 𝓝 x, ∀ p q, p.1 ∈ W → q.1 ∈ W → (g p, g q) ∈ V

omit [NormedSpace ℝ E] [Nontrivial E] in
/-- The fibres contracted to points of the boundary stay small after
any continuous change of the output coordinates. -/
theorem smallAt_of_mem_edge (hf : CoversBoundary f) (ho : IsOpen V)
    (hd : ∀ p, (p, p) ∈ V) {x : X} (hx : x ∈ f.edge)
    (m : X × Disk E ≃ₜ X × Disk E) : SmallAt (m ∘ f.g) V x := by
  let p := f.g (x, centre E)
  obtain ⟨A, ha, B, hb, h⟩ := mem_nhds_prod_iff.mp (ho.mem_nhds (hd (m p)))
  have he := f.contracts_edge hf hx _
    (m.continuous.continuousAt.preimage_mem_nhds (inter_mem ha hb))
  exact ⟨_, he, fun a b h₁ h₂ ↦ h ⟨(h₁ a.2).1, (h₂ b.2).2⟩⟩

/-- Find the outer neighbourhood so that each remaining fibre in its
closure comes with a common set of polar coordinates under control. -/
theorem exists_controlled_layers (hf : CoversBoundary f) (d : Steps (Tip X E))
    (hu : ∀ p, ∃ U ∈ 𝓝 p, Controlled V α d U) :
    ∃ L : Layers f, ∀ x ∈ closure (L.P 0), ∃ U, Controlled V α d U ∧
      ∀ᶠ z in 𝓝 x, ∀ b, coords (f.g (z, b)) ∈ U := by
  let B (U : Set (Tip X E × I)) := {x : X | ∀ b, coords (f.g (x, b)) ∈ U}
  let P := ⋃ U, ⋃ (_ : Controlled V α d U), interior (B U)
  have ho : IsOpen P := isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_interior
  have he : f.edge ⊆ P := by
    intro x hx
    obtain ⟨U, hU, hc⟩ := hu (tip (f.g (x, centre E)), 1)
    exact mem_iUnion₂.mpr ⟨U, hc, mem_interior_iff_mem_nhds.mpr (f.eventually_coords hf hx hU)⟩
  obtain ⟨L, hL⟩ := exists_layers hf ho he
  refine ⟨L, fun x hx ↦ ?_⟩
  obtain ⟨U, hc, h⟩ := mem_iUnion₂.mp (hL hx)
  exact ⟨U, hc, mem_interior_iff_mem_nhds.mp h⟩

end TopologyByExample.Banach.Shrinking
